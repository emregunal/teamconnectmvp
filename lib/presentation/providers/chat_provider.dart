import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../data/models/message.dart';
import '../../data/repositories/in_memory_chat_repository.dart';
import '../../data/services/mock_data_service.dart';

/// Sohbet durumu yönetimi
class ChatProvider extends ChangeNotifier {
  final InMemoryChatRepository _chatRepository;
  final MockDataService _mockData;

  Map<String, List<Message>> _eventMessages = {};
  String? _currentEventId;
  bool _isLoading = false;
  String? _error;
  StreamSubscription? _messageSubscription;

  ChatProvider(this._chatRepository, this._mockData);

  List<Message> get currentMessages => _eventMessages[_currentEventId] ?? [];
  String? get currentEventId => _currentEventId;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Etkinlik sohbetini aç
  Future<void> openEventChat(String eventId) async {
    _currentEventId = eventId;
    _isLoading = true;
    notifyListeners();

    try {
      // Cancel previous subscription
      await _messageSubscription?.cancel();
      
      // Load initial messages
      final messages = await _chatRepository.getEventMessages(eventId);
      _eventMessages[eventId] = messages;
      
      // Subscribe to real-time updates
      _messageSubscription = _chatRepository.watchEventMessages(eventId).listen((messages) {
        _eventMessages[eventId] = messages;
        notifyListeners();
      });

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Mesajlar yüklenirken bir hata oluştu';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Mesaj gönder
  Future<bool> sendMessage({
    required String eventId,
    required String senderId,
    required String senderName,
    String? senderPhoto,
    required String content,
  }) async {
    try {
      final message = Message(
        id: _mockData.generateMessageId(),
        eventId: eventId,
        senderId: senderId,
        senderName: senderName,
        senderPhoto: senderPhoto,
        content: content,
        timestamp: DateTime.now(),
      );

      await _chatRepository.sendMessage(message);
      return true;
    } catch (e) {
      _error = 'Mesaj gönderilemedi';
      notifyListeners();
      return false;
    }
  }

  /// Duyuru gönder (organizatör)
  Future<bool> sendAnnouncement({
    required String eventId,
    required String senderId,
    required String senderName,
    String? senderPhoto,
    required String content,
  }) async {
    try {
      final message = Message(
        id: _mockData.generateMessageId(),
        eventId: eventId,
        senderId: senderId,
        senderName: senderName,
        senderPhoto: senderPhoto,
        content: content,
        timestamp: DateTime.now(),
        isAnnouncement: true,
      );

      await _chatRepository.sendAnnouncement(message);
      return true;
    } catch (e) {
      _error = 'Duyuru gönderilemedi';
      notifyListeners();
      return false;
    }
  }

  /// Sohbeti kapat
  void closeChat() {
    _messageSubscription?.cancel();
    _currentEventId = null;
    notifyListeners();
  }

  /// Hata temizle
  void clearError() {
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _messageSubscription?.cancel();
    super.dispose();
  }
}
