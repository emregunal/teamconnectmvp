import '../../domain/interfaces/user_repository.dart';
import '../models/user.dart';
import '../models/rating.dart';
import '../services/mock_data_service.dart';

/// In-memory kullanıcı repository implementasyonu
class InMemoryUserRepository implements IUserRepository {
  final MockDataService _mockData;

  InMemoryUserRepository(this._mockData);

  @override
  Future<User?> getUserById(String id) async {
    await Future.delayed(const Duration(milliseconds: 100)); // Simulate network delay
    return _mockData.users[id];
  }

  @override
  Future<User?> getUserByEmail(String email) async {
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      return _mockData.users.values.firstWhere((u) => u.email == email);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<User> createUser(User user) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _mockData.users[user.id] = user;
    return user;
  }

  @override
  Future<User> updateUser(User user) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _mockData.users[user.id] = user;
    return user;
  }

  @override
  Future<void> deleteUser(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _mockData.users.remove(id);
  }

  @override
  Future<List<User>> getSuggestedUsers(String userId, {int limit = 10}) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final currentUser = _mockData.users[userId];
    if (currentUser == null) return [];

    // Ortak ilgi alanlarına göre sırala
    final suggestions = _mockData.users.values
        .where((u) => u.id != userId && !u.isAdmin)
        .map((u) {
          final commonInterests = u.interests
              .where((i) => currentUser.interests.contains(i))
              .length;
          return (user: u, score: commonInterests);
        })
        .where((s) => s.score > 0)
        .toList()
      ..sort((a, b) => b.score.compareTo(a.score));

    return suggestions.take(limit).map((s) => s.user).toList();
  }

  @override
  Future<List<User>> searchUsers(String query) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final lowerQuery = query.toLowerCase();
    return _mockData.users.values
        .where((u) => 
            u.name.toLowerCase().contains(lowerQuery) ||
            u.city.toLowerCase().contains(lowerQuery))
        .toList();
  }

  @override
  Future<void> rateUser({
    required String userId,
    required String raterId,
    required String eventId,
    required int rating,
    required bool attended,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    
    final ratingObj = Rating(
      id: _mockData.generateNotificationId(),
      eventId: eventId,
      fromUserId: raterId,
      toUserId: userId,
      score: rating,
      timestamp: DateTime.now(),
      attended: attended,
    );

    _mockData.ratings.putIfAbsent(userId, () => []);
    _mockData.ratings[userId]!.add(ratingObj);

    // Update user's average rating
    final userRatings = _mockData.ratings[userId]!;
    final avgRating = userRatings.map((r) => r.score).reduce((a, b) => a + b) / userRatings.length;
    final noShowCount = userRatings.where((r) => !r.attended).length;
    
    final user = _mockData.users[userId];
    if (user != null) {
      _mockData.users[userId] = user.copyWith(
        averageRating: avgRating,
        totalRatings: userRatings.length,
        noShowCount: noShowCount,
      );
    }
  }

  @override
  Future<double> getUserAverageRating(String userId) async {
    await Future.delayed(const Duration(milliseconds: 50));
    final ratings = _mockData.ratings[userId];
    if (ratings == null || ratings.isEmpty) return 0.0;
    return ratings.map((r) => r.score).reduce((a, b) => a + b) / ratings.length;
  }

  @override
  Future<List<User>> getAllUsers() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _mockData.users.values.where((u) => !u.isAdmin).toList();
  }
}
