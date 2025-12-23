import React from 'react'

const I18nContext = React.createContext({ lang: 'tr', t: (k) => k, toggle: () => {} })

const translations = {
  tr: {
    'nav.home': 'Ana Sayfa',
    'nav.signIn': 'Giriş Yap',
    'nav.lang': 'TR',

    'hero.badge': 'Takım arkadaşlarınla bağlan',
    'hero.h1.l1': 'Spor Takımında',
    'hero.h1.hl': 'Sohbet Et',
    'hero.h1.l3': 'Organize Ol',
    'hero.p': 'Takım arkadaşlarınla anlık mesajlaş, antrenman planla ve maçları koordine et. Spor hayatını dijitalleştir!',
    'hero.cta.primary': 'Hemen Başla',
    'hero.cta.secondary': 'Demo izle',

    'stats.teams': 'Aktif Takım',
    'stats.athletes': 'Sporcu',
    'stats.sports': 'Spor Dalı',

    's1.title': 'TAKIM İLETİŞİMİ',
    's1.subtitle': 'Modern sohbet özellikleri ile takım arkadaşlarınla her zaman bağlantıda kal',
    's1.instant.title': 'Anlık Mesajlaşma',
    's1.instant.desc': 'Takım arkadaşlarınla gerçek zamanlı sohbet et, planlar yap',
    's1.plan.title': 'Etkinlik Planlama',
    's1.plan.desc': 'Antrenman ve maç tarihlerini kolayca organize et',
    's1.manage.title': 'Takım Yönetimi',
    's1.manage.desc': 'Üye rolleri, davet ve yeni oyuncular ekle',
    's1.loc.title': 'Lokasyon Paylaşımı',
    's1.loc.desc': 'Antrenman yerlerini ve buluşma noktalarını paylaş',
    's1.stats.title': 'İstatistikler',
    's1.stats.desc': 'Takım performansını takip et, gelişimi gözlemle',
    's1.notify.title': 'Bildirimler',
    's1.notify.desc': 'Önemli duyuruları ve etkinlikleri kaçırma',
    's1.cta': 'Hemen Katıl',

    's2.title': 'NASIL ÇALIŞIR?',
    's2.subtitle': '3 basit adımda takım arkadaşlarınla bağlan ve spor hayatını organize et',
    's2.step1.t': 'Hesap Oluştur',
    's2.step1.d': 'Hızlıca kayıt ol ve spor profilini oluştur. Hangi sporları sevdiğini, seviyeni belirt.',
    's2.step2.t': 'Takım Bul',
    's2.step2.d': 'Yakınındaki takımları keşfet veya kendi takımını oluştur. Spor dalına göre filtrele.',
    's2.step3.t': 'Sohbet Et',
    's2.step3.d': 'Takım arkadaşlarınla anlık mesajlaş, antrenman planla ve maçları organize et.',
    's2.card.title': 'Gerçek Zamanlı Takım Sohbeti',
    's2.card.p': 'Takım arkadaşlarınla WhatsApp tarzı modern sohbet deneyimi yaşayın. Antrenman saatlerini koordine edin, maç sonuçlarını paylaşın ve takım ruhunu canlı tutun.',
    's2.card.b1': 'Anlık bildirimler',
    's2.card.b2': 'Fotoğraf ve dosya paylaşımı',
    's2.card.b3': 'Grup yönetimi',

    's4.badge': 'Binlerce sporcu zaten katıldı',
    's4.h1.l1': 'TAKIM ARKADAŞLARINI',
    's4.h1.hl': 'BEKLİYOR',
    's4.p': 'Spor yapmayı seven insanlarla tanış, takım kur ve harika deneyimler yaşa. Hemen başla ve ilk mesajını gönder!',
    's4.cta': 'Ücretsiz Hesap Oluştur',
    's4.sub': 'Kredi kartı gerektirmez • 2 dakikada kurulum',
    's4.stats.msg': 'Mesaj',

    'help.title': 'Yardım & Destek',
    'help.faq': 'Sık Sorulan Sorular',
    'help.faq.d': 'Merak ettiğiniz soruların cevapları',
    'help.guide': 'Nasıl Kullanılır?',
    'help.guide.d': 'Uygulama rehberi ve ipuçları',
    'help.contact': 'İletişim',
    'help.contact.d': 'Destek ekibiyle iletişime geç',
    'help.switch': 'English’e geç',
  },
  en: {
    'nav.home': 'Home',
    'nav.signIn': 'Sign In',
    'nav.lang': 'EN',

    'hero.badge': 'Connect with your teammates',
    'hero.h1.l1': 'In Your Sports Team',
    'hero.h1.hl': 'Chat',
    'hero.h1.l3': 'Get Organized',
    'hero.p': 'Chat in real time with teammates, plan practices and coordinate matches. Digitalize your sports life!',
    'hero.cta.primary': 'Get Started',
    'hero.cta.secondary': 'Watch Demo',

    'stats.teams': 'Active Teams',
    'stats.athletes': 'Athletes',
    'stats.sports': 'Sports',

    's1.title': 'TEAM COMMUNICATION',
    's1.subtitle': 'Stay connected with modern chat features for your team',
    's1.instant.title': 'Instant Messaging',
    's1.instant.desc': 'Talk in real time and plan with your team',
    's1.plan.title': 'Event Planning',
    's1.plan.desc': 'Organize practices and game schedules with ease',
    's1.manage.title': 'Team Management',
    's1.manage.desc': 'Manage roles, invites and add new players',
    's1.loc.title': 'Location Sharing',
    's1.loc.desc': 'Share practice places and meeting points',
    's1.stats.title': 'Analytics',
    's1.stats.desc': 'Track team performance and progress',
    's1.notify.title': 'Notifications',
    's1.notify.desc': 'Never miss important announcements and events',
    's1.cta': 'Join Now',

    's2.title': 'HOW IT WORKS?',
    's2.subtitle': 'Connect with your teammates in 3 simple steps',
    's2.step1.t': 'Create Account',
    's2.step1.d': 'Sign up quickly and create your sports profile. Choose your sports and level.',
    's2.step2.t': 'Find a Team',
    's2.step2.d': 'Discover nearby teams or create your own. Filter by sport.',
    's2.step3.t': 'Start Chatting',
    's2.step3.d': 'Chat instantly, plan practices and organize matches.',
    's2.card.title': 'Real-time Team Chat',
    's2.card.p': 'Enjoy a WhatsApp-like chat experience with your team. Coordinate schedules, share results and keep the spirit alive.',
    's2.card.b1': 'Instant notifications',
    's2.card.b2': 'Photo & file sharing',
    's2.card.b3': 'Group management',

    's4.badge': 'Thousands of athletes already joined',
    's4.h1.l1': 'YOUR TEAMMATES',
    's4.h1.hl': 'ARE WAITING',
    's4.p': 'Meet people who love sports, create teams and have great experiences. Start now and send your first message!',
    's4.cta': 'Create Free Account',
    's4.sub': 'No credit card • Setup in 2 minutes',
    's4.stats.msg': 'Messages',

    'help.title': 'Help & Support',
    'help.faq': 'FAQ',
    'help.faq.d': 'Answers to common questions',
    'help.guide': 'How to Use',
    'help.guide.d': 'Product guide and tips',
    'help.contact': 'Contact',
    'help.contact.d': 'Reach the support team',
    'help.switch': 'Türkçe’ye geç',
  },
}

export function I18nProvider({ children }) {
  const [lang, setLang] = React.useState('tr')
  const toggle = React.useCallback(() => setLang((l) => (l === 'tr' ? 'en' : 'tr')), [])
  const t = React.useCallback((k) => (translations[lang] && translations[lang][k]) || translations.tr[k] || k, [lang])
  const value = React.useMemo(() => ({ lang, toggle, t }), [lang, toggle, t])
  return <I18nContext.Provider value={value}>{children}</I18nContext.Provider>
}

export function useI18n() {
  return React.useContext(I18nContext)
}

