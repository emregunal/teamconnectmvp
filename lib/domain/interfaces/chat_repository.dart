import '../../data/models/message.dart';

/// Sohbet repository arayüzü - Backend entegrasyonu için hazır
abstract class IChatRepository {
  /// Etkinlik mesajlarını getir
  Future<List<Message>> getEventMessages(String eventId);
  
  /// Mesaj gönder
  Future<Message> sendMessage(Message message);
  
  /// Duyuru gönder (organizatör)
  Future<Message> sendAnnouncement(Message message);
  
  /// Mesajları gerçek zamanlı dinle
  Stream<List<Message>> watchEventMessages(String eventId);
  
  /// Mesaj sil
  Future<void> deleteMessage(String messageId);
}
