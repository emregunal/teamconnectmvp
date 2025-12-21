import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

/// Hoş geldin sayfası - Uygulama ilk açıldığında gösterilen sayfa
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  // Tema renkleri
  static const Color _primaryColor = Color(0xFFFF5833);
  static const Color _backgroundDark = Color(0xFF23130F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundDark,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Arka plan görseli (yavaş zoom animasyonlu)
          _buildBackground(),

          // Gradient overlay
          _buildGradientOverlay(),

          // Ana içerik
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _buildGlassCard(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Arka plan görseli
  Widget _buildBackground() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.0, end: 1.1),
      duration: const Duration(seconds: 20),
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: Image.asset(
        'assets/images/welcomePage.png',
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }

  /// Gradient overlay
  Widget _buildGradientOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withOpacity(0.2),
            Colors.black.withOpacity(0.4),
            _backgroundDark,
          ],
          stops: const [0.0, 0.4, 1.0],
        ),
      ),
    );
  }

  /// Cam efektli kart
  Widget _buildGlassCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: _backgroundDark.withOpacity(0.75),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          // Üst çizgi göstergesi
          Container(
            width: 48,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),

          // Logo ve başlık
          _buildLogo()
              .animate()
              .fadeIn(duration: 600.ms)
              .scale(begin: const Offset(0.8, 0.8)),

          const SizedBox(height: 16),

          // Başlık
          Text(
            'TeamConnect',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          )
              .animate()
              .fadeIn(delay: 200.ms, duration: 500.ms),

          const SizedBox(height: 8),

          // Alt başlık
          Text(
            'Ekibinle buluş, anılar biriktir.',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              color: Colors.white.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          )
              .animate()
              .fadeIn(delay: 300.ms, duration: 500.ms),

          const SizedBox(height: 32),

          // Hemen Başla butonu
          _buildPrimaryButton(
            text: 'Hemen Başla',
            onPressed: () => Navigator.pushNamed(context, '/register'),
          )
              .animate()
              .fadeIn(delay: 400.ms, duration: 500.ms)
              .slideY(begin: 0.2),

          const SizedBox(height: 12),

          // Giriş yap butonu
          _buildSecondaryButton(
            text: 'Giriş Yap',
            onPressed: () => Navigator.pushNamed(context, '/login'),
          )
              .animate()
              .fadeIn(delay: 500.ms, duration: 500.ms),

          const SizedBox(height: 24),

          // Sosyal giriş bölümü
          _buildSocialLoginSection()
              .animate()
              .fadeIn(delay: 600.ms, duration: 500.ms),

          const SizedBox(height: 16),

          // Sosyal giriş butonları
          _buildSocialButtons()
              .animate()
              .fadeIn(delay: 700.ms, duration: 500.ms),
        ],
      ),
    );
  }

  /// Logo widget
  Widget _buildLogo() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF5833), Color(0xFFFF7A52)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: _primaryColor.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Icon(
        Icons.groups_rounded,
        color: Colors.white,
        size: 40,
      ),
    );
  }

  /// Ana buton
  Widget _buildPrimaryButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward, size: 20),
          ],
        ),
      ),
    );
  }

  /// İkincil buton
  Widget _buildSecondaryButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: BorderSide(color: Colors.white.withOpacity(0.3)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// Sosyal giriş ayırıcı
  Widget _buildSocialLoginSection() {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.white.withOpacity(0.15))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'veya şununla devam et',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              color: Colors.white.withOpacity(0.5),
            ),
          ),
        ),
        Expanded(child: Divider(color: Colors.white.withOpacity(0.15))),
      ],
    );
  }

  /// Sosyal giriş butonları
  Widget _buildSocialButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Google
        _SocialButton(
          child: CustomPaint(
            size: const Size(24, 24),
            painter: _GoogleLogoPainter(),
          ),
          onPressed: () {},
        ),
        const SizedBox(width: 16),
        // Apple
        _SocialButton(
          child: const Icon(Icons.apple, color: Colors.white, size: 28),
          onPressed: () {},
        ),
      ],
    );
  }
}

/// Sosyal giriş butonu
class _SocialButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onPressed;

  const _SocialButton({required this.child, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Center(child: child),
      ),
    );
  }
}

/// Google logo painter
class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // Mavi
    final bluePaint = Paint()..color = const Color(0xFF4285F4);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, w, h),
      -0.5,
      1.8,
      true,
      bluePaint,
    );

    // Yeşil
    final greenPaint = Paint()..color = const Color(0xFF34A853);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, w, h),
      1.3,
      1.2,
      true,
      greenPaint,
    );

    // Sarı
    final yellowPaint = Paint()..color = const Color(0xFFFBBC05);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, w, h),
      2.5,
      0.9,
      true,
      yellowPaint,
    );

    // Kırmızı
    final redPaint = Paint()..color = const Color(0xFFEA4335);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, w, h),
      3.4,
      1.0,
      true,
      redPaint,
    );

    // Beyaz merkez
    final whitePaint = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(w / 2, h / 2), w * 0.32, whitePaint);

    // Mavi yatay çizgi
    canvas.drawRect(
      Rect.fromLTWH(w * 0.5, h * 0.38, w * 0.45, h * 0.24),
      bluePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
