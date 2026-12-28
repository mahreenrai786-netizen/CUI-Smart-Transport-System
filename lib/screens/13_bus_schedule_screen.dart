import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

const _navPad = EdgeInsets.fromLTRB(20, 8, 20, 120);

// 13 ------------------------------------------------------------ Schedule
class ScheduleTab extends StatefulWidget {
  const ScheduleTab({super.key});
  @override
  State<ScheduleTab> createState() => _ScheduleTabState();
}

class _ScheduleTabState extends State<ScheduleTab> {
  int _mode = 0;
  int _day = 2;
  String _route = 'R-01 · Campus to City';

  static const _days = [
    ['Mon', '9'],
    ['Tue', '10'],
    ['Wed', '11'],
    ['Thu', '12'],
    ['Fri', '13'],
    ['Sat', '14'],
  ];

  // time, route code, status
  static const _byRoute = [
    ['07:30 AM', 'Departed'],
    ['08:30 AM', 'On time'],
    ['09:30 AM', 'On time'],
    ['10:30 AM', 'Delayed 5 min'],
    ['11:30 AM', 'On time'],
  ];
  static const _byTime = [
    ['07:30 AM', 'R-01', 'Departed'],
    ['08:00 AM', 'R-04', 'On time'],
    ['08:30 AM', 'R-01', 'On time'],
    ['08:45 AM', 'R-02', 'On time'],
    ['09:00 AM', 'R-03', 'Delayed 10 min'],
  ];

  Widget _tile(String time, String route, String status, {bool hl = false, Color? c}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Box(
        borderColor: hl ? C.primary.withOpacity(.4) : null,
        color: hl ? C.tint.withOpacity(.6) : null,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        child: Row(children: [
          const IconTile(Icons.schedule_rounded, size: 38),
          const SizedBox(width: 12),
          Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(time, style: ts(13.5, w: FontWeight.w700)),
            Text(route, style: ts(10.5, color: C.sub)),
          ])),
          StatusPill(status),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Bus Schedule',
      back: false,
      padding: _navPad,
      trailing: SquareBtn(Icons.calendar_today_outlined,
          onTap: () => snack(context, 'Today is Wednesday, 11 November')),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 6),
        SegTabs(const ['By Route', 'By Time'], _mode, (i) => setState(() => _mode = i)),
        const SizedBox(height: 14),
        if (_mode == 0) ...[
          PickerField(
            label: 'Selected route',
            value: _route,
            icon: Icons.directions_bus_outlined,
            options: [for (final r in routes) '${r.code} · Campus to ${r.to}'],
            onChanged: (v) => setState(() => _route = v),
          ),
          const SizedBox(height: 14),
        ],
        SizedBox(
          height: 66,
          child: Row(children: [
            for (int i = 0; i < _days.length; i++)
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _day = i),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      color: i == _day ? C.primary : C.card,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: i == _day ? C.primary : C.border),
                    ),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(_days[i][0],
                          style: ts(10.5,
                              color: i == _day ? Colors.white70 : C.sub)),
                      const SizedBox(height: 2),
                      Text(_days[i][1],
                          style: ts(15,
                              w: FontWeight.w700,
                              color: i == _day ? Colors.white : C.text)),
                    ]),
                  ),
                ),
              ),
          ]),
        ),
        const SizedBox(height: 16),
        if (_mode == 0)
          for (int i = 0; i < _byRoute.length; i++)
            _tile(_byRoute[i][0], _route, _byRoute[i][1], hl: i == 1)
        else
          for (int i = 0; i < _byTime.length; i++)
            _tile(
                _byTime[i][0],
                '${_byTime[i][1]} · Campus to ${routeByCode(_byTime[i][1]).to}',
                _byTime[i][2],
                hl: i == 2),
      ]),
    );
  }
}
