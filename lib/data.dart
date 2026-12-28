import 'package:flutter/material.dart';
import 'theme.dart';

class BusRoute {
  final String code, to, status, category;
  final int stops, mins;
  final Color color;
  const BusRoute(this.code, this.to, this.stops, this.mins, this.status,
      this.category, this.color);
  String get title => 'Campus → $to';
  String get sub => '$stops stops · $mins min';
}

const routes = <BusRoute>[
  BusRoute('R-01', 'City', 14, 45, 'Running', 'City', Color(0xFF1558CC)),
  BusRoute('R-02', 'Farid Town', 10, 35, 'Running', 'City', Color(0xFF0D9488)),
  BusRoute('R-03', 'Harappa', 16, 50, 'Delayed', 'Intercity', Color(0xFFEA7C0C)),
  BusRoute('R-04', 'College Road', 8, 25, 'Running', 'Campus', Color(0xFF7C3AED)),
  BusRoute('R-05', 'Chichawatni', 18, 60, 'Soon', 'Intercity', Color(0xFF16A34A)),
  BusRoute('R-06', 'Bahawalpur', 22, 90, 'Soon', 'Intercity', Color(0xFFDB2777)),
];

BusRoute routeByCode(String code) => routes.firstWhere((r) => r.code == code);

class BusStop {
  final String name, sub, walk;
  final List<String> routeCodes;
  const BusStop(this.name, this.sub, this.walk, this.routeCodes);
}

const stops = <BusStop>[
  BusStop('Main Campus Stop', 'Main Gate, CUI Sahiwal Campus', '2 min walk',
      ['R-01', 'R-02', 'R-03']),
  BusStop('Library Stop', 'Library Block, CUI Sahiwal Campus', '6 min walk',
      ['R-01', 'R-04']),
  BusStop('Model Town Stop', 'Model Town, Sahiwal', '10 min walk', ['R-02', 'R-05']),
  BusStop('Farid Town Stop', 'Farid Town, Sahiwal', '14 min walk', ['R-02']),
  BusStop('Farid Market Stop', 'Farid Market, Sahiwal', '16 min walk', ['R-02']),
];

class Notif {
  final IconData icon;
  final Color color;
  final String title, body, time, day;
  bool unread;
  Notif(this.icon, this.color, this.title, this.body, this.time, this.day,
      this.unread);
}

/// Simple in-memory app state.
class Store {
  static final ValueNotifier<String> name = ValueNotifier('Mehreen Fatima');
  static final ValueNotifier<Set<String>> savedRoutes =
      ValueNotifier({'R-01', 'R-02', 'R-03'});
  static final ValueNotifier<Set<String>> savedStops =
      ValueNotifier({'Main Campus Stop'});

  static String get initials {
    final p = name.value.trim().split(RegExp(r'\s+'));
    if (p.isEmpty || p.first.isEmpty) return 'U';
    return (p.first[0] + (p.length > 1 ? p.last[0] : '')).toUpperCase();
  }

  static void toggleRoute(String code) {
    final s = {...savedRoutes.value};
    s.contains(code) ? s.remove(code) : s.add(code);
    savedRoutes.value = s;
  }

  static void toggleStop(String n) {
    final s = {...savedStops.value};
    s.contains(n) ? s.remove(n) : s.add(n);
    savedStops.value = s;
  }

  static final List<Notif> notifs = [
    Notif(Icons.warning_amber_rounded, C.orange, 'Bus R-01 delayed by 5 min',
        'Heavy traffic near Main Road.', '08:12 AM', 'TODAY', true),
    Notif(Icons.info_outline_rounded, C.primary, 'R-02 timings updated',
        'New summer schedule is live.', '07:40 AM', 'TODAY', true),
    Notif(Icons.location_on_outlined, C.teal, 'New stop on R-04',
        'College Road stop added.', '11:20 AM', 'YESTERDAY', false),
    Notif(Icons.chat_bubble_outline_rounded, C.purple, 'Transport Office',
        'General announcement for students.', '09:05 AM', 'YESTERDAY', false),
    Notif(Icons.shield_outlined, C.green, 'Maintenance on R-06',
        'Service paused on 24 Sep.', '06:30 PM', 'YESTERDAY', false),
  ];
}

// Map route polylines (fractions of the map box)
const livePath = <Offset>[
  Offset(.36, .10), Offset(.40, .22), Offset(.50, .34), Offset(.52, .48),
  Offset(.50, .60), Offset(.55, .74), Offset(.62, .88),
];
