import 'package:flutter/material.dart';
import '../models/summit_data.dart';

class NativeQrBox extends StatelessWidget {
  const NativeQrBox({
    super.key,
    required this.seedText,
    this.size = 148,
  });

  final String seedText;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(8),
      color: BrandColors.white,
      child: CustomPaint(
        painter: _QrPatternPainter(seedText),
      ),
    );
  }
}

class _QrPatternPainter extends CustomPainter {
  _QrPatternPainter(this.seedText);
  final String seedText;

  @override
  void paint(Canvas canvas, Size size) {
    const n = 21;
    final cell = size.width / n;
    final dark = Paint()..color = BrandColors.navyDeep;

    bool inFinder(int r, int c) {
      return (r < 7 && c < 7) || (r < 7 && c >= n - 7) || (r >= n - 7 && c < 7);
    }

    void drawFinder(int r0, int c0) {
      canvas.drawRect(Rect.fromLTWH(c0 * cell, r0 * cell, 7 * cell, 7 * cell), dark);
      canvas.drawRect(Rect.fromLTWH((c0 + 1) * cell, (r0 + 1) * cell, 5 * cell, 5 * cell), Paint()..color = Colors.white);
      canvas.drawRect(Rect.fromLTWH((c0 + 2) * cell, (r0 + 2) * cell, 3 * cell, 3 * cell), dark);
    }

    drawFinder(0, 0);
    drawFinder(0, n - 7);
    drawFinder(n - 7, 0);

    int hash = 2166136261;
    for (final code in seedText.codeUnits) {
      hash ^= code;
      hash = (hash * 16777619) & 0x7fffffff;
    }

    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        if (inFinder(r, c)) continue;
        final v = ((r * 31 + c * 17 + hash) ^ (r * c + 7)) & 7;
        if (v < 4) {
          canvas.drawRect(Rect.fromLTWH(c * cell, r * cell, cell * 0.92, cell * 0.92), dark);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _QrPatternPainter old) => old.seedText != seedText;
}

/// Interactive Native TEDÜ Fuaye · Meeting Point Plan (Zero WebView)
class FuayeHallCanvas extends StatelessWidget {
  const FuayeHallCanvas({
    super.key,
    required this.focusedTable,
    required this.onSelectTable,
  });

  final String focusedTable;
  final ValueChanged<String> onSelectTable;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 205,
      decoration: BoxDecoration(
        color: BrandColors.navyDeep,
        border: Border.all(color: const Color(0xFF1E2F66)),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Column(
        children: [
          Container(
            height: 3,
            color: BrandColors.tedRed,
          ),
          Expanded(
            child: Stack(
              children: [
                CustomPaint(
                  size: Size.infinite,
                  painter: _FuayeHallPainter(focusedTable),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  right: 8,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _HudChip(label: 'FUAYE · $focusedTable'),
                      GestureDetector(
                        onTap: () => onSelectTable('MP-04'),
                        child: const _HudChip(label: 'GENEL AÇI'),
                      ),
                    ],
                  ),
                ),
                // Quick table tap bar across bottom of canvas
                Positioned(
                  bottom: 8,
                  left: 8,
                  right: 8,
                  child: SizedBox(
                    height: 26,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 12,
                      separatorBuilder: (_, __) => const SizedBox(width: 4),
                      itemBuilder: (_, idx) {
                        final code = 'MP-${(idx + 1).toString().padLeft(2, '0')}';
                        final active = code == focusedTable;
                        return GestureDetector(
                          onTap: () => onSelectTable(code),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: active ? BrandColors.tedRed : const Color(0xE6080F26),
                              border: Border.all(color: Colors.white24),
                            ),
                            child: Text(
                              code,
                              style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HudChip extends StatelessWidget {
  const _HudChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: const BoxDecoration(
        color: Color(0xE6080F26),
        border: Border(
          left: BorderSide(color: BrandColors.tedRed, width: 3),
          top: BorderSide(color: Colors.white24),
          right: BorderSide(color: Colors.white24),
          bottom: BorderSide(color: Colors.white24),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.6),
      ),
    );
  }
}

class _FuayeHallPainter extends CustomPainter {
  _FuayeHallPainter(this.focusedTable);
  final String focusedTable;

  @override
  void paint(Canvas canvas, Size size) {
    // Travertine gallery floor + dark veined marble frame + honey-oak center walkway
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), Paint()..color = const Color(0xFF1A223B));
    final gallery = Rect.fromLTWH(16, 36, size.width - 32, size.height - 74);
    canvas.drawRect(gallery, Paint()..color = const Color(0xFFCFC4B2));

    final marbleW = gallery.width * 0.28;
    final marbleRect = Rect.fromCenter(center: gallery.center, width: marbleW, height: gallery.height);
    canvas.drawRect(marbleRect, Paint()..color = const Color(0xFF1E202B));

    final oakRect = Rect.fromCenter(center: gallery.center, width: marbleW * 0.68, height: gallery.height - 6);
    canvas.drawRect(oakRect, Paint()..color = BrandColors.oak);

    // Chrome TEDÜ center ring
    canvas.drawCircle(
      gallery.center,
      11,
      Paint()
        ..color = const Color(0xFFDBE3EE)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );

    // 4 Black pillars with blue LED glow
    final colPaint = Paint()..color = const Color(0xFF0A0E1B);
    final ledPaint = Paint()..color = const Color(0xFF3B82F6);
    for (final dx in [marbleRect.left + 4, marbleRect.right - 12]) {
      for (final dy in [gallery.top + 10, gallery.bottom - 18]) {
        canvas.drawRect(Rect.fromLTWH(dx, dy, 8, 8), colPaint);
        canvas.drawRect(Rect.fromLTWH(dx + 2.5, dy + 2.5, 3, 3), ledPaint);
      }
    }

    // 24 Tables (12 West, 12 East)
    final westRect = Rect.fromLTRB(gallery.left + 6, gallery.top + 6, marbleRect.left - 8, gallery.bottom - 6);
    final eastRect = Rect.fromLTRB(marbleRect.right + 8, gallery.top + 6, gallery.right - 6, gallery.bottom - 6);

    for (int i = 0; i < 24; i++) {
      final isEast = i >= 12;
      final localIdx = i % 12;
      final col = localIdx % 3;
      final row = localIdx ~/ 3;
      final region = isEast ? eastRect : westRect;
      final cw = region.width / 3;
      final rh = region.height / 4;
      final rx = region.left + col * cw + cw * 0.14;
      final ry = region.top + row * rh + rh * 0.14;
      final code = 'MP-${(i + 1).toString().padLeft(2, '0')}';
      final isSel = code == focusedTable;
      final box = Rect.fromLTWH(rx, ry, cw * 0.72, rh * 0.72);
      canvas.drawRect(
        box,
        Paint()..color = isSel ? BrandColors.tedRed : (i >= 16 ? BrandColors.teduNavy : BrandColors.navyDeep),
      );
      if (isSel) {
        canvas.drawRect(
          box,
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.6,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _FuayeHallPainter old) => old.focusedTable != focusedTable;
}
