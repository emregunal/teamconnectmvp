import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../providers/events_provider.dart';
import '../../widgets/event_card.dart';
import '../events/event_detail_page.dart';

class MyEventsPage extends StatefulWidget {
  const MyEventsPage({super.key});

  @override
  State<MyEventsPage> createState() => _MyEventsPageState();
}

class _MyEventsPageState extends State<MyEventsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadEvents();
  }

  void _loadEvents() {
    final authProvider = context.read<AuthProvider>();
    if (authProvider.currentUser != null) {
      final eventsProvider = context.read<EventsProvider>();
      eventsProvider.loadUserEvents(authProvider.currentUser!.id);
      eventsProvider.loadOrganizedEvents(authProvider.currentUser!.id);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppTheme.spacingMedium),
              child: Text(
                'Etkinliklerim',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              )
              .animate()
              .fadeIn(duration: 500.ms),
            ),

            // Tab bar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMedium),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: theme.textTheme.bodyMedium?.color,
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: 'Katıldığım'),
                  Tab(text: 'Organize Ettiğim'),
                ],
              ),
            )
            .animate()
            .fadeIn(delay: 200.ms, duration: 500.ms),

            const SizedBox(height: AppTheme.spacingMedium),

            // Tab views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildParticipatingEvents(),
                  _buildOrganizedEvents(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildParticipatingEvents() {
    return Consumer<EventsProvider>(
      builder: (context, eventsProvider, _) {
        if (eventsProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final events = eventsProvider.userEvents;

        if (events.isEmpty) {
          return _buildEmptyState(
            icon: Icons.event_busy_rounded,
            title: 'Henüz katıldığın etkinlik yok',
            subtitle: 'Keşfet sayfasından etkinliklere katılabilirsin',
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 100),
          itemCount: events.length,
          itemBuilder: (context, index) {
            final event = events[index];
            return EventCard(
              event: event,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EventDetailPage(eventId: event.id),
                  ),
                );
              },
            )
            .animate()
            .fadeIn(delay: Duration(milliseconds: 100 * index), duration: 400.ms);
          },
        );
      },
    );
  }

  Widget _buildOrganizedEvents() {
    return Consumer<EventsProvider>(
      builder: (context, eventsProvider, _) {
        if (eventsProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final events = eventsProvider.organizedEvents;

        if (events.isEmpty) {
          return _buildEmptyState(
            icon: Icons.create_rounded,
            title: 'Henüz organize ettiğin etkinlik yok',
            subtitle: 'Yeni bir etkinlik oluştur ve organize et',
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 100),
          itemCount: events.length,
          itemBuilder: (context, index) {
            final event = events[index];
            return EventCard(
              event: event,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EventDetailPage(eventId: event.id),
                  ),
                );
              },
            )
            .animate()
            .fadeIn(delay: Duration(milliseconds: 100 * index), duration: 400.ms);
          },
        );
      },
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacingLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 80,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
