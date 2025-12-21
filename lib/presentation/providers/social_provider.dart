import 'package:flutter/foundation.dart';
import '../../data/models/user.dart';
import '../../data/models/participation.dart';
import '../../data/repositories/in_memory_user_repository.dart';
import '../../data/services/mock_data_service.dart';

/// Favoriler durumu yönetimi
class FavoritesProvider extends ChangeNotifier {
  final MockDataService _mockData;

  List<Favorite> _favorites = [];
  bool _isLoading = false;
  String? _error;

  FavoritesProvider(this._mockData);

  List<Favorite> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Kullanıcının favorilerini yükle
  Future<void> loadFavorites(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 100));
      _favorites = _mockData.favorites[userId] ?? [];
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Favoriler yüklenirken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Etkinliği favoriye ekle
  Future<bool> addToFavorites(String userId, String eventId) async {
    try {
      final favorite = Favorite(
        id: _mockData.generateNotificationId(),
        userId: userId,
        eventId: eventId,
        addedAt: DateTime.now(),
      );

      _mockData.favorites.putIfAbsent(userId, () => []);
      _mockData.favorites[userId]!.add(favorite);
      _favorites = _mockData.favorites[userId]!;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Favoriye eklenirken bir hata oluştu';
      notifyListeners();
      return false;
    }
  }

  /// Etkinliği favoriden çıkar
  Future<bool> removeFromFavorites(String userId, String eventId) async {
    try {
      _mockData.favorites[userId]?.removeWhere((f) => f.eventId == eventId);
      _favorites = _mockData.favorites[userId] ?? [];
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Favoriden çıkarılırken bir hata oluştu';
      notifyListeners();
      return false;
    }
  }

  /// Etkinlik favori mi?
  bool isFavorite(String userId, String eventId) {
    return _favorites.any((f) => f.eventId == eventId);
  }

  /// Hata temizle
  void clearError() {
    _error = null;
    notifyListeners();
  }
}

/// Sosyal keşif provider
class SocialProvider extends ChangeNotifier {
  final InMemoryUserRepository _userRepository;

  List<User> _suggestedUsers = [];
  bool _isLoading = false;
  String? _error;

  SocialProvider(this._userRepository);

  List<User> get suggestedUsers => _suggestedUsers;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Önerilen kullanıcıları yükle
  Future<void> loadSuggestedUsers(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _suggestedUsers = await _userRepository.getSuggestedUsers(userId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Önerilen kişiler yüklenirken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Kullanıcı profili getir
  Future<User?> getUserProfile(String userId) async {
    try {
      return await _userRepository.getUserById(userId);
    } catch (e) {
      _error = 'Kullanıcı bilgileri yüklenirken bir hata oluştu';
      notifyListeners();
      return null;
    }
  }

  /// Kullanıcıları ara
  Future<List<User>> searchUsers(String query) async {
    try {
      return await _userRepository.searchUsers(query);
    } catch (e) {
      _error = 'Arama yapılırken bir hata oluştu';
      notifyListeners();
      return [];
    }
  }

  /// Hata temizle
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
