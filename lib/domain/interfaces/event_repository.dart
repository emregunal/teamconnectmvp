import '../../data/models/event.dart';

/// Etkinlik repository arayüzü - Backend entegrasyonu için hazır
abstract class IEventRepository {
  /// Tüm etkinlikleri getir
  Future<List<Event>> getAllEvents();
  
  /// Konum bazlı etkinlikleri getir
  Future<List<Event>> getEventsByLocation(String city, {String? district});
  
  /// Filtrelenmiş etkinlikleri getir
  Future<List<Event>> getFilteredEvents(EventFilter filter);
  
  /// Etkinlik ID'sine göre getir
  Future<Event?> getEventById(String id);
  
  /// Yeni etkinlik oluştur
  Future<Event> createEvent(Event event);
  
  /// Etkinlik güncelle
  Future<Event> updateEvent(Event event);
  
  /// Etkinlik sil
  Future<void> deleteEvent(String id);
  
  /// Etkinlik iptal et
  Future<Event> cancelEvent(String id);
  
  /// Katılım isteği gönder
  Future<void> requestParticipation(String eventId, String userId);
  
  /// Katılımı onayla
  Future<void> approveParticipation(String eventId, String userId);
  
  /// Katılımı reddet
  Future<void> rejectParticipation(String eventId, String userId);
  
  /// Etkinlikten ayrıl
  Future<void> leaveEvent(String eventId, String userId);
  
  /// Kullanıcının katıldığı etkinlikler
  Future<List<Event>> getUserEvents(String userId);
  
  /// Kullanıcının organize ettiği etkinlikler
  Future<List<Event>> getOrganizedEvents(String userId);
  
  /// Bekleyen katılım istekleri
  Future<List<String>> getPendingRequests(String eventId);
  
  /// Yaklaşan etkinlikler
  Future<List<Event>> getUpcomingEvents({int limit = 10});
}
