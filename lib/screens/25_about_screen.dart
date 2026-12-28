import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 25 -------------------------------------------------------------- About
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Widget _feat(IconData i, Color c, String t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 9),
        child: Row(children: [
          IconTile(i, color: c, size: 34),
          const SizedBox(width: 12),
          Text(t, style: ts(12.5, w: FontWeight.w500)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'About App',
      body: Column(children: [
        const SizedBox(height: 6),
        const AppLogo(size: 80, onDark: false),
        const SizedBox(height: 14),
        Text('CUI Smart Transport', style: ts(18, w: FontWeight.w700)),
        const SizedBox(height: 2),
        Text('SAHIWAL CAMPUS', style: ts(10, color: C.sub, spacing: 2)),
        const SizedBox(height: 10),
        const Pill('Version 1.0.0', C.primary),
        const SizedBox(height: 16),
        Box(
          padding: const EdgeInsets.all(14),
          child: Text(
              'Helps students and staff of the Sahiwal Campus track campus buses, check schedules, find stops and receive important transport updates in one place.',
              style: ts(11.5, color: C.sub, height: 1.6)),
        ),
        const SizedBox(height: 12),
        Box(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Column(children: [
            _feat(Icons.navigation_outlined, C.primary, 'Real-time bus tracking'),
            Divider(height: 1, color: C.border),
            _feat(Icons.calendar_month_rounded, C.teal, 'Accurate schedules'),
            Divider(height: 1, color: C.border),
            _feat(Icons.location_on_outlined, C.orange, 'Easy stop & route access'),
            Divider(height: 1, color: C.border),
            _feat(Icons.notifications_none_rounded, C.purple, 'Instant service alerts'),
          ]),
        ),
        const SizedBox(height: 12),
        Box(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: [C.primaryLight, C.primary])),
              child: Text('MF', style: ts(13, w: FontWeight.w700, color: Colors.white)),
            ),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('DEVELOPED BY', style: ts(9, color: C.sub, spacing: 1)),
              Text('Mehreen Fatima', style: ts(13, w: FontWeight.w700)),
              Text('FA24-BSE-108 · CUI Sahiwal', style: ts(10, color: C.sub)),
            ]),
          ]),
        ),
        const SizedBox(height: 16),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('Privacy Policy', style: ts(11, w: FontWeight.w600, color: C.link)),
          Text('  ·  ', style: ts(11, color: C.sub)),
          Text('Terms of Use', style: ts(11, w: FontWeight.w600, color: C.link)),
        ]),
      ]),
    );
  }
}
