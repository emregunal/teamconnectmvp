import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/pages/auth/welcome_page.dart';
import 'presentation/pages/auth/login_page.dart';
import 'presentation/pages/auth/register_page.dart';
import 'presentation/pages/auth/onboarding_page.dart';
import 'presentation/pages/main/main_navigation_page.dart';

class TeamConnectApp extends StatelessWidget {
  const TeamConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TeamConnect',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const AuthWrapper(),
      routes: {
        '/welcome': (context) => const WelcomePage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/onboarding': (context) => const OnboardingPage(),
        '/home': (context) => const MainNavigationPage(),
      },
    );
  }
}

/// Auth state wrapper - Kullanıcı durumuna göre yönlendirme
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        // Giriş yapılmamış - Welcome sayfasını göster
        if (!authProvider.isAuthenticated) {
          return const WelcomePage();
        }
        
        // Giriş yapılmış ama onboarding tamamlanmamış
        if (!authProvider.isOnboardingComplete) {
          return const OnboardingPage();
        }
        
        // Giriş yapılmış ve onboarding tamamlanmış
        return const MainNavigationPage();
      },
    );
  }
}
