import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 15 --------------------------------------------------------- Stop details
class StopDetailsScreen extends StatelessWidget {
  final BusStop stop;
  const StopDetailsScreen({super.key, required this.stop});

  Widget _stat(String v, String l) => Expanded(
        child: Box(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(children: [
            Text(v, style: ts(16, w: FontWeight.w700, color: C.link)),
            Text(l, style: ts(10.5, color: C.sub)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    const times = ['08:30 AM', '08:45 AM', '09:00 AM'];
    const away = ['in 12 min', 'in 27 min', 'in 42 min'];
    return ValueListenableBuilder<Set<String>>(
      valueListenable: Store.savedStops,
      builder: (_, saved, __) {
        final fav = saved.contains(stop.name);
        return AppPage(
          title: 'Stop Details',
          trailing: SquareBtn(fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              iconColor: fav ? C.red : null, onTap: () => Store.toggleStop(stop.name)),
          bottom: PrimaryButton(fav ? 'Saved' : 'Save this stop',
              icon: fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              onTap: () => Store.toggleStop(stop.name)),
          body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const MapView(
                height: 150, radius: 20, markers: [Mk(.45, .60, 'pin')]),
            const SizedBox(height: 14),
            Text(stop.name, style: ts(18, w: FontWeight.w700)),
            const SizedBox(height: 4),
            Row(children: [
              Icon(Icons.location_on_outlined, size: 14, color: C.sub),
              const SizedBox(width: 4),
              Text(stop.sub, style: ts(11.5, color: C.sub)),
            ]),
            const SizedBox(height: 14),
            Row(children: [
              _stat('${stop.routeCodes.length}', 'Routes'),
              const SizedBox(width: 10),
              _stat(stop.walk.split(' walk').first.replaceAll(' min', ' min'), 'Walk'),
              const SizedBox(width: 10),
              _stat('24', 'Daily buses'),
            ]),
            SectionTitle('Upcoming buses', action: 'Refresh', onAction: () => snack(context, 'Updated just now')),
            for (int i = 0; i < 3; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Box(
                  padding: const EdgeInsets.all(12),
                  child: Row(children: [
                    RouteBadge(routes[i].code, routes[i].color, size: 38),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(routes[i].title, style: ts(12.5, w: FontWeight.w700)),
                      Text(times[i], style: ts(10.5, color: C.sub)),
                    ])),
                    Pill(away[i], C.green),
                  ]),
                ),
              ),
          ]),
        );
      },
    );
  }
}
