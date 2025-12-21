import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'app.dart';
import 'data/services/mock_data_service.dart';
import 'data/repositories/in_memory_user_repository.dart';
import 'data/repositories/in_memory_event_repository.dart';
import 'data/repositories/in_memory_chat_repository.dart';
import 'data/repositories/in_memory_notification_repository.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/events_provider.dart';
import 'presentation/providers/chat_provider.dart';
import 'presentation/providers/notifications_provider.dart';
import 'presentation/providers/social_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Türkçe tarih formatlaması için
  await initializeDateFormatting('tr_TR', null);
  
  // Mock data service - singleton
  final mockDataService = MockDataService();
  await mockDataService.initialize();
  
  // Repositories
  final userRepository = InMemoryUserRepository(mockDataService);
  final eventRepository = InMemoryEventRepository(mockDataService);
  final chatRepository = InMemoryChatRepository(mockDataService);
  final notificationRepository = InMemoryNotificationRepository(mockDataService);
  
  runApp(
    MultiProvider(
      providers: [
        // Auth Provider
        ChangeNotifierProvider(
          create: (_) => AuthProvider(userRepository, mockDataService),
        ),
        
        // Events Provider
        ChangeNotifierProvider(
          create: (_) => EventsProvider(eventRepository, userRepository, mockDataService),
        ),
        
        // Chat Provider
        ChangeNotifierProvider(
          create: (_) => ChatProvider(chatRepository, mockDataService),
        ),
        
        // Notifications Provider
        ChangeNotifierProvider(
          create: (_) => NotificationsProvider(notificationRepository, mockDataService),
        ),
        
        // Favorites Provider
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(mockDataService),
        ),
        
        // Social Provider
        ChangeNotifierProvider(
          create: (_) => SocialProvider(userRepository),
        ),
      ],
      child: const TeamConnectApp(),
    ),
  );
}
