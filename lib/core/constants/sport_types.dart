import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Spor türleri enum
enum SportType {
  football('Futbol', Icons.sports_soccer, AppColors.football),
  basketball('Basketbol', Icons.sports_basketball, AppColors.basketball),
  volleyball('Voleybol', Icons.sports_volleyball, AppColors.volleyball),
  tennis('Tenis', Icons.sports_tennis, AppColors.tennis),
  swimming('Yüzme', Icons.pool, AppColors.swimming),
  running('Koşu', Icons.directions_run, AppColors.running),
  cycling('Bisiklet', Icons.directions_bike, Color(0xFF14B8A6)),
  hiking('Yürüyüş', Icons.hiking, Color(0xFF84CC16)),
  fitness('Fitness', Icons.fitness_center, Color(0xFFF43F5E)),
  yoga('Yoga', Icons.self_improvement, Color(0xFFD946EF)),
  tableTennis('Masa Tenisi', Icons.sports_tennis, Color(0xFF0EA5E9)),
  badminton('Badminton', Icons.sports_tennis, Color(0xFFFB923C)),
  other('Diğer', Icons.sports, Color(0xFF6B7280));

  final String displayName;
  final IconData icon;
  final Color color;

  const SportType(this.displayName, this.icon, this.color);
}

/// Etkinlik seviyeleri
enum EventLevel {
  beginner('Başlangıç', 'Yeni başlayanlar için uygun'),
  intermediate('Orta', 'Biraz deneyim gerektirir'),
  advanced('İleri', 'Deneyimli oyuncular için');

  final String displayName;
  final String description;

  const EventLevel(this.displayName, this.description);
}

/// Etkinlik durumu
enum EventStatus {
  active('Aktif'),
  cancelled('İptal Edildi'),
  completed('Tamamlandı'),
  full('Kontenjan Dolu');

  final String displayName;

  const EventStatus(this.displayName);
}

/// Katılım durumu
enum ParticipationStatus {
  pending('Beklemede'),
  approved('Onaylandı'),
  rejected('Reddedildi'),
  left('Ayrıldı');

  final String displayName;

  const ParticipationStatus(this.displayName);
}

/// Cinsiyet
enum Gender {
  male('Erkek'),
  female('Kadın'),
  other('Belirtmek İstemiyorum');

  final String displayName;

  const Gender(this.displayName);
}

/// Bildirim türleri
enum NotificationType {
  participationRequest('Katılım İsteği'),
  participationApproved('Katılım Onaylandı'),
  participationRejected('Katılım Reddedildi'),
  eventReminder('Etkinlik Hatırlatma'),
  eventCancelled('Etkinlik İptal'),
  eventUpdated('Etkinlik Güncellendi'),
  newMessage('Yeni Mesaj'),
  rating('Değerlendirme');

  final String displayName;

  const NotificationType(this.displayName);
}

/// Rapor nedenleri
enum ReportReason {
  spam('Spam'),
  harassment('Taciz'),
  inappropriate('Uygunsuz İçerik'),
  fakeProfile('Sahte Profil'),
  noShow('Etkinliğe Gelmedi'),
  other('Diğer');

  final String displayName;

  const ReportReason(this.displayName);
}

/// Türkiye illeri
class TurkishCities {
  static const List<String> cities = [
    'Adana', 'Adıyaman', 'Afyonkarahisar', 'Ağrı', 'Aksaray', 'Amasya', 'Ankara',
    'Antalya', 'Ardahan', 'Artvin', 'Aydın', 'Balıkesir', 'Bartın', 'Batman',
    'Bayburt', 'Bilecik', 'Bingöl', 'Bitlis', 'Bolu', 'Burdur', 'Bursa',
    'Çanakkale', 'Çankırı', 'Çorum', 'Denizli', 'Diyarbakır', 'Düzce', 'Edirne',
    'Elazığ', 'Erzincan', 'Erzurum', 'Eskişehir', 'Gaziantep', 'Giresun',
    'Gümüşhane', 'Hakkari', 'Hatay', 'Iğdır', 'Isparta', 'İstanbul', 'İzmir',
    'Kahramanmaraş', 'Karabük', 'Karaman', 'Kars', 'Kastamonu', 'Kayseri',
    'Kırıkkale', 'Kırklareli', 'Kırşehir', 'Kilis', 'Kocaeli', 'Konya', 'Kütahya',
    'Malatya', 'Manisa', 'Mardin', 'Mersin', 'Muğla', 'Muş', 'Nevşehir', 'Niğde',
    'Ordu', 'Osmaniye', 'Rize', 'Sakarya', 'Samsun', 'Siirt', 'Sinop', 'Sivas',
    'Şanlıurfa', 'Şırnak', 'Tekirdağ', 'Tokat', 'Trabzon', 'Tunceli', 'Uşak',
    'Van', 'Yalova', 'Yozgat', 'Zonguldak',
  ];
  
  // İstanbul ilçeleri (örnek)
  static const Map<String, List<String>> districts = {
    'İstanbul': [
      'Adalar', 'Arnavutköy', 'Ataşehir', 'Avcılar', 'Bağcılar', 'Bahçelievler',
      'Bakırköy', 'Başakşehir', 'Bayrampaşa', 'Beşiktaş', 'Beykoz', 'Beylikdüzü',
      'Beyoğlu', 'Büyükçekmece', 'Çatalca', 'Çekmeköy', 'Esenler', 'Esenyurt',
      'Eyüpsultan', 'Fatih', 'Gaziosmanpaşa', 'Güngören', 'Kadıköy', 'Kağıthane',
      'Kartal', 'Küçükçekmece', 'Maltepe', 'Pendik', 'Sancaktepe', 'Sarıyer',
      'Silivri', 'Sultanbeyli', 'Sultangazi', 'Şile', 'Şişli', 'Tuzla',
      'Ümraniye', 'Üsküdar', 'Zeytinburnu',
    ],
    'Ankara': [
      'Akyurt', 'Altındağ', 'Ayaş', 'Balâ', 'Beypazarı', 'Çamlıdere', 'Çankaya',
      'Çubuk', 'Elmadağ', 'Etimesgut', 'Evren', 'Gölbaşı', 'Güdül', 'Haymana',
      'Kahramankazan', 'Kalecik', 'Keçiören', 'Kızılcahamam', 'Mamak', 'Nallıhan',
      'Polatlı', 'Pursaklar', 'Sincan', 'Şereflikoçhisar', 'Yenimahalle',
    ],
    'İzmir': [
      'Aliağa', 'Balçova', 'Bayındır', 'Bayraklı', 'Bergama', 'Beydağ', 'Bornova',
      'Buca', 'Çeşme', 'Çiğli', 'Dikili', 'Foça', 'Gaziemir', 'Güzelbahçe',
      'Karabağlar', 'Karaburun', 'Karşıyaka', 'Kemalpaşa', 'Kınık', 'Kiraz',
      'Konak', 'Menderes', 'Menemen', 'Narlıdere', 'Ödemiş', 'Seferihisar',
      'Selçuk', 'Tire', 'Torbalı', 'Urla',
    ],
  };
  
  static List<String> getDistricts(String city) {
    return districts[city] ?? ['Merkez'];
  }
}

/// İlgi alanları / Hobiler
class Interests {
  static const List<String> sports = [
    'Futbol', 'Basketbol', 'Voleybol', 'Tenis', 'Yüzme', 'Koşu', 'Bisiklet',
    'Yürüyüş', 'Fitness', 'Yoga', 'Masa Tenisi', 'Badminton', 'Hentbol',
    'Amerikan Futbolu', 'Beyzbol', 'Golf', 'Boks', 'Kickboks', 'Jimnastik',
    'Dans', 'Kayak', 'Snowboard', 'Sörf', 'Tırmanış', 'Okçuluk',
  ];
}
