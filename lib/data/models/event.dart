import '../../core/constants/sport_types.dart';

/// Etkinlik modeli
class Event {
  final String id;
  final String name;
  final SportType sportType;
  final String description;
  final DateTime dateTime;
  final String location;
  final String city;
  final String district;
  final int maxParticipants;
  final List<String> participantIds;
  final List<String> pendingRequestIds;
  final String organizerId;
  final EventLevel level;
  final String? equipment;
  final int? minAge;
  final int? maxAge;
  final EventStatus status;
  final String? rules;
  final DateTime createdAt;

  const Event({
    required this.id,
    required this.name,
    required this.sportType,
    required this.description,
    required this.dateTime,
    required this.location,
    required this.city,
    required this.district,
    required this.maxParticipants,
    this.participantIds = const [],
    this.pendingRequestIds = const [],
    required this.organizerId,
    this.level = EventLevel.intermediate,
    this.equipment,
    this.minAge,
    this.maxAge,
    this.status = EventStatus.active,
    this.rules,
    required this.createdAt,
  });

  /// Mevcut katılımcı sayısı
  int get currentParticipants => participantIds.length;
  
  /// Kalan kontenjan
  int get remainingSpots => maxParticipants - currentParticipants;
  
  /// Kontenjan doldu mu?
  bool get isFull => currentParticipants >= maxParticipants;
  
  /// Etkinlik geçti mi?
  bool get isPast => dateTime.isBefore(DateTime.now());
  
  /// Bekleyen istek var mı?
  bool get hasPendingRequests => pendingRequestIds.isNotEmpty;

  Event copyWith({
    String? id,
    String? name,
    SportType? sportType,
    String? description,
    DateTime? dateTime,
    String? location,
    String? city,
    String? district,
    int? maxParticipants,
    List<String>? participantIds,
    List<String>? pendingRequestIds,
    String? organizerId,
    EventLevel? level,
    String? equipment,
    int? minAge,
    int? maxAge,
    EventStatus? status,
    String? rules,
    DateTime? createdAt,
  }) {
    return Event(
      id: id ?? this.id,
      name: name ?? this.name,
      sportType: sportType ?? this.sportType,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
      location: location ?? this.location,
      city: city ?? this.city,
      district: district ?? this.district,
      maxParticipants: maxParticipants ?? this.maxParticipants,
      participantIds: participantIds ?? this.participantIds,
      pendingRequestIds: pendingRequestIds ?? this.pendingRequestIds,
      organizerId: organizerId ?? this.organizerId,
      level: level ?? this.level,
      equipment: equipment ?? this.equipment,
      minAge: minAge ?? this.minAge,
      maxAge: maxAge ?? this.maxAge,
      status: status ?? this.status,
      rules: rules ?? this.rules,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'sportType': sportType.name,
    'description': description,
    'dateTime': dateTime.toIso8601String(),
    'location': location,
    'city': city,
    'district': district,
    'maxParticipants': maxParticipants,
    'participantIds': participantIds,
    'pendingRequestIds': pendingRequestIds,
    'organizerId': organizerId,
    'level': level.name,
    'equipment': equipment,
    'minAge': minAge,
    'maxAge': maxAge,
    'status': status.name,
    'rules': rules,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Event.fromJson(Map<String, dynamic> json) => Event(
    id: json['id'],
    name: json['name'],
    sportType: SportType.values.firstWhere((e) => e.name == json['sportType']),
    description: json['description'],
    dateTime: DateTime.parse(json['dateTime']),
    location: json['location'],
    city: json['city'],
    district: json['district'],
    maxParticipants: json['maxParticipants'],
    participantIds: List<String>.from(json['participantIds'] ?? []),
    pendingRequestIds: List<String>.from(json['pendingRequestIds'] ?? []),
    organizerId: json['organizerId'],
    level: EventLevel.values.firstWhere((e) => e.name == json['level']),
    equipment: json['equipment'],
    minAge: json['minAge'],
    maxAge: json['maxAge'],
    status: EventStatus.values.firstWhere((e) => e.name == json['status']),
    rules: json['rules'],
    createdAt: DateTime.parse(json['createdAt']),
  );
}

/// Etkinlik filtresi
class EventFilter {
  final SportType? sportType;
  final DateTime? dateFrom;
  final DateTime? dateTo;
  final bool? hasAvailableSpots;
  final EventLevel? level;
  final String? city;
  final String? district;

  const EventFilter({
    this.sportType,
    this.dateFrom,
    this.dateTo,
    this.hasAvailableSpots,
    this.level,
    this.city,
    this.district,
  });

  EventFilter copyWith({
    SportType? sportType,
    DateTime? dateFrom,
    DateTime? dateTo,
    bool? hasAvailableSpots,
    EventLevel? level,
    String? city,
    String? district,
  }) {
    return EventFilter(
      sportType: sportType ?? this.sportType,
      dateFrom: dateFrom ?? this.dateFrom,
      dateTo: dateTo ?? this.dateTo,
      hasAvailableSpots: hasAvailableSpots ?? this.hasAvailableSpots,
      level: level ?? this.level,
      city: city ?? this.city,
      district: district ?? this.district,
    );
  }
}
