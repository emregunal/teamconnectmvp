import '../../core/constants/sport_types.dart';

/// Gizlilik ayarları
class PrivacySettings {
  final bool showPhotoToParticipantsOnly;
  final bool hideAbout;

  const PrivacySettings({
    this.showPhotoToParticipantsOnly = false,
    this.hideAbout = false,
  });

  PrivacySettings copyWith({
    bool? showPhotoToParticipantsOnly,
    bool? hideAbout,
  }) {
    return PrivacySettings(
      showPhotoToParticipantsOnly: showPhotoToParticipantsOnly ?? this.showPhotoToParticipantsOnly,
      hideAbout: hideAbout ?? this.hideAbout,
    );
  }

  Map<String, dynamic> toJson() => {
    'showPhotoToParticipantsOnly': showPhotoToParticipantsOnly,
    'hideAbout': hideAbout,
  };

  factory PrivacySettings.fromJson(Map<String, dynamic> json) => PrivacySettings(
    showPhotoToParticipantsOnly: json['showPhotoToParticipantsOnly'] ?? false,
    hideAbout: json['hideAbout'] ?? false,
  );
}

/// Kullanıcı modeli
class User {
  final String id;
  final String email;
  final String? phone;
  final String name;
  final int age;
  final Gender gender;
  final String city;
  final String district;
  final List<String> interests;
  final String? profilePhoto;
  final String? about;
  final DateTime joinedAt;
  final double averageRating;
  final int totalRatings;
  final int noShowCount;
  final int attendedEventsCount;
  final PrivacySettings privacy;
  final bool isAdmin;
  final bool hasCompletedOnboarding;

  const User({
    required this.id,
    required this.email,
    this.phone,
    required this.name,
    required this.age,
    required this.gender,
    required this.city,
    required this.district,
    this.interests = const [],
    this.profilePhoto,
    this.about,
    required this.joinedAt,
    this.averageRating = 0.0,
    this.totalRatings = 0,
    this.noShowCount = 0,
    this.attendedEventsCount = 0,
    this.privacy = const PrivacySettings(),
    this.isAdmin = false,
    this.hasCompletedOnboarding = false,
  });

  User copyWith({
    String? id,
    String? email,
    String? phone,
    String? name,
    int? age,
    Gender? gender,
    String? city,
    String? district,
    List<String>? interests,
    String? profilePhoto,
    String? about,
    DateTime? joinedAt,
    double? averageRating,
    int? totalRatings,
    int? noShowCount,
    int? attendedEventsCount,
    PrivacySettings? privacy,
    bool? isAdmin,
    bool? hasCompletedOnboarding,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      city: city ?? this.city,
      district: district ?? this.district,
      interests: interests ?? this.interests,
      profilePhoto: profilePhoto ?? this.profilePhoto,
      about: about ?? this.about,
      joinedAt: joinedAt ?? this.joinedAt,
      averageRating: averageRating ?? this.averageRating,
      totalRatings: totalRatings ?? this.totalRatings,
      noShowCount: noShowCount ?? this.noShowCount,
      attendedEventsCount: attendedEventsCount ?? this.attendedEventsCount,
      privacy: privacy ?? this.privacy,
      isAdmin: isAdmin ?? this.isAdmin,
      hasCompletedOnboarding: hasCompletedOnboarding ?? this.hasCompletedOnboarding,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'phone': phone,
    'name': name,
    'age': age,
    'gender': gender.name,
    'city': city,
    'district': district,
    'interests': interests,
    'profilePhoto': profilePhoto,
    'about': about,
    'joinedAt': joinedAt.toIso8601String(),
    'averageRating': averageRating,
    'totalRatings': totalRatings,
    'noShowCount': noShowCount,
    'attendedEventsCount': attendedEventsCount,
    'privacy': privacy.toJson(),
    'isAdmin': isAdmin,
    'hasCompletedOnboarding': hasCompletedOnboarding,
  };

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'],
    email: json['email'],
    phone: json['phone'],
    name: json['name'],
    age: json['age'],
    gender: Gender.values.firstWhere((e) => e.name == json['gender']),
    city: json['city'],
    district: json['district'],
    interests: List<String>.from(json['interests'] ?? []),
    profilePhoto: json['profilePhoto'],
    about: json['about'],
    joinedAt: DateTime.parse(json['joinedAt']),
    averageRating: (json['averageRating'] ?? 0).toDouble(),
    totalRatings: json['totalRatings'] ?? 0,
    noShowCount: json['noShowCount'] ?? 0,
    attendedEventsCount: json['attendedEventsCount'] ?? 0,
    privacy: PrivacySettings.fromJson(json['privacy'] ?? {}),
    isAdmin: json['isAdmin'] ?? false,
    hasCompletedOnboarding: json['hasCompletedOnboarding'] ?? false,
  );
}
