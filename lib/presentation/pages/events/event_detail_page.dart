import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/sport_types.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../data/models/event.dart';
import '../../../data/models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/events_provider.dart';
import '../../widgets/user_avatar.dart';
import '../chat/event_chat_page.dart';

class EventDetailPage extends StatefulWidget {
  final String eventId;

  const EventDetailPage({super.key, required this.eventId});

  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EventsProvider>().loadEventDetails(widget.eventId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authProvider = context.watch<AuthProvider>();
    final currentUserId = authProvider.currentUser?.id;

    return Scaffold(
      body: Consumer<EventsProvider>(
        builder: (context, eventsProvider, _) {
          final event = eventsProvider.selectedEvent;

          if (eventsProvider.isLoading || event == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final isOrganizer = event.organizerId == currentUserId;
          final isParticipant = event.participantIds.contains(currentUserId);
          final isPending = event.pendingRequestIds.contains(currentUserId);

          return CustomScrollView(
            slivers: [
              // App bar with event image/header
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                backgroundColor: event.sportType.color,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          event.sportType.color,
                          event.sportType.color.withOpacity(0.7),
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        Icon(
                          event.sportType.icon,
                          size: 60,
                          color: Colors.white.withOpacity(0.9),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          event.sportType.displayName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                actions: [
                  if (isOrganizer)
                    IconButton(
                      icon: const Icon(Icons.edit_rounded),
                      onPressed: () {
                        // TODO: Edit event
                      },
                    ),
                  IconButton(
                    icon: const Icon(Icons.share_rounded),
                    onPressed: () {
                      // TODO: Share event
                    },
                  ),
                ],
              ),

              // Event details
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppTheme.spacingMedium),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        event.name,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 500.ms),

                      const SizedBox(height: AppTheme.spacingMedium),

                      // Status badges
                      if (event.status != EventStatus.active || event.isFull)
                        Wrap(
                          spacing: 8,
                          children: [
                            if (event.isFull)
                              _StatusBadge(
                                text: 'Kontenjan Dolu',
                                color: AppColors.error,
                              ),
                            if (event.status == EventStatus.cancelled)
                              _StatusBadge(
                                text: 'İptal Edildi',
                                color: AppColors.error,
                              ),
                          ],
                        ),

                      const SizedBox(height: AppTheme.spacingMedium),

                      // Info cards
                      _buildInfoCards(event, theme),

                      const SizedBox(height: AppTheme.spacingLarge),

                      // Description
                      _buildSection(
                        theme: theme,
                        title: 'Açıklama',
                        child: Text(
                          event.description,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),

                      if (event.rules != null) ...[
                        const SizedBox(height: AppTheme.spacingLarge),
                        _buildSection(
                          theme: theme,
                          title: 'Kurallar & Beklentiler',
                          child: Text(
                            event.rules!,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],

                      const SizedBox(height: AppTheme.spacingLarge),

                      // Participants section
                      _buildSection(
                        theme: theme,
                        title: 'Katılımcılar (${event.currentParticipants}/${event.maxParticipants})',
                        child: FutureBuilder<List<User>>(
                          future: eventsProvider.getParticipants(event.id),
                          builder: (context, snapshot) {
                            if (!snapshot.hasData) {
                              return const CircularProgressIndicator();
                            }
                            return _buildParticipantsList(snapshot.data!);
                          },
                        ),
                      ),

                      // Pending requests (for organizer)
                      if (isOrganizer && event.hasPendingRequests) ...[
                        const SizedBox(height: AppTheme.spacingLarge),
                        _buildSection(
                          theme: theme,
                          title: 'Bekleyen İstekler (${event.pendingRequestIds.length})',
                          child: FutureBuilder<List<User>>(
                            future: eventsProvider.getPendingRequestUsers(event.id),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) {
                                return const CircularProgressIndicator();
                              }
                              return _buildPendingRequestsList(
                                snapshot.data!,
                                event.id,
                                eventsProvider,
                              );
                            },
                          ),
                        ),
                      ],

                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomSheet: _buildBottomActions(context),
    );
  }

  Widget _buildInfoCards(Event event, ThemeData theme) {
    final dateFormat = DateFormat('dd MMMM yyyy', 'tr_TR');
    final timeFormat = DateFormat('HH:mm');

    return Wrap(
      spacing: AppTheme.spacingSmall,
      runSpacing: AppTheme.spacingSmall,
      children: [
        _InfoCard(
          icon: Icons.calendar_today_rounded,
          label: 'Tarih',
          value: dateFormat.format(event.dateTime),
          color: AppColors.primary,
        ),
        _InfoCard(
          icon: Icons.access_time_rounded,
          label: 'Saat',
          value: timeFormat.format(event.dateTime),
          color: AppColors.secondary,
        ),
        _InfoCard(
          icon: Icons.location_on_rounded,
          label: 'Konum',
          value: event.location,
          color: AppColors.accent,
        ),
        _InfoCard(
          icon: Icons.signal_cellular_alt_rounded,
          label: 'Seviye',
          value: event.level.displayName,
          color: AppColors.info,
        ),
        if (event.equipment != null)
          _InfoCard(
            icon: Icons.sports_rounded,
            label: 'Ekipman',
            value: event.equipment!,
            color: AppColors.warning,
          ),
      ],
    )
    .animate()
    .fadeIn(delay: 200.ms, duration: 500.ms);
  }

  Widget _buildSection({
    required ThemeData theme,
    required String title,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppTheme.spacingMedium),
        child,
      ],
    );
  }

  Widget _buildParticipantsList(List<User> participants) {
    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: participants.length,
        itemBuilder: (context, index) {
          final user = participants[index];
          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: UserAvatar(
              name: user.name,
              imageUrl: user.profilePhoto,
              rating: user.averageRating,
              showRating: true,
              size: 48,
            ),
          );
        },
      ),
    );
  }

  Widget _buildPendingRequestsList(
    List<User> users,
    String eventId,
    EventsProvider eventsProvider,
  ) {
    return Column(
      children: users.map((user) {
        return Container(
          padding: const EdgeInsets.all(AppTheme.spacingMedium),
          margin: const EdgeInsets.only(bottom: AppTheme.spacingSmall),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          ),
          child: Row(
            children: [
              UserAvatar(name: user.name, size: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.name,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    if (user.averageRating > 0)
                      Row(
                        children: [
                          const Icon(Icons.star, size: 14, color: AppColors.warning),
                          const SizedBox(width: 4),
                          Text(
                            user.averageRating.toStringAsFixed(1),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.check_circle, color: AppColors.success),
                onPressed: () => eventsProvider.approveParticipation(eventId, user.id),
              ),
              IconButton(
                icon: const Icon(Icons.cancel, color: AppColors.error),
                onPressed: () => eventsProvider.rejectParticipation(eventId, user.id),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    final theme = Theme.of(context);
    final authProvider = context.watch<AuthProvider>();
    final eventsProvider = context.watch<EventsProvider>();
    final event = eventsProvider.selectedEvent;
    final currentUserId = authProvider.currentUser?.id;

    if (event == null) return const SizedBox.shrink();

    final isOrganizer = event.organizerId == currentUserId;
    final isParticipant = event.participantIds.contains(currentUserId);
    final isPending = event.pendingRequestIds.contains(currentUserId);

    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingMedium),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            if (isParticipant || isOrganizer) ...[
              Expanded(
                child: OutlineButton(
                  text: 'Sohbet',
                  icon: Icons.chat_bubble_outline_rounded,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EventChatPage(eventId: event.id),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: AppTheme.spacingMedium),
            ],
            Expanded(
              child: _buildPrimaryAction(
                event: event,
                isOrganizer: isOrganizer,
                isParticipant: isParticipant,
                isPending: isPending,
                currentUserId: currentUserId,
                eventsProvider: eventsProvider,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrimaryAction({
    required Event event,
    required bool isOrganizer,
    required bool isParticipant,
    required bool isPending,
    required String? currentUserId,
    required EventsProvider eventsProvider,
  }) {
    if (isOrganizer) {
      return GradientButton(
        text: 'Etkinliği Yönet',
        icon: Icons.settings_rounded,
        onPressed: () {
          _showManageDialog();
        },
      );
    }

    if (isParticipant) {
      return OutlineButton(
        text: 'Ayrıl',
        color: AppColors.error,
        onPressed: () {
          _showLeaveDialog(event.id, currentUserId!, eventsProvider);
        },
      );
    }

    if (isPending) {
      return GradientButton(
        text: 'İstek Beklemede',
        icon: Icons.hourglass_empty_rounded,
        onPressed: null,
      );
    }

    if (event.isFull) {
      return GradientButton(
        text: 'Kontenjan Dolu',
        onPressed: null,
      );
    }

    return GradientButton(
      text: 'Katılım İsteği Gönder',
      icon: Icons.person_add_rounded,
      onPressed: () async {
        if (currentUserId != null) {
          await eventsProvider.requestParticipation(event.id, currentUserId);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Katılım isteğiniz gönderildi!')),
            );
          }
        }
      },
    );
  }

  void _showManageDialog() {
    final eventsProvider = context.read<EventsProvider>();
    final event = eventsProvider.selectedEvent!;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(AppTheme.spacingLarge),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.edit_rounded),
                title: const Text('Etkinliği Düzenle'),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Edit event
                },
              ),
              ListTile(
                leading: const Icon(Icons.cancel_rounded, color: AppColors.error),
                title: const Text('Etkinliği İptal Et'),
                textColor: AppColors.error,
                onTap: () {
                  Navigator.pop(context);
                  _showCancelConfirmDialog(event.id, eventsProvider);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showLeaveDialog(String eventId, String userId, EventsProvider eventsProvider) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Etkinlikten Ayrıl'),
          content: const Text('Bu etkinlikten ayrılmak istediğinize emin misiniz?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('İptal'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await eventsProvider.leaveEvent(eventId, userId);
              },
              child: const Text('Ayrıl', style: TextStyle(color: AppColors.error)),
            ),
          ],
        );
      },
    );
  }

  void _showCancelConfirmDialog(String eventId, EventsProvider eventsProvider) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Etkinliği İptal Et'),
          content: const Text('Bu etkinliği iptal etmek istediğinize emin misiniz? Bu işlem geri alınamaz.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Vazgeç'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await eventsProvider.cancelEvent(eventId);
                if (mounted) {
                  Navigator.pop(context);
                }
              },
              child: const Text('İptal Et', style: TextStyle(color: AppColors.error)),
            ),
          ],
        );
      },
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingMedium),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String text;
  final Color color;

  const _StatusBadge({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
