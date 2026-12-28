import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 2 --------------------------------------------------------- Onboarding
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pc = PageController();
  int _i = 0;

  void _next() {
    if (_i < 2) {
      _pc.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    } else {
      _skip();
    }
  }

  void _skip() => Navigator.of(context)
      .pushReplacement(MaterialPageRoute(builder: (_) => const LocationAccessScreen()));

  Widget _art(int i) {
    if (i == 0) {
      return Stack(clipBehavior: Clip.none, children: [
        MapView(height: 280, radius: 26, route: const [
          Offset(.28, .22),
          Offset(.45, .35),
          Offset(.55, .55),
          Offset(.78, .66)
        ], markers: const [
          Mk(.28, .22, 'label', label: 'CUI Campus'),
          Mk(.50, .45, 'bus'),
          Mk(.78, .66, 'pin', color: C.teal),
        ]),
        Positioned(
          left: 16,
          right: 16,
          bottom: -26,
          child: Box(
            padding: const EdgeInsets.all(12),
            child: Row(children: [
              const RouteBadge('R-01', C.primary, size: 38),
              const SizedBox(width: 12),
              Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Campus → City', style: ts(13, w: FontWeight.w700)),
                    Text('Next stop · Main Gate', style: ts(11, color: C.sub)),
                  ])),
              const Pill('8 min', C.green),
            ]),
          ),
        ),
      ]);
    }
    if (i == 1) {
      return Container(
        height: 280,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: C.tint, borderRadius: BorderRadius.circular(26)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (final t in const ['07:30 AM', '08:30 AM', '09:30 AM'])
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Box(
                padding: const EdgeInsets.all(12),
                child: Row(children: [
                  const IconTile(Icons.schedule_rounded),
                  const SizedBox(width: 12),
                  Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t, style: ts(13, w: FontWeight.w700)),
                            Text('R-01 · Campus to City', style: ts(11, color: C.sub)),
                          ])),
                  const Pill('On time', C.green),
                ]),
              ),
            ),
        ]),
      );
    }
    return Container(
      height: 280,
      padding: const EdgeInsets.all(16),
      decoration:
      BoxDecoration(color: C.tint, borderRadius: BorderRadius.circular(26)),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Box(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            const IconTile(Icons.warning_amber_rounded, color: C.orange),
            const SizedBox(width: 12),
            Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Bus R-01 delayed by 5 min', style: ts(12.5, w: FontWeight.w700)),
                  Text('Heavy traffic near Main Road.', style: ts(11, color: C.sub)),
                ])),
          ]),
        ),
        const SizedBox(height: 10),
        Box(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            const IconTile(Icons.info_outline_rounded),
            const SizedBox(width: 12),
            Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('R-02 timings updated', style: ts(12.5, w: FontWeight.w700)),
                  Text('New summer schedule is live.', style: ts(11, color: C.sub)),
                ])),
          ]),
        ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    const titles = [
      'Track your bus\nin real time',
      'Check schedules\nanytime',
      'Get instant\nservice alerts'
    ];
    const descs = [
      'See exactly where your campus bus is and when it will reach your stop.',
      'Browse departures by route or time so you never miss your bus.',
      'Stay updated about delays, new stops and announcements from the transport office.'
    ];
    return Scaffold(
      backgroundColor: C.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(children: [
            const SizedBox(height: 10),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('${_i + 1} / 3', style: ts(12, color: C.sub)),
              GestureDetector(
                  onTap: _skip,
                  child: Text('Skip', style: ts(13, w: FontWeight.w600, color: C.link))),
            ]),
            Expanded(
              child: PageView.builder(
                controller: _pc,
                itemCount: 3,
                onPageChanged: (v) => setState(() => _i = v),
                itemBuilder: (_, i) => LayoutBuilder(
                  builder: (context, box) => SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: box.maxHeight),
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            const SizedBox(height: 20),
                            _art(i),
                            const SizedBox(height: 20),
                            Text(titles[i],
                                textAlign: TextAlign.center,
                                style: ts(23, w: FontWeight.w700, height: 1.25)),
                            const SizedBox(height: 12),
                            Text(descs[i],
                                textAlign: TextAlign.center,
                                style: ts(13, color: C.sub, height: 1.5)),
                            const SizedBox(height: 16),
                          ]),
                    ),
                  ),
                ),
              ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              for (int k = 0; k < 3; k++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: k == _i ? 24 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                      color: k == _i ? C.primary : C.border,
                      borderRadius: BorderRadius.circular(4)),
                ),
            ]),
            const SizedBox(height: 22),
            PrimaryButton(_i == 2 ? 'Get started' : 'Next',
                icon: Icons.arrow_forward_rounded, iconAfter: true, onTap: _next),
            const SizedBox(height: 18),
          ]),
        ),
      ),
    );
  }
}