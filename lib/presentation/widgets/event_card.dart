import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/constants/sport_types.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/glass_container.dart';
import '../../data/models/event.dart';

/// Etkinlik kartı widget
class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback? onTap;
  final bool showFavoriteButton;
  final bool isFavorite;
  final VoidCallback? onFavoriteToggle;

  const EventCard({
    super.key,
    required this.event,
    this.onTap,
    this.showFavoriteButton = false,
    this.isFavorite = false,
    this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateFormat = DateFormat('dd MMM', 'tr_TR');
    final timeFormat = DateFormat('HH:mm');

    return GestureDetector(
      onTap: onTap,
      child: GlassContainer(
        margin: const EdgeInsets.symmetric(
          horizontal: AppTheme.spacingMedium,
          vertical: AppTheme.spacingSmall,
        ),
        padding: const EdgeInsets.all(AppTheme.spacingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                // Sport type icon
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: event.sportType.color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                  ),
                  child: Icon(
                    event.sportType.icon,
                    color: event.sportType.color,
                    size: 24,
                  ),
                ),
                const SizedBox(width: AppTheme.spacingMedium),
                
                // Title and sport type
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        event.sportType.displayName,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: event.sportType.color,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Favorite button
                if (showFavoriteButton)
                  IconButton(
                    onPressed: onFavoriteToggle,
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? AppColors.error : theme.iconTheme.color,
                    ),
                  ),
              ],
            ),
            
            const SizedBox(height: AppTheme.spacingMedium),
            
            // Date, time and location row
            Row(
              children: [
                // Date & Time
                _InfoChip(
                  icon: Icons.calendar_today_rounded,
                  text: dateFormat.format(event.dateTime),
                  color: AppColors.primary,
                ),
                const SizedBox(width: AppTheme.spacingSmall),
                _InfoChip(
                  icon: Icons.access_time_rounded,
                  text: timeFormat.format(event.dateTime),
                  color: AppColors.secondary,
                ),
                const Spacer(),
                
                // Participants
                _InfoChip(
                  icon: Icons.people_rounded,
                  text: '${event.currentParticipants}/${event.maxParticipants}',
                  color: event.isFull ? AppColors.error : AppColors.success,
                ),
              ],
            ),
            
            const SizedBox(height: AppTheme.spacingSmall),
            
            // Location
            Row(
              children: [
                Icon(
                  Icons.location_on_rounded,
                  size: 16,
                  color: theme.textTheme.bodySmall?.color,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    '${event.district}, ${event.city}',
                    style: theme.textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            
            // Status badges
            if (event.isFull || event.status != EventStatus.active) ...[
              const SizedBox(height: AppTheme.spacingSmall),
              Row(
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
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _InfoChip({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String text;
  final Color color;

  const _StatusBadge({
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

/// Yatay etkinlik kartı (compact)
class EventCardCompact extends StatelessWidget {
  final Event event;
  final VoidCallback? onTap;

  const EventCardCompact({
    super.key,
    required this.event,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateFormat = DateFormat('dd MMM HH:mm', 'tr_TR');

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(AppTheme.spacingMedium),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sport icon
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: event.sportType.color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
              ),
              child: Icon(
                event.sportType.icon,
                color: event.sportType.color,
                size: 20,
              ),
            ),
            const SizedBox(height: AppTheme.spacingSmall),
            
            // Title
            Text(
              event.name,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            
            // Date
            Text(
              dateFormat.format(event.dateTime),
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.primary,
              ),
            ),
            
            const Spacer(),
            
            // Participants
            Row(
              children: [
                Icon(
                  Icons.people_outlined,
                  size: 14,
                  color: theme.textTheme.bodySmall?.color,
                ),
                const SizedBox(width: 4),
                Text(
                  '${event.currentParticipants}/${event.maxParticipants}',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
