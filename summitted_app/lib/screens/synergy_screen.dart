import 'package:flutter/material.dart';
import '../models/summit_data.dart';

class SynergyScreen extends StatefulWidget {
  const SynergyScreen({
    super.key,
    required this.store,
    required this.initialRoleFilter,
    required this.onRequestSent,
    required this.onShowMessage,
  });

  final SummitStore store;
  final String initialRoleFilter;
  final VoidCallback onRequestSent;
  final ValueChanged<String> onShowMessage;

  @override
  State<SynergyScreen> createState() => _SynergyScreenState();
}

class _SynergyScreenState extends State<SynergyScreen> {
  String _mode = 'deck';
  late String _roleFilter;
  String _query = '';
  int _deckIndex = 0;
  double _dragDx = 0;

  @override
  void initState() {
    super.initState();
    _roleFilter = widget.initialRoleFilter;
  }

  List<PeerProfile> get _filtered => SummitStore.peers.where((p) {
        if (_roleFilter != 'all' && p.roleType != _roleFilter) return false;
        if (_query.isEmpty) return true;
        return '${p.name} ${p.org} ${p.title} ${p.tags.join(' ')} ${p.lookingFor}'.toLowerCase().contains(_query);
      }).toList();

  @override
  Widget build(BuildContext context) {
    final peers = _filtered;
    final idx = peers.isEmpty ? 0 : (_deckIndex % peers.length);

    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(color: const Color(0xFFE2E7F3), borderRadius: BorderRadius.circular(3)),
          child: Row(
            children: [
              _SegBtn(label: 'EŞLEŞME KARTLARI', active: _mode == 'deck', onTap: () => setState(() => _mode = 'deck')),
              _SegBtn(label: 'TÜM KİŞİLER (${SummitStore.peers.length})', active: _mode == 'list', onTap: () => setState(() => _mode = 'list')),
            ],
          ),
        ),
        const SizedBox(height: 8),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final r in [
                ['all', 'Tümü'],
                ['company', 'Şirket / İK'],
                ['startup', 'Startup / VC'],
                ['community', 'Topluluk'],
              ])
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text(r[1]),
                    selected: _roleFilter == r[0],
                    selectedColor: BrandColors.tedRed,
                    backgroundColor: BrandColors.white,
                    labelStyle: TextStyle(color: _roleFilter == r[0] ? Colors.white : BrandColors.inkNavy, fontSize: 11, fontWeight: FontWeight.w800),
                    onSelected: (_) => setState(() {
                      _roleFilter = r[0];
                      _deckIndex = 0;
                    }),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),

        if (_mode == 'deck') ...[
          if (peers.isEmpty)
            const Padding(padding: EdgeInsets.all(24), child: Center(child: Text('Eşleşen katılımcı bulunamadı.')))
          else ...[
            GestureDetector(
              onHorizontalDragUpdate: (d) => setState(() => _dragDx += d.delta.dx),
              onHorizontalDragEnd: (_) {
                final peer = peers[idx];
                if (_dragDx > 75) {
                  setState(() {
                    _dragDx = 0;
                    _deckIndex++;
                  });
                  _openRequestSheet(context, peer);
                } else if (_dragDx < -75) {
                  setState(() {
                    _dragDx = 0;
                    _deckIndex++;
                  });
                } else {
                  setState(() => _dragDx = 0);
                }
              },
              child: Transform.translate(
                offset: Offset(_dragDx, 0),
                child: Transform.rotate(
                  angle: _dragDx * 0.0012,
                  child: _PeerDeckCard(peer: peers[idx], index: idx, total: peers.length),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 48,
                  height: 44,
                  child: OutlinedButton(
                    onPressed: () => setState(() => _deckIndex = (_deckIndex - 1).abs()),
                    child: const Icon(Icons.undo, size: 18),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 90,
                  height: 44,
                  child: OutlinedButton(
                    onPressed: () => setState(() => _deckIndex++),
                    child: const Text('× GEÇ', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: ElevatedButton(
                      onPressed: () => _openRequestSheet(context, peers[idx]),
                      style: ElevatedButton.styleFrom(backgroundColor: BrandColors.tedRed, foregroundColor: Colors.white),
                      child: const Text('5 DK EŞLEŞ →', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ] else ...[
          TextField(
            decoration: const InputDecoration(
              hintText: 'İsim, kurum (ASELSAN, DenizBank...) ara...',
              fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(),
              isDense: true,
            ),
            onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
          ),
          const SizedBox(height: 10),
          for (final p in peers)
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
                        Text(p.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                        Text(p.org, style: const TextStyle(color: BrandColors.tedRed, fontWeight: FontWeight.w700, fontSize: 11.5)),
                        Text(p.title, style: const TextStyle(color: BrandColors.inkMuted, fontSize: 11.5)),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _openRequestSheet(context, p),
                    style: ElevatedButton.styleFrom(backgroundColor: BrandColors.tedRed, foregroundColor: Colors.white),
                    child: const Text('5 DK İSTEK', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }

  void _openRequestSheet(BuildContext context, PeerProfile peer) {
    String selectedSlot = peer.availableSlots.first;
    final noteCtrl = TextEditingController();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: BrandColors.white,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(ctx).viewInsets.bottom + 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('5 DAKİKALIK HIZLI EŞLEŞME', style: TextStyle(color: BrandColors.tedRed, fontSize: 11, fontWeight: FontWeight.w800)),
              Text('${peer.name} · ${peer.org}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              Text('${peer.title} — Kabul edildiğinde Fuaye Meeting Point masası ayrılır.', style: const TextStyle(color: BrandColors.inkMuted, fontSize: 12)),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: selectedSlot,
                decoration: const InputDecoration(labelText: '5 Dk Saat Dilimi (Fuaye MP)', border: OutlineInputBorder(), isDense: true),
                items: peer.availableSlots.map((s) => DropdownMenuItem(value: s, child: Text('$s (5 Dk · Fuaye)'))).toList(),
                onChanged: (v) => setSheetState(() => selectedSlot = v ?? peer.availableSlots.first),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: noteCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Kısa Tanışma Notu', border: OutlineInputBorder(), isDense: true),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(onPressed: () => Navigator.pop(ctx), child: const Text('VAZGEÇ')),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () {
                        widget.store.sendMatchRequest(peer, selectedSlot, noteCtrl.text);
                        Navigator.pop(ctx);
                        widget.onShowMessage('${peer.name} ($selectedSlot) için eşleşme isteği gönderildi.');
                        widget.onRequestSent();
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: BrandColors.tedRed, foregroundColor: Colors.white),
                      child: const Text('İSTEĞİ GÖNDER →', style: TextStyle(fontWeight: FontWeight.w800)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PeerDeckCard extends StatelessWidget {
  const _PeerDeckCard({required this.peer, required this.index, required this.total});
  final PeerProfile peer;
  final int index;
  final int total;

  @override
  Widget build(BuildContext context) {
    final initials = peer.name.split(' ').where((w) => w.isNotEmpty).take(2).map((w) => w[0]).join().toUpperCase();
    return Container(
      height: 360,
      decoration: BoxDecoration(
        color: BrandColors.white,
        border: Border.all(color: const Color(0xFFBFCBE2)),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: const BoxDecoration(
              color: BrandColors.navyDeep,
              border: Border(top: BorderSide(color: BrandColors.tedRed, width: 4)),
            ),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  color: BrandColors.tedRed,
                  alignment: Alignment.center,
                  child: Text(initials, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(peer.roleBadge, style: const TextStyle(color: Color(0xFFFF8A88), fontSize: 10.5, fontWeight: FontWeight.w800)),
                      Text(peer.name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                      Text('${peer.org} · ${peer.title}', style: const TextStyle(color: Color(0xFFCBD6EE), fontSize: 11.5), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.only(left: 10),
                        decoration: const BoxDecoration(border: Border(left: BorderSide(color: BrandColors.tedRed, width: 3))),
                        child: Text(peer.lookingFor, style: const TextStyle(fontSize: 13, height: 1.4)),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: peer.tags
                            .map((t) => Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(color: const Color(0xFFEEF2F9), border: Border.all(color: BrandColors.lineLight)),
                                  child: Text(t, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'MÜSAİT: ${peer.availableSlots.take(2).join(" / ")}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('${index + 1} / $total', style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegBtn extends StatelessWidget {
  const _SegBtn({required this.label, required this.active, required this.onTap});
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
          decoration: BoxDecoration(
            color: active ? BrandColors.navyDeep : Colors.transparent,
            borderRadius: BorderRadius.circular(2),
          ),
          child: Text(label, style: TextStyle(color: active ? Colors.white : BrandColors.inkMuted, fontSize: 11, fontWeight: FontWeight.w800)),
        ),
      ),
    );
  }
}
