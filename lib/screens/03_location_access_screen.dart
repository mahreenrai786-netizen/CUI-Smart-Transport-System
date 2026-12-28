import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 3 ------------------------------------------------------ Location access
class LocationAccessScreen extends StatelessWidget {
  const LocationAccessScreen({super.key});

  void _go(BuildContext c) => Navigator.of(c)
      .pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));

  @override
  Widget build(BuildContext context) {
    Widget row(IconData i, String t) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(children: [
        IconTile(i, size: 34),
        const SizedBox(width: 12),
        Text(t, style: ts(12.5, w: FontWeight.w500)),
      ]),
    );
    return Scaffold(
      backgroundColor: C.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(children: [
                  const SizedBox(height: 10),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('Step 2 / 3', style: ts(12, color: C.sub)),
                    GestureDetector(
                        onTap: () => _go(context),
                        child: Text('Skip', style: ts(13, w: FontWeight.w600, color: C.link))),
                  ]),
                  const SizedBox(height: 18),
                  const MapView(height: 230, radius: 26, markers: [
                    Mk(.5, .52, 'ring'),
                    Mk(.5, .52, 'user'),
                    Mk(.22, .28, 'pin'),
                    Mk(.78, .30, 'bus'),
                    Mk(.84, .70, 'pin', color: C.teal),
                  ]),
                  const SizedBox(height: 22),
                  Text('Enable your\nlocation (GPS)',
                      textAlign: TextAlign.center,
                      style: ts(23, w: FontWeight.w700, height: 1.25)),
                  const SizedBox(height: 10),
                  Text('Allow location access so the app can work properly on campus.',
                      textAlign: TextAlign.center,
                      style: ts(12.5, color: C.sub, height: 1.5)),
                  const SizedBox(height: 18),
                  Box(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    child: Column(children: [
                      row(Icons.location_on_outlined, 'Find the nearest bus stop'),
                      Divider(height: 1, color: C.border),
                      row(Icons.schedule_rounded, 'Get accurate arrival times'),
                      Divider(height: 1, color: C.border),
                      row(Icons.qr_code_scanner_rounded, 'Verify your trip when you scan'),
                    ]),
                  ),
                  const SizedBox(height: 12),
                ]),
              ),
            ),
            const SizedBox(height: 8),
            PrimaryButton('Allow location access',
                icon: Icons.my_location_rounded, onTap: () => _go(context)),
            const SizedBox(height: 12),
            GestureDetector(
                onTap: () => _go(context),
                child: Text('Not now', style: ts(13, color: C.sub))),
            const SizedBox(height: 18),
          ]),
        ),
      ),
    );
  }
}