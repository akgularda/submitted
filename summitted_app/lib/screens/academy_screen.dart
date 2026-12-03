import 'package:flutter/material.dart';
import '../models/summit_data.dart';
import '../widgets/qr_matrix.dart';

class AcademyScreen extends StatefulWidget {
  const AcademyScreen({
    super.key,
    required this.store,
    required this.onGoPass,
    required this.onBackHome,
    required this.onShowMessage,
  });

  final SummitStore store;
  final VoidCallback onGoPass;
  final VoidCallback onBackHome;
  final ValueChanged<String> onShowMessage;

  @override
  State<AcademyScreen> createState() => _AcademyScreenState();
}

class _AcademyScreenState extends State<AcademyScreen> {
  String? _openQuizId;
  late final TextEditingController _projectCtrl;
  late final TextEditingController _roleCtrl;
  String _careerStatus = 'active_internship';

  @override
  void initState() {
    super.initState();
    _projectCtrl = TextEditingController(text: widget.store.portfolioProject);
    _roleCtrl = TextEditingController(text: widget.store.portfolioRole);
    _careerStatus = widget.store.careerStatus;
  }

  @override
  void dispose() {
    _projectCtrl.dispose();
    _roleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.store;
    const mods = SummitStore.academyModules;
    final doneCount = s.completedModules.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(
              child: Text('GENÇ LİDERLER AKADEMİSİ', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: BrandColors.tedRed, fontSize: 11.5, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: widget.onBackHome,
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), minimumSize: Size.zero),
              child: const Text('← AKIŞA DÖN', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800)),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Dual-Zone Header
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: BrandColors.navyDeep,
            border: const Border(top: BorderSide(color: BrandColors.tedRed, width: 3)),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text('İKİ BÖLGELİ ERİŞİM SİSTEMİ', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Color(0xFFFF8A88), fontSize: 11, fontWeight: FontWeight.w800)),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    color: s.isRedZoneCertified ? BrandColors.tedRed : BrandColors.teduNavy,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    child: Text(s.isRedZoneCertified ? 'KIRMIZI ZON ONAYLI' : 'MAVİ ZON', style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text('Kırmızı Zon Akreditasyon & Ön Eleme Programı', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              const Text(
                'Mavi Zon tüm katılımcılara açıktır. Kırmızı Zon’daki kurumsal görüşmelere katılmak için 4 hazırlık modülünü ve somut birikim beyanını tamamlayın.',
                style: TextStyle(color: Color(0xFFCBD6EE), fontSize: 12, height: 1.4),
              ),
              const SizedBox(height: 8),
              Text('$doneCount / ${mods.length} Modül Tamamlandı', style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w800)),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // 4 Video-Ready Modules
        for (final m in mods) ...[
          Builder(
            builder: (_) {
              final done = s.completedModules.contains(m.id);
              final isOpen = _openQuizId == m.id;
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(13),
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
                          child: Text(
                            '${m.code} · ${m.duration}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: done ? BrandColors.emerald : BrandColors.teduNavy, fontSize: 10.5, fontWeight: FontWeight.w800),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          color: done ? BrandColors.emerald : BrandColors.teduNavy,
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                          child: Text(done ? 'TAMAMLANDI' : 'BEKLİYOR', style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(m.title, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(m.summary, style: const TextStyle(color: BrandColors.inkMuted, fontSize: 12)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(10),
                      color: BrandColors.navyDeep,
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Video Dersi Alanı (Yakında)', style: TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700)),
                                Text(m.videoNote, style: const TextStyle(color: Color(0xFF9FB0D4), fontSize: 10.5)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: () => setState(() => _openQuizId = isOpen ? null : m.id),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: BrandColors.tedRed,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                            ),
                            child: Text(done ? 'TEKRARLA' : 'SINAVI AÇ', style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800)),
                          ),
                        ],
                      ),
                    ),
                    if (isOpen) ...[
                      const SizedBox(height: 8),
                      Text(m.question, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                      for (int i = 0; i < m.options.length; i++)
                        GestureDetector(
                          onTap: () {
                            if (i == m.correctIndex) {
                              setState(() => _openQuizId = null);
                              s.completeModule(m.id);
                              widget.onShowMessage('${m.code} başarıyla tamamlandı!');
                            } else {
                              widget.onShowMessage('Doğru yaklaşım değil; modül özetini inceleyin.');
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(top: 6),
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: BrandColors.paper,
                              border: Border.all(color: BrandColors.lineLight),
                            ),
                            child: Text(m.options[i], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600)),
                          ),
                        ),
                    ],
                  ],
                ),
              );
            },
          ),
        ],

        // Step 2: Concrete Competency Portfolio
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: BrandColors.white,
            border: Border.all(color: BrandColors.lineLight),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('2. ADIM · YETKİNLİK & BİRİKİM BEYANI', style: TextStyle(color: BrandColors.tedRed, fontSize: 10.5, fontWeight: FontWeight.w800)),
              const SizedBox(height: 3),
              const Text('Somut Çalışma & Kariyer Odağı', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              TextField(
                controller: _projectCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Tamamlanan Proje, Staj veya Somut Çıktı',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _roleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Topluluk / Vaka Yarışması / Liderlik Rolü',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _careerStatus,
                decoration: const InputDecoration(labelText: 'Kariyer & İş Arama Durumu', border: OutlineInputBorder(), isDense: true),
                items: const [
                  DropdownMenuItem(value: 'active_internship', child: Text('Aktif Staj Arayışı')),
                  DropdownMenuItem(value: 'active_parttime', child: Text('Part-Time / Aday Mühendis')),
                  DropdownMenuItem(value: 'active_fulltime', child: Text('Yeni Mezun / Tam Zamanlı')),
                ],
                onChanged: (v) => setState(() => _careerStatus = v ?? 'active_internship'),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final err = s.issueRedZoneCertificate(
                      project: _projectCtrl.text,
                      role: _roleCtrl.text,
                      career: _careerStatus,
                    );
                    widget.onShowMessage(err ?? 'Tebrikler! ${s.certificateId} numaralı Kırmızı Zon sertifikanız tanımlandı.');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: BrandColors.tedRed,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                  ),
                  child: const Text('ÖN ELEMEYİ TAMAMLA & SERTİFİKA OLUŞTUR →', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ),

        if (s.isRedZoneCertified && s.certificateId != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: BrandColors.navyDeep,
              border: Border.all(color: BrandColors.tedRed, width: 2),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Column(
              children: [
                const Text('ONAYLI DİJİTAL SERTİFİKA', style: TextStyle(color: Color(0xFFFF8A88), fontSize: 11, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                const Text('Genç Liderler · Kırmızı Zon Akreditasyonu', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text(s.participantName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                NativeQrBox(seedText: '${s.certificateId}|${s.participantEmail}', size: 112),
                const SizedBox(height: 10),
                Container(
                  color: BrandColors.tedRed,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Text(s.certificateId!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 1)),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: widget.onGoPass,
                    style: ElevatedButton.styleFrom(backgroundColor: BrandColors.teduNavy, foregroundColor: Colors.white),
                    child: const Text('KIRMIZI ZON YAKA KARTIMA GİT →', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
