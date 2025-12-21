import '../../domain/interfaces/event_repository.dart';
import '../models/event.dart';
import '../services/mock_data_service.dart';
import '../../core/constants/sport_types.dart';

/// In-memory etkinlik repository implementasyonu
class InMemoryEventRepository implements IEventRepository {
  final MockDataService _mockData;

  InMemoryEventRepository(this._mockData);

  @override
  Future<List<Event>> getAllEvents() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _mockData.events.values
        .where((e) => e.status == EventStatus.active && !e.isPast)
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  Future<List<Event>> getEventsByLocation(String city, {String? district}) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _mockData.events.values
        .where((e) => 
            e.status == EventStatus.active &&
            !e.isPast &&
            e.city == city &&
            (district == null || e.district == district))
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  Future<List<Event>> getFilteredEvents(EventFilter filter) async {
    await Future.delayed(const Duration(milliseconds: 150));
    
    var events = _mockData.events.values.where((e) => 
        e.status == EventStatus.active && !e.isPast);

    if (filter.sportType != null) {
      events = events.where((e) => e.sportType == filter.sportType);
    }

    if (filter.dateFrom != null) {
      events = events.where((e) => e.dateTime.isAfter(filter.dateFrom!));
    }

    if (filter.dateTo != null) {
      events = events.where((e) => e.dateTime.isBefore(filter.dateTo!));
    }

    if (filter.hasAvailableSpots == true) {
      events = events.where((e) => !e.isFull);
    }

    if (filter.level != null) {
      events = events.where((e) => e.level == filter.level);
    }

    if (filter.city != null) {
      events = events.where((e) => e.city == filter.city);
    }

    if (filter.district != null) {
      events = events.where((e) => e.district == filter.district);
    }

    return events.toList()..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  Future<Event?> getEventById(String id) async {
    await Future.delayed(const Duration(milliseconds: 50));
    return _mockData.events[id];
  }

  @override
  Future<Event> createEvent(Event event) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _mockData.events[event.id] = event;
    return event;
  }

  @override
  Future<Event> updateEvent(Event event) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _mockData.events[event.id] = event;
    return event;
  }

  @override
  Future<void> deleteEvent(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _mockData.events.remove(id);
  }

  @override
  Future<Event> cancelEvent(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final event = _mockData.events[id];
    if (event == null) throw Exception('Event not found');
    
    final cancelledEvent = event.copyWith(status: EventStatus.cancelled);
    _mockData.events[id] = cancelledEvent;
    return cancelledEvent;
  }

  @override
  Future<void> requestParticipation(String eventId, String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final event = _mockData.events[eventId];
    if (event == null) throw Exception('Event not found');
    
    if (event.participantIds.contains(userId)) {
      throw Exception('Already a participant');
    }
    
    if (event.pendingRequestIds.contains(userId)) {
      throw Exception('Request already pending');
    }

    final updatedEvent = event.copyWith(
      pendingRequestIds: [...event.pendingRequestIds, userId],
    );
    _mockData.events[eventId] = updatedEvent;
  }

  @override
  Future<void> approveParticipation(String eventId, String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final event = _mockData.events[eventId];
    if (event == null) throw Exception('Event not found');
    
    if (event.isFull) {
      throw Exception('Event is full');
    }

    final updatedEvent = event.copyWith(
      participantIds: [...event.participantIds, userId],
      pendingRequestIds: event.pendingRequestIds.where((id) => id != userId).toList(),
    );
    _mockData.events[eventId] = updatedEvent;
  }

  @override
  Future<void> rejectParticipation(String eventId, String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final event = _mockData.events[eventId];
    if (event == null) throw Exception('Event not found');
    
    final updatedEvent = event.copyWith(
      pendingRequestIds: event.pendingRequestIds.where((id) => id != userId).toList(),
    );
    _mockData.events[eventId] = updatedEvent;
  }

  @override
  Future<void> leaveEvent(String eventId, String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final event = _mockData.events[eventId];
    if (event == null) throw Exception('Event not found');
    
    final updatedEvent = event.copyWith(
      participantIds: event.participantIds.where((id) => id != userId).toList(),
    );
    _mockData.events[eventId] = updatedEvent;
  }

  @override
  Future<List<Event>> getUserEvents(String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _mockData.events.values
        .where((e) => e.participantIds.contains(userId))
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  Future<List<Event>> getOrganizedEvents(String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _mockData.events.values
        .where((e) => e.organizerId == userId)
        .toList()
      ..sort((a, b) => b.dateTime.compareTo(a.dateTime));
  }

  @override
  Future<List<String>> getPendingRequests(String eventId) async {
    await Future.delayed(const Duration(milliseconds: 50));
    final event = _mockData.events[eventId];
    return event?.pendingRequestIds ?? [];
  }

  @override
  Future<List<Event>> getUpcomingEvents({int limit = 10}) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _mockData.events.values
        .where((e) => e.status == EventStatus.active && !e.isPast)
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime))
      ..take(limit);
  }
}
