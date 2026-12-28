import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 16 ------------------------------------------------------------- Search
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _c = TextEditingController();
  int _f = 0;
  final List<String> _recent = ['Library Stop', 'R-01 Campus to City', 'Model Town'];

  void _set(String v) {
    _c.text = v;
    _c.selection = TextSelection.collapsed(offset: v.length);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final q = _c.text.trim().toLowerCase();
    final rs = q.isEmpty
        ? <BusRoute>[]
        : routes
            .where((r) =>
                r.to.toLowerCase().contains(q) || r.code.toLowerCase().contains(q))
            .toList();
    final ss = q.isEmpty
        ? <BusStop>[]
        : stops.where((s) => s.name.toLowerCase().contains(q)).toList();
    final showR = _f == 0 || _f == 1;
    final showS = _f == 0 || _f == 2;
    final count = (showR ? rs.length : 0) + (showS ? ss.length : 0);

    Widget resultRow(Widget lead, String t, String s, VoidCallback onTap) => InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(children: [
              lead,
              const SizedBox(width: 12),
              Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t, style: ts(13, w: FontWeight.w700)),
                Text(s, style: ts(10.5, color: C.sub)),
              ])),
              Icon(Icons.chevron_right_rounded, color: C.sub),
            ]),
          ),
        );

    return AppPage(
      back: false,
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          SquareBtn(Icons.arrow_back_rounded, onTap: () => Navigator.of(context).maybePop()),
          const SizedBox(width: 10),
          Expanded(
            child: AppField(
              hint: 'Search route, stop or destination',
              icon: Icons.search_rounded,
              controller: _c,
              onChanged: (_) => setState(() {}),
              trailing: q.isEmpty
                  ? null
                  : IconButton(
                      icon: Icon(Icons.close_rounded, size: 18, color: C.sub),
                      onPressed: () => _set('')),
            ),
          ),
        ]),
        const SizedBox(height: 14),
        ChipRow(const ['All', 'Routes', 'Stops'], _f, (i) => setState(() => _f = i)),
        if (q.isNotEmpty) ...[
          const SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Results', style: ts(15, w: FontWeight.w700)),
            Text('$count found', style: ts(11, color: C.sub)),
          ]),
          const SizedBox(height: 10),
          if (count == 0)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Center(child: Text('Nothing matches "${_c.text}"', style: ts(13, color: C.sub))),
            )
          else
            Box(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
              child: Column(children: [
                if (showR)
                  for (final r in rs)
                    resultRow(RouteBadge(r.code, r.color, size: 36), r.title,
                        'Route · ${r.stops} stops',
                        () => push(context, RouteDetailsScreen(route: r))),
                if (showS)
                  for (final s in ss)
                    resultRow(const IconTile(Icons.location_on_outlined, size: 36), s.name,
                        'Stop · ${s.routeCodes.join(", ")}',
                        () => push(context, StopDetailsScreen(stop: s))),
              ]),
            ),
        ],
        SectionTitle('Recent searches',
            action: 'Clear', onAction: () => setState(() => _recent.clear())),
        Box(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          child: Column(children: [
            for (int i = 0; i < _recent.length; i++) ...[
              if (i > 0) Divider(height: 1, color: C.border),
              InkWell(
                onTap: () => _set(_recent[i]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(children: [
                    Icon(Icons.history_rounded, size: 18, color: C.sub),
                    const SizedBox(width: 12),
                    Expanded(child: Text(_recent[i], style: ts(12.5, w: FontWeight.w500))),
                    GestureDetector(
                        onTap: () => setState(() => _recent.removeAt(i)),
                        child: Icon(Icons.close_rounded, size: 16, color: C.sub)),
                  ]),
                ),
              ),
            ],
            if (_recent.isEmpty)
              Padding(
                padding: const EdgeInsets.all(14),
                child: Text('No recent searches', style: ts(12, color: C.sub)),
              ),
          ]),
        ),
        SectionTitle('Popular destinations'),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final d in const ['City', 'Harappa', 'Model Town', 'College Road'])
            GestureDetector(
              onTap: () => _set(d),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                    color: C.card,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: C.border)),
                child: Text(d, style: ts(12, w: FontWeight.w500)),
              ),
            ),
        ]),
      ]),
    );
  }
}
