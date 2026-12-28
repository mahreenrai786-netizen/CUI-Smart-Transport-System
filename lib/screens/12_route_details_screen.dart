import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 12 ------------------------------------------------------- Route details
class RouteDetailsScreen extends StatefulWidget {
  final BusRoute route;
  const RouteDetailsScreen({super.key, required this.route});
  @override
  State<RouteDetailsScreen> createState() => _RouteDetailsScreenState();
}

class _RouteDetailsScreenState extends State<RouteDetailsScreen> {
  int _tab = 0;
  static const _names = [
    ['CUI Sahiwal Campus', '07:30'],
    ['Main Gate', '07:36'],
    ['Library Stop', '07:42'],
    ['Model Town', '07:55'],
    ['Sahiwal City', '08:15'],
  ];

  Widget _stat(String v, String l) => Expanded(
        child: Column(children: [
          Text(v, style: ts(14, w: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 2),
          Text(l, style: ts(10, color: Colors.white70)),
        ]),
      );

  Widget _stops() {
    const current = 2;
    return Column(children: [
      for (int i = 0; i < _names.length; i++)
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            SizedBox(
              width: 26,
              child: Column(children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < current ? C.primary : C.bg,
                    border: Border.all(color: C.primary, width: i == current ? 3.5 : 2),
                  ),
                ),
                if (i != _names.length - 1)
                  Expanded(
                      child: Container(
                          width: 2, color: i < current ? C.primary : C.border)),
              ]),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(_names[i][0],
                        style: ts(13, w: i == current ? FontWeight.w700 : FontWeight.w500)),
                    if (i == current)
                      Text('Bus is here now',
                          style: ts(10.5, w: FontWeight.w500, color: C.link)),
                  ]),
                  Text(_names[i][1], style: ts(11.5, color: C.sub)),
                ]),
              ),
            ),
          ]),
        ),
    ]);
  }

  Widget _timings() {
    const times = ['07:30 AM', '08:30 AM', '09:30 AM', '10:30 AM', '11:30 AM', '12:30 PM'];
    return Column(children: [
      for (final t in times)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Box(
            shadow: false,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(children: [
              Icon(Icons.schedule_rounded, size: 18, color: C.link),
              const SizedBox(width: 12),
              Text(t, style: ts(13, w: FontWeight.w600)),
              const Spacer(),
              Text('Every hour', style: ts(10.5, color: C.sub)),
            ]),
          ),
        ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.route;
    return ValueListenableBuilder<Set<String>>(
      valueListenable: Store.savedRoutes,
      builder: (_, saved, __) {
        final fav = saved.contains(r.code);
        return AppPage(
          title: 'Route Details',
          trailing: SquareBtn(fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              iconColor: fav ? C.red : null, onTap: () => Store.toggleRoute(r.code)),
          bottom: PrimaryButton('Track live',
              icon: Icons.navigation_outlined,
              onTap: () => push(context, const LiveTrackingScreen())),
          body: Column(children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1558CC), Color(0xFF0B3FA8)]),
              ),
              child: Column(children: [
                Row(children: [
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.2),
                        borderRadius: BorderRadius.circular(13)),
                    child: Text(r.code,
                        style: ts(12, w: FontWeight.w700, color: Colors.white)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(r.title, style: ts(15, w: FontWeight.w700, color: Colors.white)),
                    Text('Mon – Sat · Every hour',
                        style: ts(10.5, color: Colors.white70)),
                  ])),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                        color: const Color(0xFF22C55E).withOpacity(.25),
                        borderRadius: BorderRadius.circular(20)),
                    child: Text(r.status,
                        style: ts(10, w: FontWeight.w600, color: const Color(0xFF86EFAC))),
                  ),
                ]),
                const SizedBox(height: 14),
                Divider(height: 1, color: Colors.white.withOpacity(.2)),
                const SizedBox(height: 14),
                Row(children: [
                  _stat('${r.stops}', 'Stops'),
                  _stat('${r.mins} min', 'Duration'),
                  _stat('07:30', 'First bus'),
                  _stat('06:00 PM', 'Last bus'),
                ]),
              ]),
            ),
            const SizedBox(height: 16),
            SegTabs(const ['Stops', 'Timings', 'Map'], _tab, (i) => setState(() => _tab = i)),
            const SizedBox(height: 18),
            if (_tab == 0) _stops(),
            if (_tab == 1) _timings(),
            if (_tab == 2)
              const MapView(height: 320, route: livePath, markers: [
                Mk(.36, .10, 'label', label: 'CUI Campus'),
                Mk(.50, .34, 'bus'),
                Mk(.62, .88, 'pin', color: C.teal),
              ]),
          ]),
        );
      },
    );
  }
}
