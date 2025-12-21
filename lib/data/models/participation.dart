import '../../core/constants/sport_types.dart';

/// Katılım isteği modeli
class ParticipationRequest {
  final String id;
  final String eventId;
  final String userId;
  final ParticipationStatus status;
  final DateTime requestedAt;
  final DateTime? respondedAt;

  const ParticipationRequest({
    required this.id,
    required this.eventId,
    required this.userId,
    required this.status,
    required this.requestedAt,
    this.respondedAt,
  });

  ParticipationRequest copyWith({
    String? id,
    String? eventId,
    String? userId,
    ParticipationStatus? status,
    DateTime? requestedAt,
    DateTime? respondedAt,
  }) {
    return ParticipationRequest(
      id: id ?? this.id,
      eventId: eventId ?? this.eventId,
      userId: userId ?? this.userId,
      status: status ?? this.status,
      requestedAt: requestedAt ?? this.requestedAt,
      respondedAt: respondedAt ?? this.respondedAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'eventId': eventId,
    'userId': userId,
    'status': status.name,
    'requestedAt': requestedAt.toIso8601String(),
    'respondedAt': respondedAt?.toIso8601String(),
  };

  factory ParticipationRequest.fromJson(Map<String, dynamic> json) => ParticipationRequest(
    id: json['id'],
    eventId: json['eventId'],
    userId: json['userId'],
    status: ParticipationStatus.values.firstWhere((e) => e.name == json['status']),
    requestedAt: DateTime.parse(json['requestedAt']),
    respondedAt: json['respondedAt'] != null ? DateTime.parse(json['respondedAt']) : null,
  );
}

/// Favori modeli
class Favorite {
  final String id;
  final String userId;
  final String eventId;
  final DateTime addedAt;

  const Favorite({
    required this.id,
    required this.userId,
    required this.eventId,
    required this.addedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'eventId': eventId,
    'addedAt': addedAt.toIso8601String(),
  };

  factory Favorite.fromJson(Map<String, dynamic> json) => Favorite(
    id: json['id'],
    userId: json['userId'],
    eventId: json['eventId'],
    addedAt: DateTime.parse(json['addedAt']),
  );
}
