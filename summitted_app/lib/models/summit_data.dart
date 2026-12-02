import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class BrandColors {
  static const tedRed = Color(0xFFE41513);
  static const tedRedDark = Color(0xFFB80E0C);
  static const teduNavy = Color(0xFF292E6F);
  static const navyDeep = Color(0xFF080F26);
  static const navyMid = Color(0xFF0F1A3E);
  static const navyCard = Color(0xFF142250);
  static const paper = Color(0xFFF4F6FA);
  static const white = Color(0xFFFFFFFF);
  static const inkNavy = Color(0xFF0B1330);
  static const inkMuted = Color(0xFF536079);
  static const lineLight = Color(0xFFD7DFEE);
  static const emerald = Color(0xFF0F8A5F);
  static const oak = Color(0xFFC28A56);
}

class StandItem {
  StandItem({
    required this.id,
    required this.code,
    required this.name,
    required this.sector,
    required this.capacity,
    required this.baseCount,
    required this.focus,
  });

  final String id;
  final String code;
  final String name;
  final String sector;
  final int capacity;
  final int baseCount;
  final String focus;
  int delta = 0;

  int get count => min(capacity, max(2, baseCount + delta));
  int get pct => min(100, ((count / capacity) * 100).round());
}

class CampusZone {
  CampusZone({
    required this.id,
    required this.code,
    required this.name,
    required this.shortName,
    required this.building,
    required this.category,
    required this.categoryLabel,
    required this.accessTier,
    required this.capacity,
    required this.baseCount,
    required this.summary,
    this.stands = const [],
  });

  final String id;
  final String code;
  final String name;
  final String shortName;
  final String building;
  final String category; // company | matchmaking | stage | community | innovation | lounge
  final String categoryLabel;
  final String accessTier; // blue | red
  final int capacity;
  final int baseCount;
  final String summary;
  final List<StandItem> stands;
  int delta = 0;

  int get count => min(capacity, max(8, baseCount + delta));
  int get pct => min(100, ((count / capacity) * 100).round());
}

class SummitSession {
  const SummitSession({
    required this.id,
    required this.start,
    required this.end,
    required this.zoneId,
    required this.stageLabel,
    required this.title,
    required this.speaker,
    required this.tag,
  });

  final String id;
  final String start;
  final String end;
  final String zoneId;
  final String stageLabel;
  final String title;
  final String speaker;
  final String tag;
}

class AcademyModule {
  const AcademyModule({
    required this.id,
    required this.code,
    required this.duration,
    required this.title,
    required this.videoNote,
    required this.summary,
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  final String id;
  final String code;
  final String duration;
  final String title;
  final String videoNote;
  final String summary;
  final String question;
  final List<String> options;
  final int correctIndex;
}

class PeerProfile {
  const PeerProfile({
    required this.id,
    required this.name,
    required this.roleType,
    required this.roleBadge,
    required this.title,
    required this.org,
    required this.zoneId,
    required this.tags,
    required this.lookingFor,
    required this.availableSlots,
  });

  final String id;
  final String name;
  final String roleType;
  final String roleBadge;
  final String title;
  final String org;
  final String zoneId;
  final List<String> tags;
  final String lookingFor;
  final List<String> availableSlots;
}

class MeetingRequest {
  MeetingRequest({
    required this.id,
    required this.direction,
    required this.peerId,
    required this.peerName,
    required this.peerOrg,
    required this.peerTitle,
    required this.slot,
    required this.status,
    required this.note,
    this.tableId,
  });

  final String id;
  final String direction; // incoming | outgoing
  final String peerId;
  final String peerName;
  final String peerOrg;
  final String peerTitle;
  String slot;
  String status; // pending | accepted | declined
  String note;
  String? tableId;
}

class ScanEntry {
  const ScanEntry({
    required this.time,
    required this.code,
    required this.label,
  });

  final String time;
  final String code;
  final String label;
}

class SummitStore extends ChangeNotifier {
  SummitStore() {
    _seed();
  }

  String participantName = 'Zirve Katılımcısı';
  String participantEmail = 'katilimci@tedu.edu.tr';
  String roleType = 'student';
  String participantOrg = 'TED Üniversitesi · İİBF / Mühendislik';
  String checkedInGate = 'GATE-1';
  String zoneTier = 'blue'; // blue | red
  List<String> tags = ['Yapay Zeka', 'FinTech', 'Strateji', 'Staj'];

  String? certificateId;
  String portfolioProject = '';
  String portfolioRole = '';
  String careerStatus = 'active_internship';
  final Set<String> completedModules = {};
  final Set<String> savedSessions = {'ses-eru-efs', 'ses-03'};

  String? activeTimerTable;
  String? activeTimerPeer;
  int timerRemainingSec = 0;
  Timer? _countdownTimer;

  String focusedMpTable = 'MP-04';

  late final List<CampusZone> zones;
  late final List<MeetingRequest> meetings;
  final List<ScanEntry> scanHistory = [
    const ScanEntry(time: '13:34', code: 'GATE-1', label: 'Gate 1 · Ziya Gökalp Ana Giriş Akreditasyonu'),
    const ScanEntry(time: '13:41', code: 'Z-BLUE', label: 'Mavi Zon · E Blok Ana Salon Girişi'),
  ];

  static const slots5Min = [
    '13:50–13:55', '13:55–14:00', '14:00–14:05', '14:05–14:10',
    '14:10–14:15', '14:15–14:20', '14:20–14:25', '14:25–14:30',
    '14:30–14:35', '15:00–15:05', '15:15–15:20',
  ];

  static const sessions = <SummitSession>[
    SummitSession(
      id: 'ses-01',
      start: '10:00',
      end: '11:00',
      zoneId: 'plenary',
      stageLabel: 'Ana Sahne · Ahmet Ersan Salonu',
      title: 'SummitTED 2026 Açılış & Liderlik Vizyonu',
      speaker: 'TEDÜ Rektörlüğü & TED Genel Merkezi',
      tag: 'AÇILIŞ',
    ),
    SummitSession(
      id: 'ses-eru-efs',
      start: '11:00',
      end: '12:00',
      zoneId: 'teacher-plus',
      stageLabel: 'A / B Blok Amfi · ERU × EFS Ortak Oturumu',
      title: 'ERU × EFS 1 Saatlik Ortak Oturum: Makroekonomi, Sermaye Piyasaları & FinTech',
      speaker: 'TEDU Economics Research Union (ERU) × Ekonomi ve Finans Topluluğu (EFS)',
      tag: 'ERU × EFS · 1 SAAT',
    ),
    SummitSession(
      id: 'ses-03',
      start: '12:00',
      end: '13:30',
      zoneId: 'tech',
      stageLabel: 'Tech & Innovation · D Blok Amfi',
      title: 'ASELSAN Söyleşisi: Kritik Teknolojiler ve Sistem Mühendisliği',
      speaker: 'ASELSAN Mühendislik ve İK Direktörlüğü',
      tag: 'MAVİ ZON · AR-GE',
    ),
    SummitSession(
      id: 'ses-06',
      start: '14:00',
      end: '15:00',
      zoneId: 'teacher-plus',
      stageLabel: 'Teacher+ · A / B Blok Konferans Salonu',
      title: 'Prof. Dr. Kürşat Çağıltay: Yapay Zeka Çağında Öğrenme',
      speaker: 'Prof. Dr. Kürşat Çağıltay',
      tag: 'TEACHER+',
    ),
  ];

  static const academyModules = <AcademyModule>[
    AcademyModule(
      id: 'mod-01',
      code: 'MODÜL 01',
      duration: '12 Dk · Hazırlık Modülü',
      title: 'Kendini Tanıma, Somut Çıktı ve Yetkinlik Vitrini',
      videoNote: 'Video dersi yakında eklenecektir — Modül özeti ve değerlendirme aktif.',
      summary: 'Kırmızı Zon görüşmelerinde genel ifadeler yerine ölçülebilir proje çıktıları ve staj/topluluk sorumluluklarıyla öne çıkma yöntemi.',
      question: 'Kırmızı Zon kurumsal görüşmelerinde adayı öne çıkaran en güçlü yaklaşım hangisidir?',
      options: [
        'Her pozisyon için aynı genel özeti tekrarlamak',
        'Somut proje/etkinlik çıktılarını net verilerle aktarmak',
        'Yalnızca ders notu ortalamasını paylaşmak',
      ],
      correctIndex: 1,
    ),
    AcademyModule(
      id: 'mod-02',
      code: 'MODÜL 02',
      duration: '10 Dk · Görüşme Pratiği',
      title: '5 Dakikalık Bire Bir Meeting Point Stratejisi',
      videoNote: 'Video dersi yakında eklenecektir — 5 dakikalık görüşme akışı.',
      summary: 'İlk 60 saniyede net kendini tanıtma, takip eden 3 dakikada kurum-rol uyumu kurma ve son dakikada somut adım belirleme.',
      question: '5 dakikalık Meeting Point görüşmesinde ilk 60 saniyenin temel amacı nedir?',
      options: [
        'İlgi alanını, somut birikimini ve hedef rolünü net konumlandırmak',
        'Şirketin tarihçesini anlatmak',
        'Süre bitene kadar soru beklemek',
      ],
      correctIndex: 0,
    ),
    AcademyModule(
      id: 'mod-03',
      code: 'MODÜL 03',
      duration: '15 Dk · Sektör & Analitik',
      title: 'Finans, Teknoloji ve Endüstride Değer Üretimi',
      videoNote: 'Video dersi yakında eklenecektir — ERU & EFS oturumlarıyla uyumlu.',
      summary: 'Kurumların iş modellerini, finansal sürdürülebilirlik dinamiklerini ve veri okuryazarlığının karar süreçlerindeki rolünü okuma.',
      question: 'Aktif iş arama sürecindeki adayın görüşme öncesi en kritik hazırlığı nedir?',
      options: [
        'Şirketin son projelerini ve hedef ekibin ihtiyaçlarını incelemek',
        'Rastgele tüm masalara aynı soruyu sormak',
        'Zirve günü program seçmeden dolaşmak',
      ],
      correctIndex: 0,
    ),
    AcademyModule(
      id: 'mod-04',
      code: 'MODÜL 04',
      duration: '10 Dk · Liderlik & Etik',
      title: 'Genç Liderler Programı & Kırmızı Zon Protokolü',
      videoNote: 'Video dersi yakında eklenecektir — Akreditasyon ve saha kuralları.',
      summary: 'Mavi Zon’dan Kırmızı Zon’a geçiş kuralları, 15 dakikalık ileri seviye mülakat masalarına erişim standartları.',
      question: 'Kırmızı Zon akreditasyonu hangi katılımcılara tanımlanır?',
      options: [
        'Sadece kapıdan giriş yapan tüm ziyaretçilere',
        'Eğitimleri tamamlayıp somut birikim portfolyosunu onaylatan Genç Liderlere',
        'Yalnızca 1. sınıf öğrencilerine',
      ],
      correctIndex: 1,
    ),
  ];

  static const peers = <PeerProfile>[
    PeerProfile(
      id: 'peer-aselsan-01',
      name: 'Dr. Burak Özdemir',
      roleType: 'company',
      roleBadge: 'MAVİ ZON · MÜHENDİSLİK',
      title: 'Aviyonik Sistemler Takım Lideri',
      org: 'ASELSAN',
      zoneId: 'blue',
      tags: ['Gömülü Yazılım', 'Savunma', 'C++', 'Staj'],
      lookingFor: 'Bilgisayar, Elektrik-Elektronik ve Yazılım Mühendisliği 3-4. sınıf öğrencileri',
      availableSlots: ['13:55–14:00', '14:05–14:10', '14:20–14:25'],
    ),
    PeerProfile(
      id: 'peer-denizbank-04',
      name: 'Ece Demirtaş',
      roleType: 'company',
      roleBadge: 'KIRMIZI ZON · FINTECH',
      title: 'Dijital Bankacılık ve Ürün Müdürü',
      org: 'DenizBank',
      zoneId: 'red',
      tags: ['FinTech', 'Ürün Yönetimi', 'Ekonomi', 'MT'],
      lookingFor: 'Somut analitik projeler üretmiş Kırmızı Zon Genç Lider adayları',
      availableSlots: ['13:55–14:00', '14:00–14:05', '14:15–14:20'],
    ),
    PeerProfile(
      id: 'peer-milsoft-03',
      name: 'Kaan Arslan',
      roleType: 'company',
      roleBadge: 'MAVİ ZON · YAPAY ZEKA',
      title: 'Yapay Zeka ve Veri Füzyonu Mimarı',
      org: 'MİLSOFT',
      zoneId: 'tech',
      tags: ['Yapay Zeka', 'Python', 'Veri Bilimi'],
      lookingFor: 'Gerçek zamanlı algoritmalar ve derin öğrenme çalışan yetenekler',
      availableSlots: ['14:15–14:20', '14:20–14:25', '14:30–14:35'],
    ),
    PeerProfile(
      id: 'peer-startup-10',
      name: 'Elif Naz Koç',
      roleType: 'startup',
      roleBadge: 'İSTASYON TEDÜ · STARTUP',
      title: 'Kurucu Ortak (GridPulse Enerji AI)',
      org: 'İstasyon TEDÜ',
      zoneId: 'innovation',
      tags: ['CleanTech', 'Full-Stack', 'Veri'],
      lookingFor: 'İklim teknolojileri ürün ekibine katılacak geliştirici & analistler',
      availableSlots: ['13:50–13:55', '14:05–14:10', '14:20–14:25'],
    ),
    PeerProfile(
      id: 'peer-comm-eru',
      name: 'Eren Kaya',
      roleType: 'community',
      roleBadge: 'TOPLULUK · ERU',
      title: 'Araştırma Masası Koordinatörü',
      org: 'TEDU Economics Research Union (ERU)',
      zoneId: 'communities',
      tags: ['Makroekonomi', 'Ekonomi', 'Politika'],
      lookingFor: '11:00 ERU × EFS ortak oturumu ve vaka araştırma grupları',
      availableSlots: ['13:55–14:00', '14:10–14:15'],
    ),
  ];

  void _seed() {
    zones = [
      CampusZone(
        id: 'matchmaking',
        code: 'Z-MP',
        name: 'Fuaye · Meeting Point (MP-01..24)',
        shortName: 'Fuaye · MP',
        building: 'Ana Giriş Atriyumu & K Blok Fuaye Galerisi',
        category: 'matchmaking',
        categoryLabel: 'Meeting Point (5 Dk)',
        accessTier: 'red',
        capacity: 140,
        baseCount: 92,
        summary: 'MP-01..MP-16 (5 dk hızlı eşleşme) ve MP-17..MP-24 (15 dk Kırmızı Zon 1:1 kurumsal mülakat) masaları.',
      ),
      CampusZone(
        id: 'red',
        code: 'Z-RED',
        name: 'Kırmızı Zon · Genç Liderler & Fuaye',
        shortName: 'Kırmızı Zon',
        building: 'K Blok · Fatma-Semih Akbil Fuaye Alanı',
        category: 'company',
        categoryLabel: 'Kırmızı Zon · Ön Elemeli',
        accessTier: 'red',
        capacity: 240,
        baseCount: 184,
        summary: 'Eğitim ve sertifikasını tamamlayan Genç Liderler ile finans, holding ve denetim devlerinin buluşma alanı.',
        stands: [
          StandItem(id: 'akfen', code: 'R-01', name: 'Akfen Holding', sector: 'Holding & Enerji', capacity: 28, baseCount: 22, focus: 'Yatırım & Altyapı MT'),
          StandItem(id: 'denizbank', code: 'R-02', name: 'DenizBank', sector: 'Bankacılık & FinTech', capacity: 28, baseCount: 24, focus: 'FinTech & Analitik'),
          StandItem(id: 'ey', code: 'R-03', name: 'EY Türkiye', sector: 'Denetim & Strateji', capacity: 26, baseCount: 19, focus: 'Strateji & Kurumsal Finans'),
          StandItem(id: 'kpmg', code: 'R-05', name: 'KPMG Türkiye', sector: 'Danışmanlık & Siber', capacity: 24, baseCount: 17, focus: 'Risk & Veri Analitiği'),
        ],
      ),
      CampusZone(
        id: 'blue',
        code: 'Z-BLUE',
        name: 'Mavi Zon · Savunma & Mühendislik',
        shortName: 'Mavi Zon',
        building: 'E Blok · Spor Merkezi Ana Salon',
        category: 'company',
        categoryLabel: 'Mavi Zon · Genel Erişim',
        accessTier: 'blue',
        capacity: 280,
        baseCount: 226,
        summary: 'Tüm katılımcılara açık savunma sanayii, havacılık, yazılım ve mühendislik stantları.',
        stands: [
          StandItem(id: 'aselsan', code: 'B-01', name: 'ASELSAN', sector: 'Savunma Elektroniği', capacity: 38, baseCount: 34, focus: 'Aviyonik & Gömülü Yazılım'),
          StandItem(id: 'tusas', code: 'B-02', name: 'TUSAŞ', sector: 'Havacılık & Uzay', capacity: 38, baseCount: 32, focus: 'Uçuş Bilimleri & Tasarım'),
          StandItem(id: 'milsoft', code: 'B-03', name: 'MİLSOFT', sector: 'Komuta Kontrol & AI', capacity: 30, baseCount: 25, focus: 'Veri Füzyonu & Yapay Zeka'),
          StandItem(id: 'roketsan', code: 'B-05', name: 'ROKETSAN', sector: 'Güdüm & İtki', capacity: 34, baseCount: 29, focus: 'Sistem Mühendisliği'),
        ],
      ),
      CampusZone(
        id: 'communities',
        code: 'Z-COMM',
        name: 'Topluluklar Köyü · Çim Amfi (Mavi Zon)',
        shortName: 'Topluluklar',
        building: 'Yeni Kısım Kademeli Çim Amfi Terasları',
        category: 'community',
        categoryLabel: 'Topluluk Çadırları',
        accessTier: 'blue',
        capacity: 200,
        baseCount: 148,
        summary: 'ERU, EFS, IEEE, Kariyer Öncüleri, Girişimcilik ve RadioTEDU çadırları.',
        stands: [
          StandItem(id: 'tedu-eru', code: 'T-04', name: 'TEDU ERU', sector: 'Ekonomi & Politika', capacity: 24, baseCount: 19, focus: '11:00–12:00 Ortak Oturum'),
          StandItem(id: 'tedu-efs', code: 'T-05', name: 'TEDÜ EFS', sector: 'Ekonomi ve Finans', capacity: 24, baseCount: 20, focus: '11:00–12:00 Ortak Oturum'),
          StandItem(id: 'radiotedu', code: 'T-02', name: 'RadioTEDU', sector: 'Kampüs Medya', capacity: 22, baseCount: 19, focus: 'Canlı Yayın Stüdyosu'),
        ],
      ),
      CampusZone(
        id: 'tech',
        code: 'Z-TECH',
        name: 'Tech & Innovation · D Blok & Çok Amaçlı',
        shortName: 'D Blok Amfi',
        building: 'D Blok Konferans Amfisi',
        category: 'stage',
        categoryLabel: 'Konferans Sahnesi',
        accessTier: 'blue',
        capacity: 210,
        baseCount: 168,
        summary: 'Savunma ve yapay zeka liderlerinin teknoloji söyleşileri.',
      ),
      CampusZone(
        id: 'teacher-plus',
        code: 'Z-TEACH',
        name: 'Teacher+ & ERU × EFS Forumu',
        shortName: 'A/B Blok Forum',
        building: 'A / B Blok Konferans Salonu',
        category: 'stage',
        categoryLabel: 'Konferans Sahnesi',
        accessTier: 'blue',
        capacity: 180,
        baseCount: 126,
        summary: 'ERU × EFS 11:00–12:00 ortak 1 saatlik oturumu ile Teacher+ konferansları.',
      ),
    ];

    meetings = [
      MeetingRequest(
        id: 'mtg-seed-01',
        direction: 'incoming',
        peerId: 'peer-milsoft-03',
        peerName: 'Kaan Arslan',
        peerOrg: 'MİLSOFT',
        peerTitle: 'Yapay Zeka ve Veri Füzyonu Mimarı',
        slot: '14:20–14:25',
        status: 'pending',
        note: 'Profilinizdeki Yapay Zeka etiketi dikkatimi çekti; Fuaye Meeting Point\'te 5 dk tanışalım mı?',
      ),
      MeetingRequest(
        id: 'mtg-seed-02',
        direction: 'incoming',
        peerId: 'peer-startup-10',
        peerName: 'Elif Naz Koç',
        peerOrg: 'İstasyon TEDÜ',
        peerTitle: 'Kurucu Ortak',
        slot: '14:05–14:10',
        status: 'pending',
        note: 'Enerji ve veri analitiği ürün ekibimizi büyütüyoruz; 5 dk hızlı eşleşme için uygun musunuz?',
      ),
      MeetingRequest(
        id: 'mtg-seed-03',
        direction: 'outgoing',
        peerId: 'peer-denizbank-04',
        peerName: 'Ece Demirtaş',
        peerOrg: 'DenizBank',
        peerTitle: 'Dijital Bankacılık ve Ürün Müdürü',
        slot: '14:00–14:05',
        status: 'accepted',
        tableId: 'MP-04',
        note: 'FinTech MT programı ve ürün yönetimi kariyer yolu hakkında 5 dk görüşmek isterim.',
      ),
    ];
  }

  int get pendingIncomingCount => meetings.where((m) => m.direction == 'incoming' && m.status == 'pending').length;
  int get acceptedCount => meetings.where((m) => m.status == 'accepted').length;
  int get occupiedTablesCount => min(24, 12 + acceptedCount);
  int get totalInsideZones => zones.fold(0, (s, z) => s + z.count);
  int get totalCapacity => zones.fold(0, (s, z) => s + z.capacity);
  int get overallOccupancyPct => ((totalInsideZones / totalCapacity) * 100).round();
  bool get isRedZoneCertified => zoneTier == 'red' || certificateId != null;

  void completeModule(String moduleId) {
    if (!completedModules.contains(moduleId)) {
      completedModules.add(moduleId);
      final mod = academyModules.firstWhere((m) => m.id == moduleId);
      scanHistory.insert(0, ScanEntry(time: _nowHHMM(), code: mod.code, label: '${mod.code} · Eğitim modülü tamamlandı'));
      notifyListeners();
    }
  }

  String? issueRedZoneCertificate({
    required String project,
    required String role,
    required String career,
  }) {
    if (completedModules.length < academyModules.length) {
      return 'Lütfen önce 4 hazırlık modülünü tamamlayın.';
    }
    if (project.trim().length < 6) {
      return 'Lütfen tamamladığınız somut proje veya staj bilgisini yazın.';
    }
    portfolioProject = project.trim();
    portfolioRole = role.trim().isEmpty ? 'Genç Lider Adayı' : role.trim();
    careerStatus = career;
    final codeNum = (participantEmail.hashCode.abs() % 900000) + 100000;
    certificateId = 'SMTED-KZ-$codeNum';
    zoneTier = 'red';
    zones.firstWhere((z) => z.id == 'red').delta += 1;
    scanHistory.insert(0, ScanEntry(time: _nowHHMM(), code: 'KIRMIZI-ZON', label: 'Genç Liderler Sertifikası ($certificateId) Onaylandı'));
    notifyListeners();
    return null;
  }

  void sendMatchRequest(PeerProfile peer, String slot, String note) {
    meetings.insert(
      0,
      MeetingRequest(
        id: 'mtg-${DateTime.now().millisecondsSinceEpoch}',
        direction: 'outgoing',
        peerId: peer.id,
        peerName: peer.name,
        peerOrg: peer.org,
        peerTitle: peer.title,
        slot: slot,
        status: 'pending',
        note: note.trim().isEmpty ? '${peer.org} ekibinizle 5 dk görüşmek istiyorum.' : note.trim(),
      ),
    );
    notifyListeners();
  }

  String acceptMeeting(String meetingId) {
    final m = meetings.firstWhere((x) => x.id == meetingId);
    m.status = 'accepted';
    m.tableId ??= _allocateTable(m.slot);
    focusedMpTable = m.tableId!;
    zones.firstWhere((z) => z.id == 'matchmaking').delta += 2;
    notifyListeners();
    return m.tableId!;
  }

  String rescheduleMeeting(String meetingId) {
    final m = meetings.firstWhere((x) => x.id == meetingId);
    final idx = slots5Min.indexOf(m.slot);
    m.slot = slots5Min[(max(0, idx) + 1) % slots5Min.length];
    m.status = 'accepted';
    m.tableId = _allocateTable(m.slot);
    focusedMpTable = m.tableId!;
    notifyListeners();
    return m.tableId!;
  }

  void declineMeeting(String meetingId) {
    meetings.firstWhere((x) => x.id == meetingId).status = 'declined';
    notifyListeners();
  }

  void cancelOutgoing(String meetingId) {
    meetings.removeWhere((x) => x.id == meetingId);
    notifyListeners();
  }

  String _allocateTable(String slot) {
    final used = meetings.where((m) => m.status == 'accepted' && m.slot == slot && m.tableId != null).map((m) => m.tableId!).toSet();
    for (int i = 1; i <= 16; i++) {
      final id = 'MP-${i.toString().padLeft(2, '0')}';
      if (!used.contains(id)) return id;
    }
    return 'MP-01';
  }

  void startMeetingTimer(MeetingRequest m) {
    final table = m.tableId ?? acceptMeeting(m.id);
    activeTimerTable = table;
    activeTimerPeer = m.peerName;
    timerRemainingSec = 300;
    focusedMpTable = table;
    scanHistory.insert(0, ScanEntry(time: _nowHHMM(), code: table, label: '$table · ${m.peerName} ile 05:00 görüşme başladı'));
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (timerRemainingSec <= 1) {
        stopTimer();
      } else {
        timerRemainingSec -= 1;
        notifyListeners();
      }
    });
    notifyListeners();
  }

  void stopTimer() {
    _countdownTimer?.cancel();
    activeTimerTable = null;
    activeTimerPeer = null;
    timerRemainingSec = 0;
    notifyListeners();
  }

  String processQr(String raw) {
    final code = raw.trim().toUpperCase();
    if (code.isEmpty) return 'Lütfen geçerli bir QR kodu girin.';
    if (code.startsWith('GATE')) {
      checkedInGate = code;
      scanHistory.insert(0, ScanEntry(time: _nowHHMM(), code: code, label: '$code · Giriş Akreditasyonu Onaylandı'));
      notifyListeners();
      return '$code kapı geçişiniz doğrulandı.';
    }
    if (code.startsWith('MP-')) {
      focusedMpTable = code;
      final acc = meetings.where((m) => m.status == 'accepted').toList();
      if (acc.isNotEmpty) {
        acc.first.tableId = code;
        startMeetingTimer(acc.first);
        return '$code doğrulandı — 05:00 görüşme sayacı başlatıldı.';
      }
      scanHistory.insert(0, ScanEntry(time: _nowHHMM(), code: code, label: '$code · Fuaye Meeting Point Check-in'));
      notifyListeners();
      return '$code masasına check-in yapıldı.';
    }
    for (final z in zones) {
      for (final s in z.stands) {
        if (s.code == code || s.id.toUpperCase() == code) {
          s.delta += 1;
          z.delta += 1;
          scanHistory.insert(0, ScanEntry(time: _nowHHMM(), code: s.code, label: '${s.name} Stant Check-in & Yaka Kartı Paylaşıldı'));
          notifyListeners();
          return '${s.name} masasına dijital yaka kartınız iletildi.';
        }
      }
      if (z.code == code) {
        z.delta += 1;
        scanHistory.insert(0, ScanEntry(time: _nowHHMM(), code: z.code, label: '${z.shortName} Bölge Girişi'));
        notifyListeners();
        return '${z.name} girişi kaydedildi.';
      }
    }
    return 'Tanınmayan kod: $code (Örn: GATE-1, B-01, MP-04)';
  }

  void toggleSession(String sesId) {
    if (savedSessions.contains(sesId)) {
      savedSessions.remove(sesId);
    } else {
      savedSessions.add(sesId);
    }
    notifyListeners();
  }

  void updateBadge({required String name, required String email, required String role, required String org, required List<String> newTags}) {
    participantName = name.trim().isEmpty ? 'Zirve Katılımcısı' : name.trim();
    participantEmail = email.trim();
    roleType = role;
    participantOrg = org.trim();
    tags = newTags;
    notifyListeners();
  }

  String _nowHHMM() {
    final now = DateTime.now();
    return '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }
}
