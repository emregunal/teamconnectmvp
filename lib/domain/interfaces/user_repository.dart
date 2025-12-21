import '../../data/models/user.dart';

/// Kullanıcı repository arayüzü - Backend entegrasyonu için hazır
abstract class IUserRepository {
  /// Kullanıcı ID'sine göre kullanıcı getir
  Future<User?> getUserById(String id);
  
  /// E-posta adresine göre kullanıcı getir
  Future<User?> getUserByEmail(String email);
  
  /// Yeni kullanıcı oluştur
  Future<User> createUser(User user);
  
  /// Kullanıcı bilgilerini güncelle
  Future<User> updateUser(User user);
  
  /// Kullanıcı sil
  Future<void> deleteUser(String id);
  
  /// Önerilen kullanıcıları getir (ortak ilgi alanları)
  Future<List<User>> getSuggestedUsers(String userId, {int limit = 10});
  
  /// Kullanıcıları arama
  Future<List<User>> searchUsers(String query);
  
  /// Kullanıcıyı puanla
  Future<void> rateUser({
    required String userId,
    required String raterId,
    required String eventId,
    required int rating,
    required bool attended,
  });
  
  /// Kullanıcının aldığı puanları getir
  Future<double> getUserAverageRating(String userId);
  
  /// Tüm kullanıcıları getir (admin için)
  Future<List<User>> getAllUsers();
}
