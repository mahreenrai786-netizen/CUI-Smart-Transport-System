import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

const _navPad = EdgeInsets.fromLTRB(20, 8, 20, 120);

// 11 ------------------------------------------------------------ Routes
class RoutesTab extends StatefulWidget {
  const RoutesTab({super.key});
  @override
  State<RoutesTab> createState() => _RoutesTabState();
}

class _RoutesTabState extends State<RoutesTab> {
  int _f = 0;
  static const _filters = ['All', 'Campus', 'City', 'Intercity'];

  @override
  Widget build(BuildContext context) {
    final list =
        routes.where((r) => _f == 0 || r.category == _filters[_f]).toList();
    return AppPage(
      title: 'Bus Routes',
      back: false,
      padding: _navPad,
      trailing: SquareBtn(Icons.search_rounded,
          onTap: () => push(context, const SearchScreen())),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 6),
        ChipRow(_filters, _f, (i) => setState(() => _f = i)),
        const SizedBox(height: 14),
        for (final r in list)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Box(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              onTap: () => push(context, RouteDetailsScreen(route: r)),
              child: Row(children: [
                RouteBadge(r.code, r.color, size: 40),
                const SizedBox(width: 12),
                Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(r.title, style: ts(13, w: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Text(r.sub, style: ts(10.5, color: C.sub)),
                ])),
                StatusPill(r.status),
              ]),
            ),
          ),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 40),
            child: Center(child: Text('No routes found', style: ts(13, color: C.sub))),
          ),
      ]),
    );
  }
}
