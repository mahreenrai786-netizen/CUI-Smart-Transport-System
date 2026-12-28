import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';
import 'dart:math' as math;

// 8 --------------------------------------------------------------- Scan QR
class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});
  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl =
      AnimationController(vsync: this, duration: const Duration(seconds: 2))
        ..repeat(reverse: true);
  bool _flash = false;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _board() =>
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const TripScreen()));

  void _manual() {
    final c = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: C.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Enter bus code', style: ts(16, w: FontWeight.w700)),
        content: AppField(hint: 'e.g. BUS-07', icon: Icons.directions_bus_outlined, controller: c),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: ts(13, color: C.sub))),
          TextButton(
              onPressed: () {
                Navigator.pop(context);
                _board();
              },
              child: Text('Confirm', style: ts(13, w: FontWeight.w700, color: C.link))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF050B1F), Color(0xFF0A2457)]),
        ),
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: Row(children: [
                SquareBtn(Icons.arrow_back_rounded,
                    glass: true, onTap: () => Navigator.of(context).maybePop()),
                Expanded(
                    child: Center(
                        child: Text('Scan to board',
                            style: ts(16, w: FontWeight.w700, color: Colors.white)))),
                SquareBtn(_flash ? Icons.flash_on_rounded : Icons.flash_off_rounded,
                    glass: true, onTap: () => setState(() => _flash = !_flash)),
              ]),
            ),
            const SizedBox(height: 26),
            Text('Point your camera at the QR code',
                style: ts(13, color: const Color(0xFFBBD0F5))),
            const SizedBox(height: 4),
            Text('You will find it near the bus door',
                style: ts(11, color: const Color(0xFF8FA6D1))),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: _board,
              child: SizedBox(
                width: 250,
                height: 250,
                child: Stack(children: [
                  Positioned.fill(
                      child: Padding(
                          padding: const EdgeInsets.all(26),
                          child: CustomPaint(painter: _QrPainter()))),
                  Positioned.fill(child: CustomPaint(painter: _BracketPainter())),
                  AnimatedBuilder(
                    animation: _ctrl,
                    builder: (_, __) => Positioned(
                      left: 14,
                      right: 14,
                      top: 14 + _ctrl.value * 220,
                      child: Container(
                        height: 2.5,
                        decoration: BoxDecoration(
                          color: const Color(0xFF4D9BFF),
                          boxShadow: [
                            BoxShadow(
                                color: const Color(0xFF4D9BFF).withOpacity(.8),
                                blurRadius: 12,
                                spreadRadius: 1)
                          ],
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
            ),
            const SizedBox(height: 8),
            Text('Demo: tap the QR frame to simulate a scan',
                style: ts(10, color: const Color(0xFF6F86B3))),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: C.green.withOpacity(.16),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: C.green.withOpacity(.5)),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(
                    width: 7,
                    height: 7,
                    decoration:
                        const BoxDecoration(color: Color(0xFF4ADE80), shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Text('GPS active · Near Main Gate',
                    style: ts(11, color: const Color(0xFF86EFAC))),
              ]),
            ),
            const Spacer(),
            Container(
              margin: const EdgeInsets.all(14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(22)),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Row(children: [
                  const IconTile(Icons.help_outline_rounded, size: 40),
                  const SizedBox(width: 12),
                  Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text("Can't scan the code?",
                        style: ts(13.5, w: FontWeight.w700, color: C.navy)),
                    Text('Enter the bus code printed near the door',
                        style: ts(10.5, color: const Color(0xFF6B7A99))),
                  ])),
                ]),
                const SizedBox(height: 12),
                OutlineBtn('Enter bus code manually', onTap: _manual, color: C.primary),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _QrPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const n = 21;
    final cell = size.width / n;
    final p = Paint()..color = const Color(0xFFA9C7FF);
    final rnd = math.Random(7);
    bool inFinder(int x, int y) =>
        (x < 7 && y < 7) || (x >= n - 7 && y < 7) || (x < 7 && y >= n - 7);
    for (int y = 0; y < n; y++) {
      for (int x = 0; x < n; x++) {
        if (!inFinder(x, y) && rnd.nextDouble() > .52) {
          canvas.drawRRect(
              RRect.fromRectAndRadius(
                  Rect.fromLTWH(x * cell + 1, y * cell + 1, cell - 2, cell - 2),
                  const Radius.circular(2)),
              p);
        }
      }
    }
    void finder(double ox, double oy) {
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(ox, oy, cell * 7, cell * 7), const Radius.circular(8)),
          p);
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(ox + cell, oy + cell, cell * 5, cell * 5),
              const Radius.circular(5)),
          Paint()..color = const Color(0xFF0A2457));
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(ox + cell * 2, oy + cell * 2, cell * 3, cell * 3),
              const Radius.circular(4)),
          p);
    }

    finder(0, 0);
    finder((n - 7) * cell, 0);
    finder(0, (n - 7) * cell);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _BracketPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    const l = 36.0;
    final w = s.width, h = s.height;
    canvas.drawPath(Path()..moveTo(0, l)..lineTo(0, 0)..lineTo(l, 0), p);
    canvas.drawPath(Path()..moveTo(w - l, 0)..lineTo(w, 0)..lineTo(w, l), p);
    canvas.drawPath(Path()..moveTo(0, h - l)..lineTo(0, h)..lineTo(l, h), p);
    canvas.drawPath(Path()..moveTo(w - l, h)..lineTo(w, h)..lineTo(w, h - l), p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
