/// Değerlendirme modeli
class Rating {
  final String id;
  final String eventId;
  final String fromUserId;
  final String toUserId;
  final int score; // 1-5
  final DateTime timestamp;
  final bool attended; // Etkinliğe geldi mi?

  const Rating({
    required this.id,
    required this.eventId,
    required this.fromUserId,
    required this.toUserId,
    required this.score,
    required this.timestamp,
    this.attended = true,
  });

  Rating copyWith({
    String? id,
    String? eventId,
    String? fromUserId,
    String? toUserId,
    int? score,
    DateTime? timestamp,
    bool? attended,
  }) {
    return Rating(
      id: id ?? this.id,
      eventId: eventId ?? this.eventId,
      fromUserId: fromUserId ?? this.fromUserId,
      toUserId: toUserId ?? this.toUserId,
      score: score ?? this.score,
      timestamp: timestamp ?? this.timestamp,
      attended: attended ?? this.attended,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'eventId': eventId,
    'fromUserId': fromUserId,
    'toUserId': toUserId,
    'score': score,
    'timestamp': timestamp.toIso8601String(),
    'attended': attended,
  };

  factory Rating.fromJson(Map<String, dynamic> json) => Rating(
    id: json['id'],
    eventId: json['eventId'],
    fromUserId: json['fromUserId'],
    toUserId: json['toUserId'],
    score: json['score'],
    timestamp: DateTime.parse(json['timestamp']),
    attended: json['attended'] ?? true,
  );
}

/// Etkinlik geri bildirimi
class EventFeedback {
  final String id;
  final String eventId;
  final String userId;
  final bool satisfied; // Evet/Hayır
  final DateTime timestamp;

  const EventFeedback({
    required this.id,
    required this.eventId,
    required this.userId,
    required this.satisfied,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'eventId': eventId,
    'userId': userId,
    'satisfied': satisfied,
    'timestamp': timestamp.toIso8601String(),
  };

  factory EventFeedback.fromJson(Map<String, dynamic> json) => EventFeedback(
    id: json['id'],
    eventId: json['eventId'],
    userId: json['userId'],
    satisfied: json['satisfied'],
    timestamp: DateTime.parse(json['timestamp']),
  );
}
