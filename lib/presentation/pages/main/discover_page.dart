import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/sport_types.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/event.dart';
import '../../providers/auth_provider.dart';
import '../../providers/events_provider.dart';
import '../../widgets/event_card.dart';
import '../../widgets/filter_chip.dart';
import '../events/event_detail_page.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  final _searchController = TextEditingController();
  SportType? _selectedSportType;
  String _selectedQuickFilter = 'all';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EventsProvider>().loadEvents();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onQuickFilterChanged(String filter) {
    setState(() => _selectedQuickFilter = filter);
    final eventsProvider = context.read<EventsProvider>();
    
    switch (filter) {
      case 'today':
        eventsProvider.filterByToday();
        break;
      case 'weekend':
        eventsProvider.filterByWeekend();
        break;
      case 'available':
        eventsProvider.filterByAvailable();
        break;
      default:
        eventsProvider.clearFilter();
    }
  }

  void _onSportTypeChanged(SportType? sportType) {
    setState(() => _selectedSportType = sportType);
    
    if (sportType != null) {
      context.read<EventsProvider>().filterBySportType(sportType);
    } else {
      context.read<EventsProvider>().clearFilter();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.currentUser;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Greeting
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Merhaba, ${user?.name.split(' ').first ?? 'Kullanıcı'}! 👋',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            )
                            .animate()
                            .fadeIn(duration: 500.ms)
                            .slideX(begin: -0.1),
                            
                            const SizedBox(height: 4),
                            
                            Text(
                              user != null 
                                ? '${user.district}, ${user.city}'
                                : 'Konum belirleniyor...',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.textTheme.bodySmall?.color,
                              ),
                            ),
                          ],
                        ),
                        
                        // Location button
                        IconButton(
                          onPressed: () {
                            // TODO: Location picker
                          },
                          icon: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.location_on_rounded,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppTheme.spacingMedium),

                    // Search bar
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Etkinlik ara...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.tune_rounded),
                          onPressed: () {
                            _showFilterBottomSheet();
                          },
                        ),
                        filled: true,
                        fillColor: theme.cardColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    )
                    .animate()
                    .fadeIn(delay: 200.ms, duration: 500.ms),
                  ],
                ),
              ),
            ),

            // Quick filters
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppTheme.spacingSmall),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMedium),
                  child: Row(
                    children: [
                      FilterChip2(
                        label: 'Tümü',
                        isSelected: _selectedQuickFilter == 'all',
                        onTap: () => _onQuickFilterChanged('all'),
                      ),
                      const SizedBox(width: 8),
                      FilterChip2(
                        label: 'Bugün',
                        icon: Icons.today_rounded,
                        isSelected: _selectedQuickFilter == 'today',
                        onTap: () => _onQuickFilterChanged('today'),
                      ),
                      const SizedBox(width: 8),
                      FilterChip2(
                        label: 'Hafta Sonu',
                        icon: Icons.weekend_rounded,
                        isSelected: _selectedQuickFilter == 'weekend',
                        onTap: () => _onQuickFilterChanged('weekend'),
                      ),
                      const SizedBox(width: 8),
                      FilterChip2(
                        label: 'Kontenjan Var',
                        icon: Icons.check_circle_outline_rounded,
                        isSelected: _selectedQuickFilter == 'available',
                        onTap: () => _onQuickFilterChanged('available'),
                      ),
                    ],
                  ),
                ),
              )
              .animate()
              .fadeIn(delay: 300.ms, duration: 500.ms),
            ),

            // Sport type filters
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppTheme.spacingSmall),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMedium),
                  child: Row(
                    children: SportType.values.take(8).map((type) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: SportTypeChip(
                          label: type.displayName,
                          icon: type.icon,
                          color: type.color,
                          isSelected: _selectedSportType == type,
                          onTap: () => _onSportTypeChanged(
                            _selectedSportType == type ? null : type,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              )
              .animate()
              .fadeIn(delay: 400.ms, duration: 500.ms),
            ),

            // Section title
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMedium),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Yakındaki Etkinlikler',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // TODO: Show all events
                      },
                      child: const Text('Tümünü Gör'),
                    ),
                  ],
                ),
              ),
            ),

            // Events list
            Consumer<EventsProvider>(
              builder: (context, eventsProvider, _) {
                if (eventsProvider.isLoading) {
                  return const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                final events = eventsProvider.filteredEvents;

                if (events.isEmpty) {
                  return SliverFillRemaining(
                    child: _buildEmptyState(theme),
                  );
                }

                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final event = events[index];
                      return EventCard(
                        event: event,
                        showFavoriteButton: true,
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
                      .fadeIn(delay: Duration(milliseconds: 100 * index), duration: 400.ms)
                      .slideY(begin: 0.1);
                    },
                    childCount: events.length,
                  ),
                );
              },
            ),

            // Bottom padding
            const SliverToBoxAdapter(
              child: SizedBox(height: 100),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.event_busy_rounded,
            size: 80,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            'Etkinlik bulunamadı',
            style: theme.textTheme.titleMedium?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Filtreleri değiştirmeyi deneyin',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return Padding(
              padding: const EdgeInsets.all(AppTheme.spacingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Filtrele',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // TODO: Add more filter options
                  Text('Gelişmiş filtreler yakında...'),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
