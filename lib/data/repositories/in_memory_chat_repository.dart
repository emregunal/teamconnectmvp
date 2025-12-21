import 'dart:async';
import '../../domain/interfaces/chat_repository.dart';
import '../models/message.dart';
import '../services/mock_data_service.dart';

/// In-memory sohbet repository implementasyonu
class InMemoryChatRepository implements IChatRepository {
  final MockDataService _mockData;
  final Map<String, StreamController<List<Message>>> _messageStreams = {};

  InMemoryChatRepository(this._mockData);

  @override
  Future<List<Message>> getEventMessages(String eventId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final messages = _mockData.messages[eventId] ?? [];
    return messages..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  }

  @override
  Future<Message> sendMessage(Message message) async {
    await Future.delayed(const Duration(milliseconds: 50));
    _mockData.messages.putIfAbsent(message.eventId, () => []);
    _mockData.messages[message.eventId]!.add(message);
    
    // Notify stream subscribers
    _notifyMessageUpdate(message.eventId);
    
    return message;
  }

  @override
  Future<Message> sendAnnouncement(Message message) async {
    final announcement = Message(
      id: message.id,
      eventId: message.eventId,
      senderId: message.senderId,
      senderName: message.senderName,
      senderPhoto: message.senderPhoto,
      content: message.content,
      timestamp: message.timestamp,
      isAnnouncement: true,
    );
    return sendMessage(announcement);
  }

  @override
  Stream<List<Message>> watchEventMessages(String eventId) {
    _messageStreams.putIfAbsent(
      eventId, 
      () => StreamController<List<Message>>.broadcast(),
    );
    
    // Emit current messages immediately
    Future.microtask(() async {
      final messages = await getEventMessages(eventId);
      if (!_messageStreams[eventId]!.isClosed) {
        _messageStreams[eventId]!.add(messages);
      }
    });
    
    return _messageStreams[eventId]!.stream;
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    await Future.delayed(const Duration(milliseconds: 50));
    for (final eventId in _mockData.messages.keys) {
      _mockData.messages[eventId]!.removeWhere((m) => m.id == messageId);
      _notifyMessageUpdate(eventId);
    }
  }

  void _notifyMessageUpdate(String eventId) {
    if (_messageStreams.containsKey(eventId) && !_messageStreams[eventId]!.isClosed) {
      final messages = _mockData.messages[eventId] ?? [];
      _messageStreams[eventId]!.add(messages..sort((a, b) => a.timestamp.compareTo(b.timestamp)));
    }
  }

  void dispose() {
    for (final controller in _messageStreams.values) {
      controller.close();
    }
  }
}
