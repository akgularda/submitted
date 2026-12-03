import 'dart:math';
import 'package:flutter/material.dart';
import '../models/summit_data.dart';
import '../widgets/qr_matrix.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key, required this.store, required this.onShowMessage});

  final SummitStore store;
  final ValueChanged<String> onShowMessage;

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  final _codeCtrl = TextEditingController();

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  void _runCode(String raw) {
    final msg = widget.store.processQr(raw);
    widget.onShowMessage(msg);
    _codeCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    final presets = [
      ['GATE-1', 'İncesu Ana Giriş'],
      ['GATE-2', 'Yeni Kısım Metro'],
      ['B-01', 'ASELSAN · Mavi Zon'],
      ['R-02', 'DenizBank · Kırmızı Zon'],
      ['Z-COMM', 'Çim Amfi Topluluk'],
      ['MP-04', 'Fuaye MP-04 · 05:00'],
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
      children: [
        const Text('KAPI, STANT & MASA DOĞRULAMA', style: TextStyle(color: BrandColors.tedRed, fontSize: 11.5, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),

        // Angular QR Scanner HUD
        AspectRatio(
          aspectRatio: 4 / 3,
          child: Container(
            decoration: BoxDecoration(
              color: BrandColors.navyDeep,
              border: Border.all(color: BrandColors.inkNavy, width: 2),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                FractionallySizedBox(
                  widthFactor: 0.62,
                  heightFactor: 0.62,
                  child: Container(
                    decoration: BoxDecoration(border: Border.all(color: Colors.white38, width: 2)),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.qr_code_scanner, color: BrandColors.tedRed, size: 36),
                      SizedBox(height: 8),
                      Text('QR Kodu Okutun veya Nokta Seçin', style: TextStyle(color: Colors.white, fontSize: 13.5, fontWeight: FontWeight.w800)),
                      SizedBox(height: 4),
                      Text('Kapı, stant ve Fuaye Meeting Point girişleri anlık işlenir.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFFB4C2DF), fontSize: 11.5)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),

        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _codeCtrl,
                decoration: const InputDecoration(hintText: 'Kod girin: GATE-1, B-01, MP-04...', filled: true, fillColor: Colors.white, border: OutlineInputBorder(), isDense: true),
              ),
            ),
            const SizedBox(width: 6),
            SizedBox(
              height: 42,
              child: ElevatedButton(
                onPressed: () => _runCode(_codeCtrl.text),
                style: ElevatedButton.styleFrom(backgroundColor: BrandColors.tedRed, foregroundColor: Colors.white),
                child: const Text('OKUT', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 7,
          crossAxisSpacing: 7,
          childAspectRatio: 2.7,
          children: [
            for (final p in presets)
              GestureDetector(
                onTap: () => _runCode(p[0]),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: BrandColors.white,
                    border: Border.all(color: BrandColors.lineLight),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(p[0], style: const TextStyle(color: BrandColors.tedRed, fontSize: 12, fontWeight: FontWeight.w800)),
                      Text(p[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),

        const Text('SON HAREKETLERİM', style: TextStyle(color: BrandColors.teduNavy, fontSize: 11.5, fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        for (final item in widget.store.scanHistory.take(6))
          Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(color: BrandColors.white, border: Border.all(color: BrandColors.lineLight)),
            child: Row(
              children: [
                Container(
                  color: BrandColors.navyDeep,
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  child: Text(item.code, style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800)),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(item.label, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600))),
                Text(item.time, style: const TextStyle(color: BrandColors.inkMuted, fontSize: 11, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
      ],
    );
  }
}

class PassScreen extends StatefulWidget {
  const PassScreen({
    super.key,
    required this.store,
    required this.onGoAcademy,
    required this.onShowMessage,
  });

  final SummitStore store;
  final VoidCallback onGoAcademy;
  final ValueChanged<String> onShowMessage;

  @override
  State<PassScreen> createState() => _PassScreenState();
}

class _PassScreenState extends State<PassScreen> {
  bool _flipped = false;
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _orgCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.store.participantName == 'Zirve Katılımcısı' ? '' : widget.store.participantName);
    _emailCtrl = TextEditingController(text: widget.store.participantEmail);
    _orgCtrl = TextEditingController(text: widget.store.participantOrg);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _orgCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.store;
    final isRed = s.isRedZoneCertified;

    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: _flipped ? pi : 0),
          duration: const Duration(milliseconds: 500),
          builder: (_, angle, __) {
            final showBack = angle > pi / 2;
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(angle),
              child: showBack
                  ? Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(pi),
                      child: _buildBack(s),
                    )
                  : _buildFront(s, isRed),
            );
          },
        ),
      ],
    );
  }

  Widget _buildFront(SummitStore s, bool isRed) {
    return Container(
      decoration: BoxDecoration(
        color: BrandColors.navyDeep,
        border: Border.all(color: const Color(0xFF1E2F66)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        children: [
          Container(height: 5, color: BrandColors.tedRed),
          const SizedBox(height: 12),
          Container(width: 54, height: 7, color: const Color(0xFF030612)),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: Text('SummitTED 2026', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800))),
                SizedBox(width: 8),
                Text('TEDÜ ANKARA', style: TextStyle(color: Color(0xFF9FB0D4), fontSize: 11, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            color: isRed ? BrandColors.tedRed : BrandColors.teduNavy,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Flexible(child: Text('ÖĞRENCİ / YETENEK', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w800))),
                const SizedBox(width: 6),
                Flexible(child: Text(isRed ? 'KIRMIZI ZON · GENÇ LİDER' : 'MAVİ ZON ERİŞİMİ', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w800))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(s.participantName, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                Text(s.participantOrg, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFFB6C4E2), fontSize: 12)),
                const SizedBox(height: 14),
                NativeQrBox(seedText: '${s.participantEmail}|${s.zoneTier}|${s.certificateId ?? ""}', size: 168),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: s.tags
                      .map((t) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(color: Colors.white10, border: Border.all(color: Colors.white24)),
                            child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w700)),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: widget.onGoAcademy,
                  style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.white24), foregroundColor: Colors.white),
                  child: Text(
                    isRed ? 'Kırmızı Zon Sertifikası: ${s.certificateId} →' : 'Kırmızı Zon Ön Eleme & Sertifika Al →',
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            color: const Color(0xFF050A1B),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text('AKREDİTE: ${s.checkedInGate}', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF9FB0D4), fontSize: 11.5, fontWeight: FontWeight.w700))),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => setState(() => _flipped = true),
                  style: ElevatedButton.styleFrom(backgroundColor: BrandColors.tedRed, foregroundColor: Colors.white),
                  child: const Text('PROFİLİ DÜZENLE ↻', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBack(SummitStore s) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: BrandColors.white,
        border: Border.all(color: const Color(0xFF1E2F66)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Yaka Kartı Bilgileri', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              ElevatedButton(
                onPressed: () => setState(() => _flipped = false),
                style: ElevatedButton.styleFrom(backgroundColor: BrandColors.navyDeep, foregroundColor: Colors.white),
                child: const Text('← ÖN YÜZ', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Ad Soyad', border: OutlineInputBorder(), isDense: true)),
          const SizedBox(height: 9),
          TextField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'E-Posta', border: OutlineInputBorder(), isDense: true)),
          const SizedBox(height: 9),
          TextField(controller: _orgCtrl, decoration: const InputDecoration(labelText: 'Kurum / Fakülte & Bölüm', border: OutlineInputBorder(), isDense: true)),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: ElevatedButton(
              onPressed: () {
                s.updateBadge(
                  name: _nameCtrl.text,
                  email: _emailCtrl.text,
                  role: s.roleType,
                  org: _orgCtrl.text,
                  newTags: s.tags,
                );
                setState(() => _flipped = false);
                widget.onShowMessage('Yaka kartınız güncellendi.');
              },
              style: ElevatedButton.styleFrom(backgroundColor: BrandColors.tedRed, foregroundColor: Colors.white),
              child: const Text('KAYDET & KARTA DÖN →', style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
        ],
      ),
    );
  }
}
