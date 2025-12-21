import 'package:uuid/uuid.dart';
import '../models/user.dart';
import '../models/event.dart';
import '../models/message.dart';
import '../models/notification.dart';
import '../models/rating.dart';
import '../models/report.dart';
import '../models/participation.dart';
import '../../core/constants/sport_types.dart';

/// Mock veri servisi - Uygulama başlangıcında örnek verilerle doldurur
class MockDataService {
  static final MockDataService _instance = MockDataService._internal();
  factory MockDataService() => _instance;
  MockDataService._internal();

  final _uuid = const Uuid();
  
  // In-memory storage
  final Map<String, User> users = {};
  final Map<String, Event> events = {};
  final Map<String, List<Message>> messages = {}; // eventId -> messages
  final Map<String, List<AppNotification>> notifications = {}; // userId -> notifications
  final Map<String, List<Rating>> ratings = {}; // toUserId -> ratings
  final List<Report> reports = [];
  final Map<String, List<Favorite>> favorites = {}; // userId -> favorites
  final List<ParticipationRequest> participationRequests = [];

  bool _initialized = false;

  /// Mock verileri başlat
  Future<void> initialize() async {
    if (_initialized) return;
    
    await _createMockUsers();
    await _createMockEvents();
    await _createMockMessages();
    await _createMockNotifications();
    
    _initialized = true;
  }

  Future<void> _createMockUsers() async {
    final mockUsers = [
      User(
        id: 'user_1',
        email: 'ahmet@example.com',
        name: 'Ahmet Yılmaz',
        age: 28,
        gender: Gender.male,
        city: 'İstanbul',
        district: 'Kadıköy',
        interests: ['Futbol', 'Basketbol', 'Koşu'],
        about: 'Haftasonu maçlarına bayılırım! 🏃‍♂️⚽',
        joinedAt: DateTime.now().subtract(const Duration(days: 120)),
        averageRating: 4.5,
        totalRatings: 12,
        attendedEventsCount: 15,
        hasCompletedOnboarding: true,
      ),
      User(
        id: 'user_2',
        email: 'elif@example.com',
        name: 'Elif Demir',
        age: 25,
        gender: Gender.female,
        city: 'İstanbul',
        district: 'Beşiktaş',
        interests: ['Voleybol', 'Yoga', 'Yüzme'],
        about: 'Spor hayatımın vazgeçilmezi 💪',
        joinedAt: DateTime.now().subtract(const Duration(days: 90)),
        averageRating: 4.8,
        totalRatings: 8,
        attendedEventsCount: 10,
        hasCompletedOnboarding: true,
      ),
      User(
        id: 'user_3',
        email: 'mehmet@example.com',
        name: 'Mehmet Kaya',
        age: 32,
        gender: Gender.male,
        city: 'İstanbul',
        district: 'Üsküdar',
        interests: ['Tenis', 'Bisiklet', 'Fitness'],
        about: 'Tenis partner arıyorum! 🎾',
        joinedAt: DateTime.now().subtract(const Duration(days: 200)),
        averageRating: 4.2,
        totalRatings: 20,
        attendedEventsCount: 25,
        hasCompletedOnboarding: true,
      ),
      User(
        id: 'user_4',
        email: 'zeynep@example.com',
        name: 'Zeynep Arslan',
        age: 27,
        gender: Gender.female,
        city: 'İstanbul',
        district: 'Kadıköy',
        interests: ['Basketbol', 'Dans', 'Koşu'],
        about: 'Basketbol takımı kuruyoruz, katılın! 🏀',
        joinedAt: DateTime.now().subtract(const Duration(days: 60)),
        averageRating: 4.9,
        totalRatings: 5,
        attendedEventsCount: 7,
        hasCompletedOnboarding: true,
      ),
      User(
        id: 'user_5',
        email: 'can@example.com',
        name: 'Can Özkan',
        age: 30,
        gender: Gender.male,
        city: 'Ankara',
        district: 'Çankaya',
        interests: ['Futbol', 'Yürüyüş', 'Badminton'],
        about: 'Ankara\'da spor etkinlikleri organize ediyorum',
        joinedAt: DateTime.now().subtract(const Duration(days: 150)),
        averageRating: 4.6,
        totalRatings: 15,
        attendedEventsCount: 18,
        hasCompletedOnboarding: true,
      ),
      User(
        id: 'admin_1',
        email: 'admin@teamconnect.com',
        name: 'Admin User',
        age: 35,
        gender: Gender.male,
        city: 'İstanbul',
        district: 'Şişli',
        interests: [],
        about: 'TeamConnect Yöneticisi',
        joinedAt: DateTime.now().subtract(const Duration(days: 365)),
        isAdmin: true,
        hasCompletedOnboarding: true,
      ),
    ];

    for (final user in mockUsers) {
      users[user.id] = user;
    }
  }

  Future<void> _createMockEvents() async {
    final now = DateTime.now();
    
    final mockEvents = [
      Event(
        id: 'event_1',
        name: 'Hafta Sonu Futbol Maçı',
        sportType: SportType.football,
        description: 'Kadıköy Sahil\'de dostane bir 7v7 futbol maçı. Herkes davetlidir! Forma getirmeyi unutmayın.',
        dateTime: now.add(const Duration(days: 2, hours: 10)),
        location: 'Kadıköy Sahil Spor Kompleksi',
        city: 'İstanbul',
        district: 'Kadıköy',
        maxParticipants: 14,
        participantIds: ['user_1', 'user_3'],
        pendingRequestIds: ['user_5'],
        organizerId: 'user_1',
        level: EventLevel.intermediate,
        equipment: 'Krampon ve forma getiriniz',
        minAge: 18,
        maxAge: 45,
        rules: '• Fair play kurallarına uyulacaktır\n• Maç süresi 2x30 dakika\n• Takımlar etkinlik günü belirlenecek',
        createdAt: now.subtract(const Duration(days: 3)),
      ),
      Event(
        id: 'event_2',
        name: 'Voleybol Antrenmanı',
        sportType: SportType.volleyball,
        description: 'Başlangıç ve orta seviye voleybol antrenmanı. Yeni başlayanlar da katılabilir!',
        dateTime: now.add(const Duration(days: 3, hours: 18)),
        location: 'Beşiktaş Spor Salonu',
        city: 'İstanbul',
        district: 'Beşiktaş',
        maxParticipants: 12,
        participantIds: ['user_2', 'user_4'],
        pendingRequestIds: [],
        organizerId: 'user_2',
        level: EventLevel.beginner,
        equipment: 'Spor ayakkabısı yeterli',
        rules: '• Antrenman 2 saat sürecektir\n• Top salonda mevcut',
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      Event(
        id: 'event_3',
        name: 'Sabah Koşusu',
        sportType: SportType.running,
        description: 'Caddebostan sahilinde güne enerjik başlama! 5km tempo koşu.',
        dateTime: now.add(const Duration(days: 1, hours: 7)),
        location: 'Caddebostan Sahil Yolu',
        city: 'İstanbul',
        district: 'Kadıköy',
        maxParticipants: 20,
        participantIds: ['user_1', 'user_4'],
        pendingRequestIds: [],
        organizerId: 'user_4',
        level: EventLevel.beginner,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      Event(
        id: 'event_4',
        name: 'Tenis Turnuvası',
        sportType: SportType.tennis,
        description: 'Amatör tenis turnuvası. Tek erkekler ve tek kadınlar kategorileri.',
        dateTime: now.add(const Duration(days: 7, hours: 9)),
        location: 'Üsküdar Tenis Kulübü',
        city: 'İstanbul',
        district: 'Üsküdar',
        maxParticipants: 16,
        participantIds: ['user_3'],
        pendingRequestIds: ['user_1', 'user_2'],
        organizerId: 'user_3',
        level: EventLevel.intermediate,
        equipment: 'Kendi raketinizi getirin',
        rules: '• Turnuva tek eleme sistemi\n• Her maç 2 set\n• Tie-break uygulanacak',
        createdAt: now.subtract(const Duration(days: 5)),
      ),
      Event(
        id: 'event_5',
        name: 'Basketbol 3v3',
        sportType: SportType.basketball,
        description: 'Hızlı ve eğlenceli 3v3 basketbol! Yarı saha maçları.',
        dateTime: now.add(const Duration(days: 4, hours: 17)),
        location: 'Kadıköy Açık Basketbol Sahası',
        city: 'İstanbul',
        district: 'Kadıköy',
        maxParticipants: 12,
        participantIds: ['user_4', 'user_1'],
        pendingRequestIds: [],
        organizerId: 'user_4',
        level: EventLevel.intermediate,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      Event(
        id: 'event_6',
        name: 'Yoga Seansı',
        sportType: SportType.yoga,
        description: 'Parkta açık hava yoga seansı. Stres atın, esneklik kazanın!',
        dateTime: now.add(const Duration(days: 2, hours: 8)),
        location: 'Maçka Parkı',
        city: 'İstanbul',
        district: 'Beşiktaş',
        maxParticipants: 15,
        participantIds: ['user_2'],
        pendingRequestIds: [],
        organizerId: 'user_2',
        level: EventLevel.beginner,
        equipment: 'Yoga matı getirin',
        createdAt: now.subtract(const Duration(days: 4)),
      ),
    ];

    for (final event in mockEvents) {
      events[event.id] = event;
    }
  }

  Future<void> _createMockMessages() async {
    final now = DateTime.now();
    
    // Event 1 messages
    messages['event_1'] = [
      Message(
        id: 'msg_1',
        eventId: 'event_1',
        senderId: 'user_1',
        senderName: 'Ahmet Yılmaz',
        content: 'Herkese merhaba! Etkinliğe hoş geldiniz 👋',
        timestamp: now.subtract(const Duration(hours: 5)),
        isAnnouncement: true,
      ),
      Message(
        id: 'msg_2',
        eventId: 'event_1',
        senderId: 'user_3',
        senderName: 'Mehmet Kaya',
        content: 'Merhaba Ahmet, saat kaçta buluşuyoruz?',
        timestamp: now.subtract(const Duration(hours: 4)),
      ),
      Message(
        id: 'msg_3',
        eventId: 'event_1',
        senderId: 'user_1',
        senderName: 'Ahmet Yılmaz',
        content: '10:00\'da sahada olalım. Isınma için erken gelebilirsiniz.',
        timestamp: now.subtract(const Duration(hours: 3)),
      ),
    ];

    // Event 2 messages
    messages['event_2'] = [
      Message(
        id: 'msg_4',
        eventId: 'event_2',
        senderId: 'user_2',
        senderName: 'Elif Demir',
        content: 'Antrenman için hazır mısınız? 🏐',
        timestamp: now.subtract(const Duration(hours: 2)),
        isAnnouncement: true,
      ),
    ];
  }

  Future<void> _createMockNotifications() async {
    final now = DateTime.now();
    
    notifications['user_1'] = [
      AppNotification(
        id: 'notif_1',
        userId: 'user_1',
        type: NotificationType.participationRequest,
        title: 'Yeni Katılım İsteği',
        body: 'Can Özkan "Hafta Sonu Futbol Maçı" etkinliğine katılmak istiyor.',
        timestamp: now.subtract(const Duration(hours: 2)),
        relatedEventId: 'event_1',
        relatedUserId: 'user_5',
      ),
      AppNotification(
        id: 'notif_2',
        userId: 'user_1',
        type: NotificationType.eventReminder,
        title: 'Etkinlik Hatırlatma',
        body: '"Sabah Koşusu" yarın gerçekleşecek!',
        timestamp: now.subtract(const Duration(hours: 12)),
        relatedEventId: 'event_3',
        isRead: true,
      ),
    ];
  }

  /// Yeni kullanıcı ID'si oluştur
  String generateUserId() => 'user_${_uuid.v4().substring(0, 8)}';
  
  /// Yeni etkinlik ID'si oluştur
  String generateEventId() => 'event_${_uuid.v4().substring(0, 8)}';
  
  /// Yeni mesaj ID'si oluştur
  String generateMessageId() => 'msg_${_uuid.v4().substring(0, 8)}';
  
  /// Yeni bildirim ID'si oluştur
  String generateNotificationId() => 'notif_${_uuid.v4().substring(0, 8)}';
}
