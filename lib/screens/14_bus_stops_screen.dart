import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 14 ----------------------------------------------------------- Bus stops
class BusStopsScreen extends StatefulWidget {
  const BusStopsScreen({super.key});
  @override
  State<BusStopsScreen> createState() => _BusStopsScreenState();
}

class _BusStopsScreenState extends State<BusStopsScreen> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final list = stops
        .where((s) => s.name.toLowerCase().contains(_q.toLowerCase()))
        .toList();
    return AppPage(
      title: 'Bus Stops',
      trailing: SquareBtn(Icons.tune_rounded,
          onTap: () => snack(context, 'Showing stops within 1 km')),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        AppField(
            hint: 'Search bus stop',
            icon: Icons.search_rounded,
            onChanged: (v) => setState(() => _q = v)),
        const SizedBox(height: 14),
        Stack(children: [
          const MapView(height: 190, radius: 20, markers: [
            Mk(.30, .30, 'label', label: 'Main Campus Stop'),
            Mk(.30, .32, 'pin'),
            Mk(.80, .22, 'pin'),
            Mk(.12, .88, 'pin'),
            Mk(.78, .88, 'pin'),
            Mk(.50, .55, 'user'),
          ]),
          Positioned(
            right: 10,
            bottom: 10,
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(color: C.card, shape: BoxShape.circle),
              child: Icon(Icons.navigation_outlined, size: 17, color: C.link),
            ),
          ),
        ]),
        SectionTitle('Nearby stops', action: 'View all', onAction: () => setState(() => _q = '')),
        for (final s in list)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Box(
              padding: const EdgeInsets.all(12),
              onTap: () => push(context, StopDetailsScreen(stop: s)),
              child: Row(children: [
                const IconTile(Icons.location_on_outlined, size: 38),
                const SizedBox(width: 12),
                Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(s.name, style: ts(13, w: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Text(s.walk, style: ts(10.5, color: C.sub)),
                  const SizedBox(height: 6),
                  Wrap(spacing: 5, runSpacing: 4, children: [
                    for (final c in s.routeCodes) Pill(c, routeByCode(c).color),
                  ]),
                ])),
                Icon(Icons.chevron_right_rounded, color: C.sub),
              ]),
            ),
          ),
        if (list.isEmpty)
          Center(child: Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Text('No stops found', style: ts(13, color: C.sub)),
          )),
      ]),
    );
  }
}
