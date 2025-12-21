import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/sport_types.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../providers/auth_provider.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _pageController = PageController();
  int _currentPage = 0;
  
  // Form data
  int _age = 25;
  Gender _gender = Gender.other;
  String _selectedCity = 'İstanbul';
  String _selectedDistrict = '';
  final List<String> _selectedInterests = [];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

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

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _completeOnboarding() async {
    final authProvider = context.read<AuthProvider>();
    final success = await authProvider.completeOnboarding(
      age: _age,
      gender: _gender,
      city: _selectedCity,
      district: _selectedDistrict.isEmpty 
        ? TurkishCities.getDistricts(_selectedCity).first 
        : _selectedDistrict,
      interests: _selectedInterests,
    );

    if (success && mounted) {
      // Navigation will be handled by router
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: AnimatedBackground(
        isDark: isDark,
        child: SafeArea(
          child: Column(
            children: [
              // Progress indicator
              Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMedium),
                child: Row(
                  children: List.generate(4, (index) {
                    return Expanded(
                      child: Container(
                        height: 4,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          color: index <= _currentPage
                            ? AppColors.primary
                            : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // Pages
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (page) => setState(() => _currentPage = page),
                  children: [
                    _buildWelcomePage(theme),
                    _buildAgePage(theme),
                    _buildLocationPage(theme),
                    _buildInterestsPage(theme),
                  ],
                ),
              ),

              // Navigation buttons
              Padding(
                padding: const EdgeInsets.all(AppTheme.spacingLarge),
                child: Row(
                  children: [
                    if (_currentPage > 0)
                      Expanded(
                        child: OutlineButton(
                          text: 'Geri',
                          onPressed: _previousPage,
                        ),
                      ),
                    if (_currentPage > 0)
                      const SizedBox(width: AppTheme.spacingMedium),
                    Expanded(
                      flex: _currentPage == 0 ? 1 : 0,
                      child: Consumer<AuthProvider>(
                        builder: (context, auth, _) {
                          return GradientButton(
                            text: _currentPage == 3 ? 'Tamamla' : 'Devam Et',
                            isLoading: auth.isLoading,
                            onPressed: _nextPage,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomePage(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacingLarge),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Icon(
              Icons.sports_rounded,
              color: Colors.white,
              size: 60,
            ),
          )
          .animate()
          .fadeIn(duration: 600.ms)
          .scale(begin: const Offset(0.5, 0.5)),
          
          const SizedBox(height: 40),
          
          Text(
            'Hoş Geldin! 🎉',
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          )
          .animate()
          .fadeIn(delay: 200.ms, duration: 500.ms),
          
          const SizedBox(height: 16),
          
          Text(
            'Sana en uygun etkinlikleri gösterebilmemiz için birkaç soru soracağız.',
            style: theme.textTheme.bodyLarge,
            textAlign: TextAlign.center,
          )
          .animate()
          .fadeIn(delay: 400.ms, duration: 500.ms),
        ],
      ),
    );
  }

  Widget _buildAgePage(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Kaç yaşındasın?',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          )
          .animate()
          .fadeIn(duration: 500.ms),
          
          const SizedBox(height: 8),
          
          Text(
            'Yaş bilgisi etkinlik eşleştirmeleri için kullanılır',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.textTheme.bodySmall?.color,
            ),
          ),
          
          const SizedBox(height: 40),

          // Age selector
          Center(
            child: Column(
              children: [
                Text(
                  '$_age',
                  style: theme.textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    foreground: Paint()
                      ..shader = AppColors.primaryGradient.createShader(
                        const Rect.fromLTWH(0, 0, 100, 60),
                      ),
                  ),
                ),
                const SizedBox(height: 20),
                Slider(
                  value: _age.toDouble(),
                  min: 16,
                  max: 70,
                  divisions: 54,
                  activeColor: AppColors.primary,
                  onChanged: (value) => setState(() => _age = value.round()),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          // Gender selection
          Text(
            'Cinsiyet',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 16),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: Gender.values.map((gender) {
              final isSelected = _gender == gender;
              return GestureDetector(
                onTap: () => setState(() => _gender = gender),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: isSelected ? AppColors.primaryGradient : null,
                    color: isSelected ? null : theme.cardColor,
                    borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                    border: Border.all(
                      color: isSelected ? Colors.transparent : Colors.grey.shade300,
                    ),
                  ),
                  child: Text(
                    gender.displayName,
                    style: TextStyle(
                      color: isSelected ? Colors.white : theme.textTheme.bodyMedium?.color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationPage(ThemeData theme) {
    final districts = TurkishCities.getDistricts(_selectedCity);
    
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nerede yaşıyorsun?',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          )
          .animate()
          .fadeIn(duration: 500.ms),
          
          const SizedBox(height: 8),
          
          Text(
            'Yakınındaki etkinlikleri gösterebilmemiz için konumun gerekli',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.textTheme.bodySmall?.color,
            ),
          ),
          
          const SizedBox(height: 40),

          // City dropdown
          DropdownButtonFormField<String>(
            value: _selectedCity,
            decoration: const InputDecoration(
              labelText: 'İl',
              prefixIcon: Icon(Icons.location_city_rounded),
            ),
            items: TurkishCities.cities.map((city) {
              return DropdownMenuItem(value: city, child: Text(city));
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _selectedCity = value;
                  _selectedDistrict = '';
                });
              }
            },
          ),

          const SizedBox(height: AppTheme.spacingMedium),

          // District dropdown
          DropdownButtonFormField<String>(
            value: _selectedDistrict.isEmpty ? null : _selectedDistrict,
            decoration: const InputDecoration(
              labelText: 'İlçe',
              prefixIcon: Icon(Icons.location_on_rounded),
            ),
            items: districts.map((district) {
              return DropdownMenuItem(value: district, child: Text(district));
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => _selectedDistrict = value);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildInterestsPage(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'İlgi alanların neler?',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          )
          .animate()
          .fadeIn(duration: 500.ms),
          
          const SizedBox(height: 8),
          
          Text(
            'En az 3 tane seç',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.textTheme.bodySmall?.color,
            ),
          ),
          
          const SizedBox(height: 24),

          Expanded(
            child: SingleChildScrollView(
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: Interests.sports.map((interest) {
                  final isSelected = _selectedInterests.contains(interest);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _selectedInterests.remove(interest);
                        } else {
                          _selectedInterests.add(interest);
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        gradient: isSelected ? AppColors.primaryGradient : null,
                        color: isSelected ? null : theme.cardColor,
                        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
                        border: Border.all(
                          color: isSelected ? Colors.transparent : Colors.grey.shade300,
                        ),
                        boxShadow: isSelected ? [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ] : null,
                      ),
                      child: Text(
                        interest,
                        style: TextStyle(
                          color: isSelected ? Colors.white : theme.textTheme.bodyMedium?.color,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Selected count
          Container(
            padding: const EdgeInsets.all(AppTheme.spacingMedium),
            decoration: BoxDecoration(
              color: _selectedInterests.length >= 3 
                ? AppColors.success.withOpacity(0.1)
                : AppColors.warning.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
            ),
            child: Row(
              children: [
                Icon(
                  _selectedInterests.length >= 3 
                    ? Icons.check_circle_rounded
                    : Icons.info_outline_rounded,
                  color: _selectedInterests.length >= 3 
                    ? AppColors.success
                    : AppColors.warning,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  '${_selectedInterests.length} ilgi alanı seçildi',
                  style: TextStyle(
                    color: _selectedInterests.length >= 3 
                      ? AppColors.success
                      : AppColors.warning,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
