import 'package:flutter/material.dart';
import '../models/summit_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.store,
    required this.onGoTab,
    required this.onShowMessage,
  });

  final SummitStore store;
  final void Function(String tab, {String? presetRole}) onGoTab;
  final ValueChanged<String> onShowMessage;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedDay = 1;
  String _occFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final s = widget.store;
    final doneCount = s.completedModules.length;
    final totalMods = SummitStore.academyModules.length;

    final filteredZones = s.zones.where((z) {
      if (_occFilter == 'all') return true;
      if (_occFilter == 'company') return z.category == 'company' || z.category == 'matchmaking';
      if (_occFilter == 'stage') return z.category == 'stage';
      return z.category == 'community' || z.category == 'innovation' || z.category == 'lounge';
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'KAMPÜS GÜNDEMİ & KURUMLAR',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: BrandColors.tedRed, fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 1),
              ),
            ),
            SizedBox(width: 8),
            Text(
              'ANKARA · TEDÜ',
              style: TextStyle(color: BrandColors.inkMuted, fontSize: 11, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Quick Story/Hub Tiles
        SizedBox(
          height: 82,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _StoryTile(code: 'MP-24', label: 'Fuaye MP', red: true, onTap: () => widget.onGoTab('meetings')),
              _StoryTile(code: 'K-ZON', label: 'Genç Lider', red: true, onTap: () => widget.onGoTab('academy')),
              _StoryTile(code: 'B-01', label: 'ASELSAN', onTap: () => widget.onGoTab('synergy', presetRole: 'company')),
              _StoryTile(code: 'T-04', label: 'ERU×EFS', onTap: () => widget.onGoTab('home')),
              _StoryTile(code: 'T-05', label: '11:00', red: true, onTap: () => widget.onGoTab('home')),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Thematic Day Feature Card
        Container(
          height: 210,
          decoration: BoxDecoration(
            color: BrandColors.navyDeep,
            borderRadius: BorderRadius.circular(3),
            border: const Border(left: BorderSide(color: BrandColors.tedRed, width: 4)),
            image: DecorationImage(
              image: AssetImage(_selectedDay == 1 ? 'assets/wanted-keynote.jpg' : 'assets/wanted-foyer.jpg'),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(BrandColors.navyDeep.withValues(alpha: 0.68), BlendMode.darken),
            ),
          ),
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Container(
                      color: BrandColors.tedRed,
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      child: Text(
                        _selectedDay == 1 ? 'SAHNE & FUAYE' : '1:1 MEETING POINT',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(color: BrandColors.navyDeep, border: Border.all(color: Colors.white24)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [1, 2].map((day) {
                        final active = _selectedDay == day;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedDay = day),
                          child: Container(
                            color: active ? BrandColors.tedRed : Colors.transparent,
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            child: Text(
                              '$day. GÜN',
                              style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _selectedDay == 1
                        ? 'Mavi Zon Fuarı, ERU × EFS Ortak Oturumu & Sahneler'
                        : 'Kırmızı Zon Görüşmeleri + Fuaye Meeting Point',
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800, height: 1.15),
                  ),
                  const SizedBox(height: 6),
                  ElevatedButton(
                    onPressed: () => widget.onGoTab('synergy'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: BrandColors.tedRed,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    ),
                    child: const Text('MEETİNG POINT EŞLEŞMELERİNİ AÇ →', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Asymmetric Red + White + Navy Quick Blocks
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 11,
                child: GestureDetector(
                  onTap: () => widget.onGoTab('synergy'),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: BrandColors.tedRed,
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.bolt, color: Colors.white, size: 24),
                        SizedBox(height: 24),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('MEETING POINT', style: TextStyle(color: Colors.white70, fontSize: 10.5, fontWeight: FontWeight.w800)),
                            Text('5 Dk Bire Bir Görüş', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                            SizedBox(height: 2),
                            Text('Profil incele, Fuaye\'de masa ayır →', style: TextStyle(color: Colors.white70, fontSize: 11)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 9,
                child: Column(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => widget.onGoTab('pass'),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: BrandColors.white,
                            border: Border.all(color: BrandColors.lineLight),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('YAKA KARTI', style: TextStyle(color: BrandColors.teduNavy, fontSize: 10.5, fontWeight: FontWeight.w800)),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Dijital QR Kartım', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                                  Text('Zon erişimi ve QR geçişi', style: TextStyle(color: BrandColors.inkMuted, fontSize: 11)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => widget.onGoTab('meetings'),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: BrandColors.navyDeep,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Flexible(
                                    child: Text('FUAYE MP', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Color(0xFFFF7B79), fontSize: 10, fontWeight: FontWeight.w800)),
                                  ),
                                  const SizedBox(width: 4),
                                  Container(
                                    color: BrandColors.tedRed,
                                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                    child: Text('${s.pendingIncomingCount}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800)),
                                  ),
                                ],
                              ),
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('3D Fuaye Planı', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800)),
                                  Text('MP-01..24 masaları', style: TextStyle(color: Color(0xFFB8C6E4), fontSize: 11)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Young Leaders Red Zone Screening Banner
        Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: BrandColors.navyDeep,
            border: const Border(left: BorderSide(color: BrandColors.tedRed, width: 4)),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text('GENÇ LİDERLER · KIRMIZI ZON ÖN ELEME', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Color(0xFFFF8A88), fontSize: 10.5, fontWeight: FontWeight.w800)),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    color: s.isRedZoneCertified ? BrandColors.tedRed : BrandColors.teduNavy,
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    child: Text(s.isRedZoneCertified ? 'KIRMIZI ZON ONAYLI' : 'MAVİ ZON', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              const Text('Eğitimleri Tamamla, Kırmızı Zon Sertifikanı Al', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(
                s.isRedZoneCertified
                    ? 'Sertifikanız (${s.certificateId}) onaylandı. Kırmızı Zon fuayesi erişime açık.'
                    : 'Mavi Zon herkese açık; Kırmızı Zon kurumsal görüşmeleri için 4 eğitim ve yetkinlik beyanı gerekir ($doneCount/$totalMods).',
                style: const TextStyle(color: Color(0xFFCBD6EE), fontSize: 11.5),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      value: s.isRedZoneCertified ? 1 : doneCount / totalMods,
                      backgroundColor: Colors.white12,
                      color: BrandColors.tedRed,
                      minHeight: 5,
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => widget.onGoTab('academy'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: BrandColors.tedRed,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                    ),
                    child: const Text('EĞİTİM & SERTİFİKA →', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Live Zone Occupancies
        const Text('ALAN DOLULUKLARI & BÖLGELER', style: TextStyle(color: BrandColors.tedRed, fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 1)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: BrandColors.navyDeep, borderRadius: BorderRadius.circular(3)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('KAMPÜS DOLULUK', style: TextStyle(color: Color(0xFF9FB0D4), fontSize: 10, fontWeight: FontWeight.w700)),
                    Text('%${s.overallOccupancyPct} · ${s.totalInsideZones} Kişi', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: BrandColors.navyDeep,
                  border: const Border(top: BorderSide(color: BrandColors.tedRed, width: 2)),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('FUAYE MEETING POINT', style: TextStyle(color: Color(0xFF9FB0D4), fontSize: 10, fontWeight: FontWeight.w700)),
                    Text('${s.occupiedTablesCount} / 24 Masa', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final f in [
                ['all', 'Tümü (${s.zones.length})'],
                ['company', 'Şirket & MP'],
                ['stage', 'Sahneler'],
                ['social', 'Topluluk'],
              ])
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text(f[1]),
                    selected: _occFilter == f[0],
                    selectedColor: BrandColors.tedRed,
                    backgroundColor: BrandColors.white,
                    labelStyle: TextStyle(color: _occFilter == f[0] ? Colors.white : BrandColors.inkNavy, fontSize: 11, fontWeight: FontWeight.w800),
                    onSelected: (_) => setState(() => _occFilter = f[0]),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        for (final z in filteredZones)
          _ZoneOccCard(
            zone: z,
            occupiedTables: s.occupiedTablesCount,
            onTap: () {
              if (z.id == 'matchmaking') {
                widget.onGoTab('meetings');
              } else {
                _showZoneDetail(context, z);
              }
            },
          ),

        const SizedBox(height: 14),
        const Text('ÖNE ÇIKAN OTURUMLAR (ERU × EFS ORTAK 1 SAAT)', style: TextStyle(color: BrandColors.tedRed, fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 1)),
        const SizedBox(height: 8),

        for (final ses in SummitStore.sessions)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: BrandColors.white,
              border: Border.all(color: BrandColors.lineLight),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${ses.start}–${ses.end} · ${ses.tag}',
                        style: TextStyle(
                          color: ses.id == 'ses-eru-efs' ? BrandColors.tedRed : BrandColors.teduNavy,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(ses.title, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800)),
                      Text(ses.stageLabel, style: const TextStyle(color: BrandColors.inkMuted, fontSize: 11)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    s.toggleSession(ses.id);
                    widget.onShowMessage('Oturum ajanda tercihiniz güncellendi.');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: s.savedSessions.contains(ses.id) ? BrandColors.navyDeep : BrandColors.tedRed,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                  ),
                  child: Text(s.savedSessions.contains(ses.id) ? 'AJANDADA' : '+ EKLE', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800)),
                ),
              ],
            ),
          ),
      ],
    );
  }

  void _showZoneDetail(BuildContext context, CampusZone z) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: BrandColors.white,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${z.code} · ${z.categoryLabel}', style: const TextStyle(color: BrandColors.tedRed, fontSize: 11, fontWeight: FontWeight.w800)),
            Text(z.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
            Text(z.building, style: const TextStyle(color: BrandColors.inkMuted, fontSize: 12)),
            const SizedBox(height: 8),
            Text(z.summary, style: const TextStyle(fontSize: 12.5)),
            const SizedBox(height: 10),
            for (final st in z.stands)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${st.code} · ${st.name}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5)),
                    Text('%${st.pct} (${st.count}/${st.capacity})', style: const TextStyle(color: BrandColors.teduNavy, fontWeight: FontWeight.w800, fontSize: 12)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StoryTile extends StatelessWidget {
  const _StoryTile({required this.code, required this.label, required this.onTap, this.red = false});
  final String code;
  final String label;
  final VoidCallback onTap;
  final bool red;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 84,
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: BrandColors.white,
          border: Border.all(color: BrandColors.lineLight),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(height: 3, color: red ? BrandColors.tedRed : BrandColors.teduNavy),
            Text(code, style: TextStyle(color: red ? BrandColors.tedRed : BrandColors.teduNavy, fontSize: 14.5, fontWeight: FontWeight.w800)),
            Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}

class _ZoneOccCard extends StatelessWidget {
  const _ZoneOccCard({required this.zone, required this.occupiedTables, required this.onTap});
  final CampusZone zone;
  final int occupiedTables;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final pct = zone.id == 'matchmaking' ? ((occupiedTables / 24) * 100).round() : zone.pct;
    final barColor = zone.accessTier == 'red' ? BrandColors.tedRed : (pct < 62 ? BrandColors.emerald : BrandColors.teduNavy);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: BrandColors.white,
          border: Border.all(color: BrandColors.lineLight),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${zone.code} · ${zone.building}', style: TextStyle(color: barColor, fontSize: 10.5, fontWeight: FontWeight.w800)),
                      Text(zone.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
                Container(
                  color: barColor,
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  child: Text('%$pct', style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w800)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            LinearProgressIndicator(value: pct / 100, backgroundColor: const Color(0xFFE4E9F4), color: barColor, minHeight: 5),
            const SizedBox(height: 5),
            Text(
              zone.id == 'matchmaking' ? '$occupiedTables / 24 masa · ${zone.count} kişi' : '${zone.count} / ${zone.capacity} kişi',
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: BrandColors.inkNavy),
            ),
          ],
        ),
      ),
    );
  }
}
