/// Mesaj modeli
class Message {
  final String id;
  final String eventId;
  final String senderId;
  final String senderName;
  final String? senderPhoto;
  final String content;
  final DateTime timestamp;
  final bool isAnnouncement;

  const Message({
    required this.id,
    required this.eventId,
    required this.senderId,
    required this.senderName,
    this.senderPhoto,
    required this.content,
    required this.timestamp,
    this.isAnnouncement = false,
  });

  Message copyWith({
    String? id,
    String? eventId,
    String? senderId,
    String? senderName,
    String? senderPhoto,
    String? content,
    DateTime? timestamp,
    bool? isAnnouncement,
  }) {
    return Message(
      id: id ?? this.id,
      eventId: eventId ?? this.eventId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      senderPhoto: senderPhoto ?? this.senderPhoto,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      isAnnouncement: isAnnouncement ?? this.isAnnouncement,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'eventId': eventId,
    'senderId': senderId,
    'senderName': senderName,
    'senderPhoto': senderPhoto,
    'content': content,
    'timestamp': timestamp.toIso8601String(),
    'isAnnouncement': isAnnouncement,
  };

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    id: json['id'],
    eventId: json['eventId'],
    senderId: json['senderId'],
    senderName: json['senderName'],
    senderPhoto: json['senderPhoto'],
    content: json['content'],
    timestamp: DateTime.parse(json['timestamp']),
    isAnnouncement: json['isAnnouncement'] ?? false,
  );
}
