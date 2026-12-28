import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 17 -------------------------------------------------------------- Saved
class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});
  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  int _tab = 0;
  static const _next = {'R-01': '08:30 AM', 'R-02': '08:45 AM', 'R-03': '09:00 AM'};

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Saved',
      trailing: SquareBtn(Icons.add_rounded,
          onTap: () => _tab == 0 ? MainShell.tab.value = 1 : push(context, const BusStopsScreen())),
      body: Column(children: [
        SegTabs(const ['Routes', 'Stops'], _tab, (i) => setState(() => _tab = i)),
        const SizedBox(height: 16),
        if (_tab == 0)
          ValueListenableBuilder<Set<String>>(
            valueListenable: Store.savedRoutes,
            builder: (_, saved, __) {
              final list = routes.where((r) => saved.contains(r.code)).toList();
              return Column(children: [
                for (final r in list)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Box(
                      padding: const EdgeInsets.all(12),
                      onTap: () => push(context, RouteDetailsScreen(route: r)),
                      child: Column(children: [
                        Row(children: [
                          RouteBadge(r.code, r.color, size: 40),
                          const SizedBox(width: 12),
                          Expanded(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                Text(r.title, style: ts(13, w: FontWeight.w700)),
                                Text('Saved route', style: ts(10.5, color: C.sub)),
                              ])),
                          GestureDetector(
                              onTap: () => Store.toggleRoute(r.code),
                              child: const Icon(Icons.favorite_rounded, color: C.red)),
                        ]),
                        const SizedBox(height: 10),
                        Divider(height: 1, color: C.border),
                        const SizedBox(height: 10),
                        Row(children: [
                          Icon(Icons.schedule_rounded, size: 15, color: C.sub),
                          const SizedBox(width: 6),
                          Text('Next ·', style: ts(11, color: C.sub)),
                          const SizedBox(width: 4),
                          Text(_next[r.code] ?? '10:00 AM',
                              style: ts(11.5, w: FontWeight.w700)),
                          const Spacer(),
                          StatusPill(r.status == 'Delayed' ? 'Delayed' : 'On time'),
                        ]),
                      ]),
                    ),
                  ),
                if (list.isEmpty)
                  Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Text('No saved routes yet', style: ts(13, color: C.sub))),
              ]);
            },
          )
        else
          ValueListenableBuilder<Set<String>>(
            valueListenable: Store.savedStops,
            builder: (_, saved, __) {
              final list = stops.where((s) => saved.contains(s.name)).toList();
              return Column(children: [
                for (final s in list)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Box(
                      padding: const EdgeInsets.all(12),
                      onTap: () => push(context, StopDetailsScreen(stop: s)),
                      child: Row(children: [
                        const IconTile(Icons.location_on_outlined, size: 40),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                              Text(s.name, style: ts(13, w: FontWeight.w700)),
                              Text(s.walk, style: ts(10.5, color: C.sub)),
                            ])),
                        GestureDetector(
                            onTap: () => Store.toggleStop(s.name),
                            child: const Icon(Icons.favorite_rounded, color: C.red)),
                      ]),
                    ),
                  ),
                if (list.isEmpty)
                  Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Text('No saved stops yet', style: ts(13, color: C.sub))),
              ]);
            },
          ),
        const SizedBox(height: 6),
        Box(
          shadow: false,
          color: C.tint.withOpacity(.5),
          child: Row(children: [
            Icon(Icons.favorite_border_rounded, size: 17, color: C.link),
            const SizedBox(width: 10),
            Expanded(
                child: Text('Tap the heart on any route or stop to save it here for quick access.',
                    style: ts(11, color: C.sub, height: 1.5))),
          ]),
        ),
      ]),
    );
  }
}
