import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/sport_types.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../data/models/event.dart';
import '../../providers/auth_provider.dart';
import '../../providers/events_provider.dart';

class CreateEventPage extends StatefulWidget {
  const CreateEventPage({super.key});

  @override
  State<CreateEventPage> createState() => _CreateEventPageState();
}

class _CreateEventPageState extends State<CreateEventPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _equipmentController = TextEditingController();
  final _rulesController = TextEditingController();

  SportType _selectedSportType = SportType.football;
  EventLevel _selectedLevel = EventLevel.intermediate;
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _selectedTime = const TimeOfDay(hour: 10, minute: 0);
  int _maxParticipants = 10;
  String _selectedCity = 'İstanbul';
  String _selectedDistrict = 'Kadıköy';

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _equipmentController.dispose();
    _rulesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  Future<void> _createEvent() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    final eventsProvider = context.read<EventsProvider>();
    final currentUser = authProvider.currentUser;

    if (currentUser == null) return;

    final dateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    final event = await eventsProvider.createEvent(
      name: _nameController.text.trim(),
      sportType: _selectedSportType,
      description: _descriptionController.text.trim(),
      dateTime: dateTime,
      location: _locationController.text.trim(),
      city: _selectedCity,
      district: _selectedDistrict,
      maxParticipants: _maxParticipants,
      organizerId: currentUser.id,
      level: _selectedLevel,
      equipment: _equipmentController.text.isNotEmpty 
        ? _equipmentController.text.trim() 
        : null,
      rules: _rulesController.text.isNotEmpty 
        ? _rulesController.text.trim() 
        : null,
    );

    if (event != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Etkinlik başarıyla oluşturuldu!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Etkinlik Oluştur'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTheme.spacingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sport type selection
              Text(
                'Spor Türü',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppTheme.spacingSmall),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: SportType.values.map((type) {
                    final isSelected = _selectedSportType == type;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedSportType = type),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected 
                              ? type.color.withOpacity(0.15) 
                              : theme.cardColor,
                            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                            border: Border.all(
                              color: isSelected ? type.color : Colors.grey.shade300,
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(type.icon, size: 20, color: type.color),
                              const SizedBox(width: 8),
                              Text(
                                type.displayName,
                                style: TextStyle(
                                  color: isSelected ? type.color : null,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              )
              .animate()
              .fadeIn(duration: 500.ms),

              const SizedBox(height: AppTheme.spacingLarge),

              // Event name
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Etkinlik Adı',
                  prefixIcon: Icon(Icons.event_rounded),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Etkinlik adı gerekli';
                  }
                  return null;
                },
              ),

              const SizedBox(height: AppTheme.spacingMedium),

              // Description
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Açıklama',
                  prefixIcon: Icon(Icons.description_rounded),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Açıklama gerekli';
                  }
                  return null;
                },
              ),

              const SizedBox(height: AppTheme.spacingMedium),

              // Date and Time
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: _selectDate,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_today_rounded, color: AppColors.primary),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Tarih', style: theme.textTheme.labelSmall),
                                Text(
                                  '${_selectedDate.day}.${_selectedDate.month}.${_selectedDate.year}',
                                  style: theme.textTheme.titleSmall,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: _selectTime,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.access_time_rounded, color: AppColors.secondary),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Saat', style: theme.textTheme.labelSmall),
                                Text(
                                  '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
                                  style: theme.textTheme.titleSmall,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppTheme.spacingMedium),

              // Location
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Konum Adresi',
                  prefixIcon: Icon(Icons.location_on_rounded),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Konum gerekli';
                  }
                  return null;
                },
              ),

              const SizedBox(height: AppTheme.spacingMedium),

              // City and District
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedCity,
                      decoration: const InputDecoration(
                        labelText: 'İl',
                      ),
                      items: TurkishCities.cities.map((city) {
                        return DropdownMenuItem(value: city, child: Text(city));
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _selectedCity = value;
                            _selectedDistrict = TurkishCities.getDistricts(value).first;
                          });
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedDistrict,
                      decoration: const InputDecoration(
                        labelText: 'İlçe',
                      ),
                      items: TurkishCities.getDistricts(_selectedCity).map((district) {
                        return DropdownMenuItem(value: district, child: Text(district));
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedDistrict = value);
                        }
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppTheme.spacingMedium),

              // Max participants
              Text(
                'Maksimum Katılımcı: $_maxParticipants',
                style: theme.textTheme.titleSmall,
              ),
              Slider(
                value: _maxParticipants.toDouble(),
                min: 2,
                max: 50,
                divisions: 48,
                activeColor: AppColors.primary,
                onChanged: (value) => setState(() => _maxParticipants = value.round()),
              ),

              const SizedBox(height: AppTheme.spacingMedium),

              // Level
              Text(
                'Seviye',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppTheme.spacingSmall),
              Wrap(
                spacing: 8,
                children: EventLevel.values.map((level) {
                  final isSelected = _selectedLevel == level;
                  return ChoiceChip(
                    label: Text(level.displayName),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedLevel = level),
                    selectedColor: AppColors.primary.withOpacity(0.2),
                  );
                }).toList(),
              ),

              const SizedBox(height: AppTheme.spacingMedium),

              // Optional fields
              TextFormField(
                controller: _equipmentController,
                decoration: const InputDecoration(
                  labelText: 'Gerekli Ekipman (opsiyonel)',
                  prefixIcon: Icon(Icons.sports_rounded),
                ),
              ),

              const SizedBox(height: AppTheme.spacingMedium),

              TextFormField(
                controller: _rulesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Kurallar (opsiyonel)',
                  prefixIcon: Icon(Icons.rule_rounded),
                  alignLabelWithHint: true,
                ),
              ),

              const SizedBox(height: AppTheme.spacingXLarge),

              // Create button
              Consumer<EventsProvider>(
                builder: (context, eventsProvider, _) {
                  return GradientButton(
                    text: 'Etkinlik Oluştur',
                    icon: Icons.add_rounded,
                    isLoading: eventsProvider.isLoading,
                    onPressed: _createEvent,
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
