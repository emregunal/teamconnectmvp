import '../../data/models/notification.dart';

/// Bildirim repository arayüzü - Backend entegrasyonu için hazır
abstract class INotificationRepository {
  /// Kullanıcının bildirimlerini getir
  Future<List<AppNotification>> getUserNotifications(String userId);
  
  /// Okunmamış bildirim sayısı
  Future<int> getUnreadCount(String userId);
  
  /// Bildirim oluştur
  Future<AppNotification> createNotification(AppNotification notification);
  
  /// Bildirimi okundu olarak işaretle
  Future<void> markAsRead(String notificationId);
  
  /// Tüm bildirimleri okundu olarak işaretle
  Future<void> markAllAsRead(String userId);
  
  /// Bildirim sil
  Future<void> deleteNotification(String notificationId);
  
  /// Bildirimleri gerçek zamanlı dinle
  Stream<List<AppNotification>> watchNotifications(String userId);
}
