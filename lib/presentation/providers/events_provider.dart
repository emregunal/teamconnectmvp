import 'package:flutter/foundation.dart';
import '../../data/models/event.dart';
import '../../data/models/user.dart';
import '../../data/repositories/in_memory_event_repository.dart';
import '../../data/repositories/in_memory_user_repository.dart';
import '../../data/services/mock_data_service.dart';
import '../../core/constants/sport_types.dart';

/// Etkinlik durumu yönetimi
class EventsProvider extends ChangeNotifier {
  final InMemoryEventRepository _eventRepository;
  final InMemoryUserRepository _userRepository;
  final MockDataService _mockData;

  List<Event> _events = [];
  List<Event> _filteredEvents = [];
  List<Event> _userEvents = [];
  List<Event> _organizedEvents = [];
  Event? _selectedEvent;
  EventFilter _currentFilter = const EventFilter();
  bool _isLoading = false;
  String? _error;

  EventsProvider(this._eventRepository, this._userRepository, this._mockData);

  List<Event> get events => _events;
  List<Event> get filteredEvents => _filteredEvents;
  List<Event> get userEvents => _userEvents;
  List<Event> get organizedEvents => _organizedEvents;
  Event? get selectedEvent => _selectedEvent;
  EventFilter get currentFilter => _currentFilter;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Tüm etkinlikleri yükle
  Future<void> loadEvents() async {
    _isLoading = true;
    notifyListeners();

    try {
      _events = await _eventRepository.getAllEvents();
      _filteredEvents = _events;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Etkinlikler yüklenirken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Filtrelenmiş etkinlikleri yükle
  Future<void> applyFilter(EventFilter filter) async {
    _currentFilter = filter;
    _isLoading = true;
    notifyListeners();

    try {
      _filteredEvents = await _eventRepository.getFilteredEvents(filter);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Filtreleme yapılırken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Filtreyi temizle
  Future<void> clearFilter() async {
    _currentFilter = const EventFilter();
    _filteredEvents = _events;
    notifyListeners();
  }

  /// Hızlı filtreler
  Future<void> filterByToday() async {
    final now = DateTime.now();
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
    await applyFilter(EventFilter(
      dateFrom: now,
      dateTo: endOfDay,
    ));
  }

  Future<void> filterByWeekend() async {
    final now = DateTime.now();
    final saturday = now.add(Duration(days: (DateTime.saturday - now.weekday) % 7));
    final sundayEnd = saturday.add(const Duration(days: 1, hours: 23, minutes: 59));
    await applyFilter(EventFilter(
      dateFrom: saturday,
      dateTo: sundayEnd,
    ));
  }

  Future<void> filterByAvailable() async {
    await applyFilter(const EventFilter(hasAvailableSpots: true));
  }

  Future<void> filterBySportType(SportType sportType) async {
    await applyFilter(EventFilter(sportType: sportType));
  }

  /// Etkinlik detayı yükle
  Future<void> loadEventDetails(String eventId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _selectedEvent = await _eventRepository.getEventById(eventId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Etkinlik detayları yüklenirken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Kullanıcının katıldığı etkinlikleri yükle
  Future<void> loadUserEvents(String userId) async {
    try {
      _userEvents = await _eventRepository.getUserEvents(userId);
      notifyListeners();
    } catch (e) {
      _error = 'Etkinlikler yüklenirken bir hata oluştu';
      notifyListeners();
    }
  }

  /// Kullanıcının organize ettiği etkinlikleri yükle
  Future<void> loadOrganizedEvents(String userId) async {
    try {
      _organizedEvents = await _eventRepository.getOrganizedEvents(userId);
      notifyListeners();
    } catch (e) {
      _error = 'Etkinlikler yüklenirken bir hata oluştu';
      notifyListeners();
    }
  }

  /// Yeni etkinlik oluştur
  Future<Event?> createEvent({
    required String name,
    required SportType sportType,
    required String description,
    required DateTime dateTime,
    required String location,
    required String city,
    required String district,
    required int maxParticipants,
    required String organizerId,
    EventLevel level = EventLevel.intermediate,
    String? equipment,
    int? minAge,
    int? maxAge,
    String? rules,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final event = Event(
        id: _mockData.generateEventId(),
        name: name,
        sportType: sportType,
        description: description,
        dateTime: dateTime,
        location: location,
        city: city,
        district: district,
        maxParticipants: maxParticipants,
        participantIds: [organizerId], // Organizatör otomatik katılımcı
        organizerId: organizerId,
        level: level,
        equipment: equipment,
        minAge: minAge,
        maxAge: maxAge,
        rules: rules,
        createdAt: DateTime.now(),
      );

      final createdEvent = await _eventRepository.createEvent(event);
      _events.add(createdEvent);
      _filteredEvents = _events;
      _isLoading = false;
      notifyListeners();
      return createdEvent;
    } catch (e) {
      _error = 'Etkinlik oluşturulurken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  /// Etkinlik güncelle
  Future<bool> updateEvent(Event event) async {
    _isLoading = true;
    notifyListeners();

    try {
      final updatedEvent = await _eventRepository.updateEvent(event);
      final index = _events.indexWhere((e) => e.id == event.id);
      if (index != -1) {
        _events[index] = updatedEvent;
        _filteredEvents = _events;
      }
      if (_selectedEvent?.id == event.id) {
        _selectedEvent = updatedEvent;
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Etkinlik güncellenirken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Etkinlik iptal et
  Future<bool> cancelEvent(String eventId) async {
    try {
      final cancelledEvent = await _eventRepository.cancelEvent(eventId);
      final index = _events.indexWhere((e) => e.id == eventId);
      if (index != -1) {
        _events[index] = cancelledEvent;
        _filteredEvents = _events;
      }
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Etkinlik iptal edilirken bir hata oluştu';
      notifyListeners();
      return false;
    }
  }

  /// Katılım isteği gönder
  Future<bool> requestParticipation(String eventId, String userId) async {
    try {
      await _eventRepository.requestParticipation(eventId, userId);
      await loadEventDetails(eventId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Katılımı onayla
  Future<bool> approveParticipation(String eventId, String userId) async {
    try {
      await _eventRepository.approveParticipation(eventId, userId);
      await loadEventDetails(eventId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Katılımı reddet
  Future<bool> rejectParticipation(String eventId, String userId) async {
    try {
      await _eventRepository.rejectParticipation(eventId, userId);
      await loadEventDetails(eventId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Etkinlikten ayrıl
  Future<bool> leaveEvent(String eventId, String userId) async {
    try {
      await _eventRepository.leaveEvent(eventId, userId);
      await loadEventDetails(eventId);
      await loadUserEvents(userId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Katılımcı bilgilerini getir
  Future<List<User>> getParticipants(String eventId) async {
    final event = await _eventRepository.getEventById(eventId);
    if (event == null) return [];
    
    final participants = <User>[];
    for (final userId in event.participantIds) {
      final user = await _userRepository.getUserById(userId);
      if (user != null) {
        participants.add(user);
      }
    }
    return participants;
  }

  /// Bekleyen isteklerin kullanıcı bilgilerini getir
  Future<List<User>> getPendingRequestUsers(String eventId) async {
    final event = await _eventRepository.getEventById(eventId);
    if (event == null) return [];
    
    final users = <User>[];
    for (final userId in event.pendingRequestIds) {
      final user = await _userRepository.getUserById(userId);
      if (user != null) {
        users.add(user);
      }
    }
    return users;
  }

  /// Hata temizle
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
