import 'package:flutter/foundation.dart';
import '../../data/models/user.dart';
import '../../data/repositories/in_memory_user_repository.dart';
import '../../data/services/mock_data_service.dart';
import '../../core/constants/sport_types.dart';

/// Kimlik doğrulama ve kullanıcı durumu yönetimi
class AuthProvider extends ChangeNotifier {
  final InMemoryUserRepository _userRepository;
  final MockDataService _mockData;
  
  User? _currentUser;
  bool _isLoading = false;
  String? _error;
  bool _isOnboardingComplete = false;

  AuthProvider(this._userRepository, this._mockData);

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;
  bool get isOnboardingComplete => _isOnboardingComplete;
  String? get error => _error;
  bool get isAdmin => _currentUser?.isAdmin ?? false;

  /// E-posta ile giriş
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate authentication
      await Future.delayed(const Duration(milliseconds: 500));
      
      final user = await _userRepository.getUserByEmail(email);
      if (user != null) {
        _currentUser = user;
        _isOnboardingComplete = user.hasCompletedOnboarding;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = 'Kullanıcı bulunamadı';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'Giriş yapılırken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Yeni kayıt
  Future<bool> register({
    required String email,
    required String password,
    required String name,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Check if email exists
      final existingUser = await _userRepository.getUserByEmail(email);
      if (existingUser != null) {
        _error = 'Bu e-posta adresi zaten kullanımda';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Create new user with minimal data (onboarding will complete the rest)
      final newUser = User(
        id: _mockData.generateUserId(),
        email: email,
        name: name,
        age: 18, // Default, will be updated in onboarding
        gender: Gender.other,
        city: '',
        district: '',
        interests: [],
        joinedAt: DateTime.now(),
        hasCompletedOnboarding: false,
      );

      await _userRepository.createUser(newUser);
      _currentUser = newUser;
      _isOnboardingComplete = false;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Kayıt olurken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Onboarding tamamla
  Future<bool> completeOnboarding({
    required int age,
    required Gender gender,
    required String city,
    required String district,
    required List<String> interests,
  }) async {
    if (_currentUser == null) return false;

    _isLoading = true;
    notifyListeners();

    try {
      final updatedUser = _currentUser!.copyWith(
        age: age,
        gender: gender,
        city: city,
        district: district,
        interests: interests,
        hasCompletedOnboarding: true,
      );

      await _userRepository.updateUser(updatedUser);
      _currentUser = updatedUser;
      _isOnboardingComplete = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Bilgiler kaydedilirken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Profil güncelle
  Future<bool> updateProfile({
    String? name,
    String? phone,
    String? about,
    String? profilePhoto,
    int? age,
    String? city,
    String? district,
    List<String>? interests,
    PrivacySettings? privacy,
  }) async {
    if (_currentUser == null) return false;

    _isLoading = true;
    notifyListeners();

    try {
      final updatedUser = _currentUser!.copyWith(
        name: name,
        phone: phone,
        about: about,
        profilePhoto: profilePhoto,
        age: age,
        city: city,
        district: district,
        interests: interests,
        privacy: privacy,
      );

      await _userRepository.updateUser(updatedUser);
      _currentUser = updatedUser;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Profil güncellenirken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Çıkış yap
  Future<void> logout() async {
    _currentUser = null;
    _isOnboardingComplete = false;
    _error = null;
    notifyListeners();
  }

  /// Hata temizle
  void clearError() {
    _error = null;
    notifyListeners();
  }

  /// Demo kullanıcı ile giriş (geliştirme için)
  Future<void> loginAsDemoUser() async {
    await login('ahmet@example.com', 'demo123');
  }
  
  /// Admin olarak giriş (geliştirme için)
  Future<void> loginAsAdmin() async {
    await login('admin@teamconnect.com', 'admin123');
  }
}
