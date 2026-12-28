import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _loop =
  AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat();
  late final AnimationController _in =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))
    ..forward();
  Timer? _timer;
  bool _left = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 5), _go);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _loop.dispose();
    _in.dispose();
    super.dispose();
  }

  void _go() {
    if (_left || !mounted) return;
    _left = true;
    Navigator.of(context).pushReplacement(PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (_, __, ___) => const OnboardingScreen(),
      transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
    ));
  }

  Widget _reveal(double a, double b, Widget child) {
    final an = CurvedAnimation(parent: _in, curve: Interval(a, b, curve: Curves.easeOutCubic));
    return FadeTransition(
      opacity: an,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, .5), end: Offset.zero).animate(an),
        child: child,
      ),
    );
  }

  Widget _rings() {
    return AnimatedBuilder(
      animation: _loop,
      builder: (_, __) {
        final t = (_loop.value * 4) % 1; // one pulse every 2 seconds
        return Stack(alignment: Alignment.center, clipBehavior: Clip.none, children: [
          for (int i = 0; i < 3; i++)
            Builder(builder: (_) {
              final p = (t + i / 3) % 1;
              final size = 110 + 190 * p;
              return Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withOpacity((1 - p) * .35), width: 1.6),
                  color: Colors.white.withOpacity((1 - p) * .05),
                ),
              );
            }),
          Transform.translate(
            offset: Offset(0, math.sin(_loop.value * 2 * math.pi * 4) * 5),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: .3, end: 1),
              duration: const Duration(milliseconds: 1300),
              curve: Curves.elasticOut,
              builder: (_, v, child) => Transform.scale(scale: v, child: child),
              child: const AppLogo(size: 100),
            ),
          ),
        ]);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _go,
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF082A80), Color(0xFF1558CC), Color(0xFF3B8BFF)]),
          ),
          child: Stack(fit: StackFit.expand, children: [
            ClipRect(
              child: AnimatedBuilder(
                animation: _loop,
                builder: (_, __) => CustomPaint(painter: _RoutePainter(_loop.value)),
              ),
            ),
            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(flex: 3),
                  SizedBox(width: 300, height: 300, child: _rings()),
                  const SizedBox(height: 4),
                  _reveal(.35, .75,
                      Text('CUI Smart Transport',
                          textAlign: TextAlign.center,
                          style: ts(26, w: FontWeight.w700, color: Colors.white))),
                  const SizedBox(height: 10),
                  _reveal(.5, .85,
                      Text('SAHIWAL CAMPUS',
                          style: ts(11.5, color: Colors.white70, spacing: 4))),
                  const SizedBox(height: 18),
                  _reveal(.6, .95, Container(width: 40, height: 3,
                      decoration: BoxDecoration(
                          color: Colors.white70, borderRadius: BorderRadius.circular(2)))),
                  const SizedBox(height: 18),
                  _reveal(.7, 1,
                      Text('Your Campus Journey, Simplified',
                          textAlign: TextAlign.center,
                          style: ts(14, color: Colors.white.withOpacity(.92)))),
                  const Spacer(flex: 4),
                  AnimatedBuilder(
                    animation: _loop,
                    builder: (_, __) {
                      final o = .55 + .45 * math.sin(_loop.value * 2 * math.pi * 4);
                      return Opacity(
                        opacity: o.clamp(.3, 1.0),
                        child: Column(children: [
                          const Icon(Icons.touch_app_rounded, color: Colors.white70, size: 22),
                          const SizedBox(height: 6),
                          Text('Tap anywhere to continue',
                              style: ts(12, color: Colors.white70)),
                        ]),
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  Text('Same Campus, Same Dreams, Better Transport',
                      style: ts(10, color: Colors.white54)),
                  const SizedBox(height: 18),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  final double t;
  _RoutePainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    canvas.drawCircle(Offset(w * .95, h * .04), w * .42, Paint()..color = Colors.white.withOpacity(.06));
    canvas.drawCircle(Offset(0, h * .66), w * .38, Paint()..color = Colors.white.withOpacity(.05));

    final path = Path()
      ..moveTo(-20, h * .82)
      ..cubicTo(w * .25, h * .62, w * .45, h * .97, w * .65, h * .74)
      ..cubicTo(w * .85, h * .52, w * .90, h * .30, w + 20, h * .22);

    final dash = Paint()
      ..color = Colors.white.withOpacity(.28)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    for (final m in path.computeMetrics()) {
      double d = 0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, math.min(d + 9, m.length)), dash);
        d += 18;
      }
      for (final f in const [.2, .42, .66, .88]) {
        final p = m.getTangentForOffset(m.length * f)!.position;
        canvas.drawCircle(p, 7, Paint()..color = Colors.white.withOpacity(.22));
        canvas.drawCircle(p, 3.2, Paint()..color = Colors.white.withOpacity(.8));
      }
      final tg = m.getTangentForOffset(m.length * t)!;
      canvas.drawCircle(tg.position + const Offset(0, 4), 18, Paint()..color = Colors.black.withOpacity(.18));
      canvas.drawCircle(tg.position, 17, Paint()..color = Colors.white);
      final ic = Icons.directions_bus_rounded;
      final tp = TextPainter(
        text: TextSpan(
          text: String.fromCharCode(ic.codePoint),
          style: TextStyle(
              fontSize: 20,
              fontFamily: ic.fontFamily,
              package: ic.fontPackage,
              color: C.primary),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, tg.position - Offset(tp.width / 2, tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(covariant _RoutePainter old) => old.t != t;
}