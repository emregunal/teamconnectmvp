import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../data/models/notification.dart';
import '../../data/repositories/in_memory_notification_repository.dart';
import '../../data/services/mock_data_service.dart';
import '../../core/constants/sport_types.dart';

/// Bildirim durumu yönetimi
class NotificationsProvider extends ChangeNotifier {
  final InMemoryNotificationRepository _notificationRepository;
  final MockDataService _mockData;

  List<AppNotification> _notifications = [];
  int _unreadCount = 0;
  bool _isLoading = false;
  String? _error;
  StreamSubscription? _notificationSubscription;
  String? _currentUserId;

  NotificationsProvider(this._notificationRepository, this._mockData);

  List<AppNotification> get notifications => _notifications;
  int get unreadCount => _unreadCount;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Bildirimleri yükle
  Future<void> loadNotifications(String userId) async {
    _currentUserId = userId;
    _isLoading = true;
    notifyListeners();

    try {
      // Cancel previous subscription
      await _notificationSubscription?.cancel();
      
      // Load initial notifications
      _notifications = await _notificationRepository.getUserNotifications(userId);
      _unreadCount = await _notificationRepository.getUnreadCount(userId);
      
      // Subscribe to real-time updates
      _notificationSubscription = _notificationRepository.watchNotifications(userId).listen((notifications) {
        _notifications = notifications;
        _updateUnreadCount();
        notifyListeners();
      });

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Bildirimler yüklenirken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Bildirimi okundu olarak işaretle
  Future<void> markAsRead(String notificationId) async {
    try {
      await _notificationRepository.markAsRead(notificationId);
      final index = _notifications.indexWhere((n) => n.id == notificationId);
      if (index != -1) {
        _notifications[index] = _notifications[index].copyWith(isRead: true);
        _updateUnreadCount();
        notifyListeners();
      }
    } catch (e) {
      _error = 'Bildirim güncellenirken bir hata oluştu';
      notifyListeners();
    }
  }

  /// Tüm bildirimleri okundu olarak işaretle
  Future<void> markAllAsRead() async {
    if (_currentUserId == null) return;
    
    try {
      await _notificationRepository.markAllAsRead(_currentUserId!);
      for (var i = 0; i < _notifications.length; i++) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
      }
      _unreadCount = 0;
      notifyListeners();
    } catch (e) {
      _error = 'Bildirimler güncellenirken bir hata oluştu';
      notifyListeners();
    }
  }

  /// Bildirim sil
  Future<void> deleteNotification(String notificationId) async {
    try {
      await _notificationRepository.deleteNotification(notificationId);
      _notifications.removeWhere((n) => n.id == notificationId);
      _updateUnreadCount();
      notifyListeners();
    } catch (e) {
      _error = 'Bildirim silinirken bir hata oluştu';
      notifyListeners();
    }
  }

  /// Yeni bildirim oluştur
  Future<void> createNotification({
    required String userId,
    required NotificationType type,
    required String title,
    required String body,
    String? relatedEventId,
    String? relatedUserId,
  }) async {
    try {
      final notification = AppNotification(
        id: _mockData.generateNotificationId(),
        userId: userId,
        type: type,
        title: title,
        body: body,
        timestamp: DateTime.now(),
        relatedEventId: relatedEventId,
        relatedUserId: relatedUserId,
      );

      await _notificationRepository.createNotification(notification);
    } catch (e) {
      _error = 'Bildirim oluşturulurken bir hata oluştu';
      notifyListeners();
    }
  }

  void _updateUnreadCount() {
    _unreadCount = _notifications.where((n) => !n.isRead).length;
  }

  /// Hata temizle
  void clearError() {
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _notificationSubscription?.cancel();
    super.dispose();
  }
}
