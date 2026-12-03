import 'package:flutter/material.dart';
import 'models/summit_data.dart';
import 'screens/academy_screen.dart';
import 'screens/home_screen.dart';
import 'screens/meetings_screen.dart';
import 'screens/scan_and_pass.dart';
import 'screens/synergy_screen.dart';

void main() {
  runApp(const SummitTEDApp());
}

class SummitTEDApp extends StatelessWidget {
  const SummitTEDApp({super.key, this.store});

  final SummitStore? store;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SummitTED 2026',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: BrandColors.paper,
        colorScheme: ColorScheme.fromSeed(
          seedColor: BrandColors.teduNavy,
          primary: BrandColors.teduNavy,
          secondary: BrandColors.tedRed,
        ),
      ),
      home: SummitShell(store: store ?? SummitStore()),
    );
  }
}

class SummitShell extends StatefulWidget {
  const SummitShell({super.key, required this.store});
  final SummitStore store;

  @override
  State<SummitShell> createState() => _SummitShellState();
}

class _SummitShellState extends State<SummitShell> {
  String _tab = 'home';
  String _presetRole = 'all';
  String? _toastMsg;

  @override
  void initState() {
    super.initState();
    widget.store.addListener(_refresh);
  }

  @override
  void dispose() {
    widget.store.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  void _goTab(String tab, {String? presetRole}) {
    setState(() {
      if (presetRole != null) _presetRole = presetRole;
      _tab = tab;
    });
  }

  void _showMsg(String msg) {
    setState(() => _toastMsg = msg);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && _toastMsg == msg) setState(() => _toastMsg = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.store;
    final modsDone = s.completedModules.length;
    final modsTotal = SummitStore.academyModules.length;

    return Scaffold(
      backgroundColor: BrandColors.paper,
      body: SafeArea(
        child: Column(
          children: [
            // Executive TEDÜ Navy Header + TED Red top border
            Container(
              decoration: const BoxDecoration(
                color: BrandColors.navyDeep,
                border: Border(top: BorderSide(color: BrandColors.tedRed, width: 3)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Row(
                      children: [
                        Icon(Icons.local_fire_department, color: BrandColors.tedRed, size: 22),
                        SizedBox(width: 6),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('TED ÜNİVERSİTESİ', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Color(0xFF9FB0D4), fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
                              Text('SummitTED 2026', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () => _goTab('academy'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
                          decoration: BoxDecoration(
                            color: s.isRedZoneCertified ? BrandColors.tedRed : BrandColors.navyMid,
                            border: Border.all(color: s.isRedZoneCertified ? const Color(0xFFFF7B79) : Colors.white24),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Text(
                            s.isRedZoneCertified ? 'KIRMIZI ZON' : 'SERTİFİKA $modsDone/$modsTotal',
                            style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      GestureDetector(
                        onTap: () => _goTab('meetings'),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: BrandColors.navyMid,
                            border: Border.all(color: Colors.white24),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const Icon(Icons.notifications_none, color: Colors.white, size: 18),
                              if (s.pendingIncomingCount > 0)
                                Positioned(
                                  top: 3,
                                  right: 4,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                    color: BrandColors.tedRed,
                                    child: Text('${s.pendingIncomingCount}', style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800)),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Static Institutional Status Strip
            Container(
              color: const Color(0xFF0D1738),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(child: Text('TED ÜNİVERSİTESİ · ANKARA', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Color(0xFFC5D2EC), fontSize: 10.5, fontWeight: FontWeight.w700))),
                  SizedBox(width: 8),
                  Flexible(child: Text('FUAYE · MEETING POINT', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800))),
                ],
              ),
            ),

            // Active 05:00 Meeting Countdown Dock
            if (s.activeTimerTable != null)
              Container(
                color: BrandColors.tedRed,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          color: BrandColors.navyDeep,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          child: Text(
                            '${(s.timerRemainingSec ~/ 60).toString().padLeft(2, '0')}:${(s.timerRemainingSec % 60).toString().padLeft(2, '0')}',
                            style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text('${s.activeTimerPeer} · ${s.activeTimerTable}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12)),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {
                        s.stopTimer();
                        _showMsg('Görüşme tamamlandı.');
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: BrandColors.navyDeep, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6)),
                      child: const Text('BİTİR', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800)),
                    ),
                  ],
                ),
              ),

            // Main Body + In-Frame Toast
            Expanded(
              child: Stack(
                children: [
                  _buildActiveBody(),
                  if (_toastMsg != null)
                    Positioned(
                      left: 12,
                      right: 12,
                      bottom: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                        decoration: const BoxDecoration(
                          color: BrandColors.navyDeep,
                          border: Border(left: BorderSide(color: BrandColors.tedRed, width: 4)),
                        ),
                        child: Text(_toastMsg!, style: const TextStyle(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w600)),
                      ),
                    ),
                ],
              ),
            ),

            // Fixed 5-Tab Bottom Navigation Bar
            Container(
              color: BrandColors.navyDeep,
              child: Row(
                children: [
                  _NavTab(icon: Icons.home_outlined, label: 'AKIŞ', active: _tab == 'home' || _tab == 'academy', onTap: () => _goTab('home')),
                  _NavTab(icon: Icons.bolt, label: 'EŞLEŞ', active: _tab == 'synergy', onTap: () => _goTab('synergy')),
                  _NavTab(icon: Icons.qr_code_scanner, label: 'QR OKUT', active: _tab == 'scan', isCenterRed: true, onTap: () => _goTab('scan')),
                  _NavTab(icon: Icons.location_on_outlined, label: s.pendingIncomingCount > 0 ? 'MP (${s.pendingIncomingCount})' : 'MP', active: _tab == 'meetings', onTap: () => _goTab('meetings')),
                  _NavTab(icon: Icons.badge_outlined, label: 'KARTIM', active: _tab == 'pass', onTap: () => _goTab('pass')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveBody() {
    switch (_tab) {
      case 'academy':
        return AcademyScreen(
          store: widget.store,
          onGoPass: () => _goTab('pass'),
          onBackHome: () => _goTab('home'),
          onShowMessage: _showMsg,
        );
      case 'synergy':
        return SynergyScreen(
          store: widget.store,
          initialRoleFilter: _presetRole,
          onRequestSent: () => _goTab('meetings'),
          onShowMessage: _showMsg,
        );
      case 'meetings':
        return MeetingsScreen(store: widget.store, onShowMessage: _showMsg);
      case 'scan':
        return ScanScreen(store: widget.store, onShowMessage: _showMsg);
      case 'pass':
        return PassScreen(store: widget.store, onGoAcademy: () => _goTab('academy'), onShowMessage: _showMsg);
      default:
        return HomeScreen(store: widget.store, onGoTab: _goTab, onShowMessage: _showMsg);
    }
  }
}

class _NavTab extends StatelessWidget {
  const _NavTab({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
    this.isCenterRed = false,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;
  final bool isCenterRed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isCenterRed ? BrandColors.tedRed : (active ? Colors.white10 : Colors.transparent),
            border: Border(top: BorderSide(color: isCenterRed ? const Color(0xFFFF7B79) : (active ? BrandColors.tedRed : Colors.transparent), width: 2)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: (active || isCenterRed) ? Colors.white : const Color(0xFF9AA9CA)),
              const SizedBox(height: 3),
              Text(label, style: TextStyle(color: (active || isCenterRed) ? Colors.white : const Color(0xFF9AA9CA), fontSize: 10, fontWeight: FontWeight.w800)),
            ],
          ),
        ),
      ),
    );
  }
}
