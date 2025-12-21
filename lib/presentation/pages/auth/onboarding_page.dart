import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/sport_types.dart';
import '../../providers/auth_provider.dart';

/// Onboarding sayfası - 4 adımlı kullanıcı profil tamamlama
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with TickerProviderStateMixin {
  final _pageController = PageController();
  int _currentPage = 0;

  // Form verileri
  int _age = 25;
  Gender _gender = Gender.male;
  String _selectedCity = '';
  String _selectedDistrict = '';
  final List<String> _selectedInterests = [];

  // Tema renkleri
  static const Color _primaryColor = Color(0xFFEE6C2B);
  static const Color _backgroundDark = Color(0xFF221610);

  // Animasyon kontrolcüleri
  late AnimationController _floatController;
  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _floatController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  /// Sonraki sayfaya geç
  void _nextPage() {
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  /// Önceki sayfaya dön
  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Onboarding tamamla
  Future<void> _completeOnboarding() async {
    final authProvider = context.read<AuthProvider>();
    final success = await authProvider.completeOnboarding(
      age: _age,
      gender: _gender,
      city: _selectedCity.isEmpty ? 'İstanbul' : _selectedCity,
      district: _selectedDistrict.isEmpty
          ? TurkishCities.getDistricts(_selectedCity.isEmpty ? 'İstanbul' : _selectedCity).first
          : _selectedDistrict,
      interests: _selectedInterests.isEmpty
          ? ['Futbol', 'Basketbol', 'Koşu']
          : _selectedInterests,
    );

    if (success && mounted) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundDark,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Mesh gradient arka plan
          _MeshBackground(),

          // Sayfa içerikleri
          SafeArea(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (page) => setState(() => _currentPage = page),
              children: [
                _buildWelcomePage(),
                _buildAgeGenderPage(),
                _buildLocationPage(),
                _buildInterestsPage(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== SAYFA 1: HOŞ GELDİN ====================
  Widget _buildWelcomePage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const Spacer(),

          // Yüzen ikon
          AnimatedBuilder(
            animation: _floatController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, -20 * _floatController.value),
                child: child,
              );
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Glow efekti
                AnimatedBuilder(
                  animation: _glowController,
                  builder: (context, child) {
                    return Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _primaryColor.withOpacity(0.2 + 0.4 * _glowController.value),
                            blurRadius: 40 + 20 * _glowController.value,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                    );
                  },
                ),
                // İkon
                Container(
                  width: 128,
                  height: 128,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF2A1A14),
                    border: Border.all(color: Colors.white.withOpacity(0.15)),
                  ),
                  child: ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Color(0xFFFF5733), Color(0xFFFF8C00)],
                    ).createShader(bounds),
                    child: const Icon(Icons.sports_tennis, size: 64, color: Colors.white),
                  ),
                ),
              ],
            ),
          )
              .animate()
              .fadeIn(duration: 600.ms)
              .scale(begin: const Offset(0.8, 0.8)),

          const SizedBox(height: 40),

          // Metin kartı
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF2A1A14).withOpacity(0.8),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Column(
              children: [
                Text(
                  'Hoş Geldin! 🎉',
                  style: GoogleFonts.beVietnamPro(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'Sana en uygun etkinlikleri gösterebilmemiz için birkaç soru soracağız.',
                  style: GoogleFonts.beVietnamPro(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.7),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
              .animate()
              .fadeIn(delay: 300.ms, duration: 500.ms)
              .slideY(begin: 0.1),

          const Spacer(),

          // Devam butonu
          _PrimaryButton(text: 'Devam Et', onPressed: _nextPage)
              .animate()
              .fadeIn(delay: 500.ms, duration: 500.ms),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  // ==================== SAYFA 2: YAŞ & CİNSİYET ====================
  Widget _buildAgeGenderPage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // Üst navigasyon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _BackButton(onPressed: _previousPage),
              _ProgressIndicator(current: 1, total: 3),
            ],
          ),

          const SizedBox(height: 32),

          // Başlık
          Text(
            'Kendinden\nBahset',
            style: GoogleFonts.beVietnamPro(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.1,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Sana en uygun etkinlikleri bulmamız için seni tanımamız lazım.',
            style: GoogleFonts.beVietnamPro(
              fontSize: 16,
              color: Colors.white.withOpacity(0.6),
            ),
          ),

          const SizedBox(height: 32),

          // Form kartı
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.03),
                borderRadius: BorderRadius.circular(40),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Column(
                children: [
                  // Yaş bölümü
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Kaç yaşındasın?',
                        style: GoogleFonts.beVietnamPro(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      Text(
                        '$_age',
                        style: GoogleFonts.beVietnamPro(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: _primaryColor,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Yaş slider
                  _buildAgeSlider(),

                  const SizedBox(height: 48),

                  // Ayırıcı
                  Container(
                    height: 1,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.white.withOpacity(0.1),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Cinsiyet bölümü
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Cinsiyet',
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Cinsiyet toggle
                  _buildGenderToggle(),

                  const Spacer(),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          _PrimaryButton(text: 'Devam Et', onPressed: _nextPage, showArrow: true),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  /// Yaş slider'ı
  Widget _buildAgeSlider() {
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: _primaryColor,
            inactiveTrackColor: Colors.black.withOpacity(0.4),
            thumbColor: _primaryColor,
            overlayColor: _primaryColor.withOpacity(0.2),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 14),
            trackHeight: 8,
          ),
          child: Slider(
            value: _age.toDouble(),
            min: 16,
            max: 70,
            onChanged: (value) => setState(() => _age = value.round()),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('16', style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.3))),
              Text('70+', style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.3))),
            ],
          ),
        ),
      ],
    );
  }

  /// Cinsiyet toggle'ı
  Widget _buildGenderToggle() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        children: Gender.values.map((gender) {
          final isSelected = _gender == gender;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _gender = gender),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: isSelected ? _primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(50),
                  boxShadow: isSelected
                      ? [BoxShadow(color: _primaryColor.withOpacity(0.4), blurRadius: 15)]
                      : null,
                ),
                child: Text(
                  gender.displayName,
                  style: GoogleFonts.beVietnamPro(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ==================== SAYFA 3: KONUM ====================
  Widget _buildLocationPage() {
    final districts = _selectedCity.isNotEmpty
        ? TurkishCities.getDistricts(_selectedCity)
        : <String>[];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 16),

          // Üst navigasyon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _BackButton(onPressed: _previousPage),
              _ProgressIndicator(current: 2, total: 3),
            ],
          ),

          const SizedBox(height: 48),

          // Başlık
          Text(
            'Nerede Yaşıyorsun?',
            style: GoogleFonts.beVietnamPro(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 12),

          Text(
            'Yakınındaki etkinlikleri radarımıza alalım.',
            style: GoogleFonts.beVietnamPro(
              fontSize: 16,
              color: Colors.white.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 48),

          // Şehir seçici
          _LocationDropdown(
            label: 'ŞEHİR',
            icon: Icons.location_city,
            value: _selectedCity,
            placeholder: 'İl Seçiniz',
            items: TurkishCities.cities,
            onChanged: (value) {
              setState(() {
                _selectedCity = value ?? '';
                _selectedDistrict = '';
              });
            },
          ),

          const SizedBox(height: 20),

          // İlçe seçici
          _LocationDropdown(
            label: 'İLÇE',
            icon: Icons.location_on,
            value: _selectedDistrict,
            placeholder: 'İlçe Seçiniz',
            items: districts,
            enabled: _selectedCity.isNotEmpty,
            onChanged: (value) => setState(() => _selectedDistrict = value ?? ''),
          ),

          const Spacer(),

          // Bilgi notu
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.03),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.info_outline, color: _primaryColor, size: 16),
                const SizedBox(width: 8),
                Text(
                  'Konumunu daha sonra değiştirebilirsin',
                  style: GoogleFonts.beVietnamPro(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          _PrimaryButton(text: 'Devam Et', onPressed: _nextPage, showArrow: true),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  // ==================== SAYFA 4: İLGİ ALANLARI ====================
  Widget _buildInterestsPage() {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),

              // Başlık
              Text(
                'İlgi Alanların Neler?',
                style: GoogleFonts.beVietnamPro(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'En az 3 tane seçerek ekibini filtrele.',
                style: GoogleFonts.beVietnamPro(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.5),
                ),
              ),

              const SizedBox(height: 32),

              // Chip grid
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 100),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: _interestItems.map((item) {
                      final isSelected = _selectedInterests.contains(item['name']);
                      return _InterestChip(
                        name: item['name'] as String,
                        icon: item['icon'] as IconData,
                        isSelected: isSelected,
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              _selectedInterests.remove(item['name']);
                            } else {
                              _selectedInterests.add(item['name'] as String);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Alt gradient ve buton
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 32),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  _backgroundDark.withOpacity(0),
                  _backgroundDark.withOpacity(0.9),
                  _backgroundDark,
                ],
              ),
            ),
            child: Consumer<AuthProvider>(
              builder: (context, auth, _) {
                return _GradientButton(
                  text: 'TAMAMLA',
                  isLoading: auth.isLoading,
                  onPressed: _completeOnboarding,
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  // İlgi alanları listesi
  final List<Map<String, dynamic>> _interestItems = [
    {'name': 'Futbol', 'icon': Icons.sports_soccer},
    {'name': 'Basketbol', 'icon': Icons.sports_basketball},
    {'name': 'Konser', 'icon': Icons.music_note},
    {'name': 'Kamp', 'icon': Icons.forest},
    {'name': 'Yüzme', 'icon': Icons.pool},
    {'name': 'E-Spor', 'icon': Icons.sports_esports},
    {'name': 'Tiyatro', 'icon': Icons.theater_comedy},
    {'name': 'Voleybol', 'icon': Icons.sports_volleyball},
    {'name': 'Tenis', 'icon': Icons.sports_tennis},
    {'name': 'Yoga', 'icon': Icons.self_improvement},
    {'name': 'Sanat', 'icon': Icons.palette},
    {'name': 'Yemek', 'icon': Icons.restaurant},
  ];
}

// ==================== YARDIMCI WIDGET'LAR ====================

/// Mesh gradient arka plan
class _MeshBackground extends StatelessWidget {
  static const Color _primaryColor = Color(0xFFEE6C2B);
  static const Color _backgroundDark = Color(0xFF221610);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(color: _backgroundDark),
        Positioned(
          top: -100,
          left: -100,
          child: Container(
            width: 400,
            height: 400,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [_primaryColor.withOpacity(0.4), Colors.transparent],
              ),
            ),
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).size.height * 0.4,
          left: -150,
          child: Container(
            width: 500,
            height: 500,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [const Color(0xFF6D28D9).withOpacity(0.2), Colors.transparent],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -100,
          right: -100,
          child: Container(
            width: 350,
            height: 350,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [_primaryColor.withOpacity(0.3), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Geri butonu
class _BackButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _BackButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
      ),
    );
  }
}

/// İlerleme göstergesi
class _ProgressIndicator extends StatelessWidget {
  final int current;
  final int total;
  const _ProgressIndicator({required this.current, required this.total});

  static const Color _primaryColor = Color(0xFFEE6C2B);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(total, (index) {
        final isActive = index < current;
        final isCurrent = index == current - 1;
        return Container(
          width: isCurrent ? 24 : 8,
          height: 4,
          margin: const EdgeInsets.only(left: 4),
          decoration: BoxDecoration(
            color: isActive || isCurrent ? _primaryColor : Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }
}

/// Ana buton
class _PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool showArrow;

  const _PrimaryButton({
    required this.text,
    required this.onPressed,
    this.showArrow = false,
  });

  static const Color _primaryColor = Color(0xFFEE6C2B);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: _primaryColor,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: _primaryColor.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: GoogleFonts.beVietnamPro(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            if (showArrow) ...[
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
            ],
          ],
        ),
      ),
    );
  }
}

/// Gradient buton
class _GradientButton extends StatelessWidget {
  final String text;
  final bool isLoading;
  final VoidCallback onPressed;

  const _GradientButton({
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFEE6C2B), Color(0xFFFF9F6E)],
          ),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            else ...[
              Text(
                text,
                style: GoogleFonts.beVietnamPro(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
            ],
          ],
        ),
      ),
    );
  }
}

/// Konum dropdown'ı
class _LocationDropdown extends StatelessWidget {
  final String label;
  final IconData icon;
  final String value;
  final String placeholder;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final bool enabled;

  const _LocationDropdown({
    required this.label,
    required this.icon,
    required this.value,
    required this.placeholder,
    required this.items,
    required this.onChanged,
    this.enabled = true,
  });

  static const Color _primaryColor = Color(0xFFEE6C2B);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 6),
          child: Text(
            label,
            style: GoogleFonts.beVietnamPro(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.white.withOpacity(0.5),
              letterSpacing: 1.5,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: DropdownButtonFormField<String>(
            value: value.isEmpty ? null : value,
            hint: Text(placeholder, style: TextStyle(color: Colors.white.withOpacity(0.4))),
            dropdownColor: const Color(0xFF2A1A14),
            icon: Icon(Icons.expand_more, color: Colors.white.withOpacity(0.4)),
            decoration: InputDecoration(
              prefixIcon: Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: enabled ? _primaryColor.withOpacity(0.2) : Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: enabled ? _primaryColor : Colors.white.withOpacity(0.6), size: 20),
              ),
              filled: true,
              fillColor: Colors.transparent,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            style: GoogleFonts.beVietnamPro(color: Colors.white, fontSize: 16),
            items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
            onChanged: enabled ? onChanged : null,
          ),
        ),
      ],
    );
  }
}

/// İlgi alanı chip'i
class _InterestChip extends StatelessWidget {
  final String name;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _InterestChip({
    required this.name,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  static const Color _primaryColor = Color(0xFFEE6C2B);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? _primaryColor : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.white.withOpacity(0.1),
          ),
          boxShadow: isSelected
              ? [BoxShadow(color: _primaryColor.withOpacity(0.4), blurRadius: 20)]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? Colors.white : Colors.white.withOpacity(0.8), size: 20),
            const SizedBox(width: 8),
            Text(
              name,
              style: GoogleFonts.beVietnamPro(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? Colors.white : Colors.white.withOpacity(0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
