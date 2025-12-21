import 'dart:async';
import '../../domain/interfaces/notification_repository.dart';
import '../models/notification.dart';
import '../services/mock_data_service.dart';

/// In-memory bildirim repository implementasyonu
class InMemoryNotificationRepository implements INotificationRepository {
  final MockDataService _mockData;
  final Map<String, StreamController<List<AppNotification>>> _notificationStreams = {};

  InMemoryNotificationRepository(this._mockData);

  @override
  Future<List<AppNotification>> getUserNotifications(String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final notifications = _mockData.notifications[userId] ?? [];
    return notifications..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  @override
  Future<int> getUnreadCount(String userId) async {
    await Future.delayed(const Duration(milliseconds: 50));
    final notifications = _mockData.notifications[userId] ?? [];
    return notifications.where((n) => !n.isRead).length;
  }

  @override
  Future<AppNotification> createNotification(AppNotification notification) async {
    await Future.delayed(const Duration(milliseconds: 50));
    _mockData.notifications.putIfAbsent(notification.userId, () => []);
    _mockData.notifications[notification.userId]!.add(notification);
    
    _notifyUpdate(notification.userId);
    
    return notification;
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 50));
    for (final userId in _mockData.notifications.keys) {
      final notifications = _mockData.notifications[userId]!;
      final index = notifications.indexWhere((n) => n.id == notificationId);
      if (index != -1) {
        notifications[index] = notifications[index].copyWith(isRead: true);
        _notifyUpdate(userId);
        break;
      }
    }
  }

  @override
  Future<void> markAllAsRead(String userId) async {
    await Future.delayed(const Duration(milliseconds: 50));
    final notifications = _mockData.notifications[userId];
    if (notifications != null) {
      for (var i = 0; i < notifications.length; i++) {
        notifications[i] = notifications[i].copyWith(isRead: true);
      }
      _notifyUpdate(userId);
    }
  }

  @override
  Future<void> deleteNotification(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 50));
    for (final userId in _mockData.notifications.keys) {
      _mockData.notifications[userId]!.removeWhere((n) => n.id == notificationId);
      _notifyUpdate(userId);
    }
  }

  @override
  Stream<List<AppNotification>> watchNotifications(String userId) {
    _notificationStreams.putIfAbsent(
      userId,
      () => StreamController<List<AppNotification>>.broadcast(),
    );
    
    Future.microtask(() async {
      final notifications = await getUserNotifications(userId);
      if (!_notificationStreams[userId]!.isClosed) {
        _notificationStreams[userId]!.add(notifications);
      }
    });
    
    return _notificationStreams[userId]!.stream;
  }

  void _notifyUpdate(String userId) {
    if (_notificationStreams.containsKey(userId) && !_notificationStreams[userId]!.isClosed) {
      final notifications = _mockData.notifications[userId] ?? [];
      _notificationStreams[userId]!.add(
        notifications..sort((a, b) => b.timestamp.compareTo(a.timestamp)),
      );
    }
  }

  void dispose() {
    for (final controller in _notificationStreams.values) {
      controller.close();
    }
  }
}
