import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/sport_types.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../data/models/user.dart';
import '../../providers/auth_provider.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _aboutController;

  late int _age;
  late String _city;
  late String _district;
  late List<String> _interests;
  late bool _showPhotoToParticipantsOnly;
  late bool _hideAbout;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().currentUser!;
    
    _nameController = TextEditingController(text: user.name);
    _phoneController = TextEditingController(text: user.phone ?? '');
    _aboutController = TextEditingController(text: user.about ?? '');
    
    _age = user.age;
    _city = user.city;
    _district = user.district;
    _interests = List.from(user.interests);
    _showPhotoToParticipantsOnly = user.privacy.showPhotoToParticipantsOnly;
    _hideAbout = user.privacy.hideAbout;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    
    final success = await authProvider.updateProfile(
      name: _nameController.text.trim(),
      phone: _phoneController.text.isNotEmpty ? _phoneController.text.trim() : null,
      about: _aboutController.text.isNotEmpty ? _aboutController.text.trim() : null,
      age: _age,
      city: _city,
      district: _district,
      interests: _interests,
      privacy: PrivacySettings(
        showPhotoToParticipantsOnly: _showPhotoToParticipantsOnly,
        hideAbout: _hideAbout,
      ),
    );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil güncellendi!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profili Düzenle'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTheme.spacingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Basic info section
              _SectionTitle(title: 'Temel Bilgiler'),
              const SizedBox(height: AppTheme.spacingMedium),

              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Ad Soyad',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ad soyad gerekli';
                  }
                  return null;
                },
              ),

              const SizedBox(height: AppTheme.spacingMedium),

              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Telefon (opsiyonel)',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
              ),

              const SizedBox(height: AppTheme.spacingMedium),

              // Age
              Row(
                children: [
                  Text('Yaş: $_age', style: theme.textTheme.titleSmall),
                  Expanded(
                    child: Slider(
                      value: _age.toDouble(),
                      min: 16,
                      max: 70,
                      divisions: 54,
                      activeColor: AppColors.primary,
                      onChanged: (value) => setState(() => _age = value.round()),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppTheme.spacingMedium),

              // City and District
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _city,
                      decoration: const InputDecoration(labelText: 'İl'),
                      items: TurkishCities.cities.map((city) {
                        return DropdownMenuItem(value: city, child: Text(city));
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _city = value;
                            _district = TurkishCities.getDistricts(value).first;
                          });
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _district,
                      decoration: const InputDecoration(labelText: 'İlçe'),
                      items: TurkishCities.getDistricts(_city).map((district) {
                        return DropdownMenuItem(value: district, child: Text(district));
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _district = value);
                        }
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppTheme.spacingLarge),

              // About section
              _SectionTitle(title: 'Hakkımda'),
              const SizedBox(height: AppTheme.spacingMedium),

              TextFormField(
                controller: _aboutController,
                maxLines: 4,
                maxLength: 500,
                decoration: const InputDecoration(
                  hintText: 'Kendinizi tanıtın...',
                  alignLabelWithHint: true,
                ),
              ),

              const SizedBox(height: AppTheme.spacingLarge),

              // Interests section
              _SectionTitle(title: 'İlgi Alanları'),
              const SizedBox(height: AppTheme.spacingMedium),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: Interests.sports.map((interest) {
                  final isSelected = _interests.contains(interest);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _interests.remove(interest);
                        } else {
                          _interests.add(interest);
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        gradient: isSelected ? AppColors.primaryGradient : null,
                        color: isSelected ? null : theme.cardColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? Colors.transparent : Colors.grey.shade300,
                        ),
                      ),
                      child: Text(
                        interest,
                        style: TextStyle(
                          color: isSelected ? Colors.white : null,
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: AppTheme.spacingLarge),

              // Privacy section
              _SectionTitle(title: 'Gizlilik'),
              const SizedBox(height: AppTheme.spacingMedium),

              SwitchListTile(
                value: _showPhotoToParticipantsOnly,
                onChanged: (value) => setState(() => _showPhotoToParticipantsOnly = value),
                title: const Text('Fotoğrafı Sadece Katılımcılara Göster'),
                subtitle: const Text('Fotoğrafınız yalnızca birlikte etkinliğe katıldığınız kişilere görünür'),
                activeColor: AppColors.primary,
              ),

              SwitchListTile(
                value: _hideAbout,
                onChanged: (value) => setState(() => _hideAbout = value),
                title: const Text('Hakkımda Alanını Gizle'),
                subtitle: const Text('Hakkımda bilginiz diğer kullanıcılara görünmez'),
                activeColor: AppColors.primary,
              ),

              const SizedBox(height: AppTheme.spacingXLarge),

              // Save button
              Consumer<AuthProvider>(
                builder: (context, authProvider, _) {
                  return GradientButton(
                    text: 'Kaydet',
                    isLoading: authProvider.isLoading,
                    onPressed: _saveProfile,
                  );
                },
              ),

              const SizedBox(height: AppTheme.spacingXLarge),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
