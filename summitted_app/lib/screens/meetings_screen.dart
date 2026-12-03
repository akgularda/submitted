import 'package:flutter/material.dart';
import '../models/summit_data.dart';
import '../widgets/qr_matrix.dart';

class MeetingsScreen extends StatefulWidget {
  const MeetingsScreen({
    super.key,
    required this.store,
    required this.onShowMessage,
  });

  final SummitStore store;
  final ValueChanged<String> onShowMessage;

  @override
  State<MeetingsScreen> createState() => _MeetingsScreenState();
}

class _MeetingsScreenState extends State<MeetingsScreen> {
  String _subtab = 'incoming';

  @override
  Widget build(BuildContext context) {
    final s = widget.store;
    final incoming = s.meetings.where((m) => m.direction == 'incoming').toList();
    final myTables = s.meetings.where((m) => m.direction == 'outgoing' || m.status == 'accepted').toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(
              child: Text('FUAYE · MEETING POINT (3D PLAN)', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: BrandColors.tedRed, fontSize: 11.5, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 8),
            Text('${s.occupiedTablesCount} / 24 DOLU', style: const TextStyle(color: BrandColors.inkMuted, fontSize: 11, fontWeight: FontWeight.w700)),
          ],
        ),
        const SizedBox(height: 8),

        FuayeHallCanvas(
          focusedTable: s.focusedMpTable,
          onSelectTable: (code) {
            setState(() => s.focusedMpTable = code);
            widget.onShowMessage('Fuaye $code masası seçildi.');
          },
        ),
        const SizedBox(height: 12),

        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(color: const Color(0xFFE2E7F3), borderRadius: BorderRadius.circular(3)),
          child: Row(
            children: [
              _SubTabBtn(
                label: 'GELEN İSTEKLER (${s.pendingIncomingCount})',
                active: _subtab == 'incoming',
                onTap: () => setState(() => _subtab = 'incoming'),
              ),
              _SubTabBtn(
                label: 'MASALARIM (${s.acceptedCount})',
                active: _subtab == 'accepted',
                onTap: () => setState(() => _subtab = 'accepted'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),

        if (_subtab == 'incoming')
          for (final m in incoming)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: m.status == 'accepted' ? const Color(0xFFF8FAFF) : BrandColors.white,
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
                            Text(m.peerName, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800)),
                            Text('${m.peerOrg} · ${m.peerTitle}', style: const TextStyle(color: BrandColors.tedRed, fontSize: 11.5, fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        color: const Color(0xFFEEF2F9),
                        child: Text(m.slot, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('"${m.note}"', style: const TextStyle(color: BrandColors.inkMuted, fontSize: 12)),
                  const SizedBox(height: 10),
                  if (m.status == 'pending')
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            final tbl = s.acceptMeeting(m.id);
                            widget.onShowMessage('Onaylandı: Fuaye $tbl masası (${m.slot}) ayrıldı.');
                          },
                          style: ElevatedButton.styleFrom(backgroundColor: BrandColors.tedRed, foregroundColor: Colors.white),
                          child: const Text('KABUL ET & MP ATA', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                        ),
                        OutlinedButton(
                          onPressed: () {
                            final tbl = s.rescheduleMeeting(m.id);
                            widget.onShowMessage('Saat ${m.slot} olarak güncellendi — Masa: $tbl');
                          },
                          child: const Text('+5 DK KAYDIR', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                        ),
                        OutlinedButton(
                          onPressed: () {
                            s.declineMeeting(m.id);
                            widget.onShowMessage('İstek reddedildi.');
                          },
                          child: const Text('REDDET', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                        ),
                      ],
                    )
                  else if (m.status == 'accepted')
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: () => setState(() => s.focusedMpTable = m.tableId ?? 'MP-01'),
                          style: ElevatedButton.styleFrom(backgroundColor: BrandColors.navyDeep, foregroundColor: Colors.white),
                          child: Text('FUAYE · ${m.tableId}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            s.startMeetingTimer(m);
                            widget.onShowMessage('${m.tableId} masasında 05:00 görüşme sayacı başladı.');
                          },
                          style: ElevatedButton.styleFrom(backgroundColor: BrandColors.tedRed, foregroundColor: Colors.white),
                          child: const Text('05:00 BAŞLAT', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                        ),
                      ],
                    )
                  else
                    const Text('REDDEDİLDİ', style: TextStyle(color: BrandColors.inkMuted, fontSize: 11, fontWeight: FontWeight.w800)),
                ],
              ),
            )
        else
          for (final m in myTables)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: m.status == 'accepted' ? const Color(0xFFF8FAFF) : BrandColors.white,
                border: Border.all(color: BrandColors.lineLight),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(m.peerName, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800)),
                          Text('${m.peerOrg} · ${m.peerTitle}', style: const TextStyle(color: BrandColors.teduNavy, fontSize: 11.5, fontWeight: FontWeight.w700)),
                        ],
                      ),
                      Text(m.slot, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (m.status == 'accepted')
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: () => setState(() => s.focusedMpTable = m.tableId ?? 'MP-04'),
                          style: ElevatedButton.styleFrom(backgroundColor: BrandColors.navyDeep, foregroundColor: Colors.white),
                          child: Text('FUAYE · ${m.tableId}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            s.startMeetingTimer(m);
                            widget.onShowMessage('${m.tableId} masasında 05:00 görüşme sayacı başladı.');
                          },
                          style: ElevatedButton.styleFrom(backgroundColor: BrandColors.tedRed, foregroundColor: Colors.white),
                          child: const Text('MASADAYIM · 05:00', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                        ),
                      ],
                    )
                  else
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('KARŞI TARAFIN ONAYI BEKLENİYOR', style: TextStyle(color: BrandColors.tedRed, fontSize: 10.5, fontWeight: FontWeight.w800)),
                        OutlinedButton(
                          onPressed: () {
                            s.cancelOutgoing(m.id);
                            widget.onShowMessage('Gönderilen eşleşme isteği geri çekildi.');
                          },
                          child: const Text('İSTEĞİ GERİ ÇEK', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800)),
                        ),
                      ],
                    ),
                ],
              ),
            ),
      ],
    );
  }
}

class _SubTabBtn extends StatelessWidget {
  const _SubTabBtn({required this.label, required this.active, required this.onTap});
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          alignment: Alignment.center,
          color: active ? BrandColors.navyDeep : Colors.transparent,
          child: Text(label, style: TextStyle(color: active ? Colors.white : BrandColors.inkMuted, fontSize: 11, fontWeight: FontWeight.w800)),
        ),
      ),
    );
  }
}
