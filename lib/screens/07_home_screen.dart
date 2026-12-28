import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 7 -------------------------------------------------------------- Home
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  Widget _quick(BuildContext c, IconData i, String l, VoidCallback onTap) =>
      GestureDetector(
        onTap: onTap,
        child: Column(children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: C.card,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: C.border),
              boxShadow: [
                BoxShadow(
                    color: C.primary.withOpacity(.07),
                    blurRadius: 12,
                    offset: const Offset(0, 4))
              ],
            ),
            child: Icon(i, color: C.link, size: 24),
          ),
          const SizedBox(height: 7),
          Text(l, style: ts(11, w: FontWeight.w500)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(
      back: false,
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // header
        Row(children: [
          GestureDetector(
            onTap: () => MainShell.tab.value = 3,
            child: ValueListenableBuilder<String>(
              valueListenable: Store.name,
              builder: (_, __, ___) => Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [C.primaryLight, C.primary])),
                child: Text(Store.initials,
                    style: ts(14, w: FontWeight.w700, color: Colors.white)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Good morning', style: ts(11.5, color: C.sub)),
              ValueListenableBuilder<String>(
                valueListenable: Store.name,
                builder: (_, n, __) => Text(n, style: ts(16, w: FontWeight.w700)),
              ),
            ]),
          ),
          SquareBtn(Icons.notifications_none_rounded,
              dot: true, onTap: () => push(context, const NotificationsScreen())),
        ]),
        const SizedBox(height: 18),
        // search
        Box(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          radius: 16,
          onTap: () => push(context, const SearchScreen()),
          child: Row(children: [
            Icon(Icons.search_rounded, color: C.sub, size: 20),
            const SizedBox(width: 10),
            Expanded(
                child: Text('Search route, stop or destination',
                    style: ts(12.5, color: C.sub))),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                  color: C.primary, borderRadius: BorderRadius.circular(11)),
              child: const Icon(Icons.tune_rounded, color: Colors.white, size: 18),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        // next departure
        GestureDetector(
          onTap: () => push(context, RouteDetailsScreen(route: routes[0])),
          child: Container(
            height: 150,
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF3B2A2A), Color(0xFF1E3A6E), Color(0xFF0B2250)]),
            ),
            child: Stack(children: [
              Positioned(
                  right: -6,
                  top: 18,
                  child: Icon(Icons.apartment_rounded,
                      size: 96, color: Colors.white.withOpacity(.1))),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.16),
                        borderRadius: BorderRadius.circular(20)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.location_on_outlined, size: 12, color: Colors.white),
                      const SizedBox(width: 4),
                      Text('CUI Sahiwal Campus',
                          style: ts(10, w: FontWeight.w500, color: Colors.white)),
                    ]),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                        color: C.green, borderRadius: BorderRadius.circular(20)),
                    child: Text('GPS on',
                        style: ts(10, w: FontWeight.w600, color: Colors.white)),
                  ),
                ]),
                const Spacer(),
                Text('NEXT DEPARTURE',
                    style: ts(9.5, color: Colors.white70, spacing: 1.5)),
                const SizedBox(height: 4),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('R-01 · Campus → City',
                      style: ts(15, w: FontWeight.w700, color: Colors.white)),
                  Text('08:30 AM',
                      style: ts(15, w: FontWeight.w700, color: Colors.white)),
                ]),
                const SizedBox(height: 6),
                Row(children: [
                  Container(
                      width: 7,
                      height: 7,
                      decoration:
                          const BoxDecoration(color: Color(0xFF4ADE80), shape: BoxShape.circle)),
                  const SizedBox(width: 6),
                  Text('On time · departs in 12 min',
                      style: ts(11, color: Colors.white70)),
                ]),
              ]),
            ]),
          ),
        ),
        const SizedBox(height: 18),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          _quick(context, Icons.directions_bus_rounded, 'Routes',
              () => MainShell.tab.value = 1),
          _quick(context, Icons.calendar_month_rounded, 'Schedule',
              () => MainShell.tab.value = 2),
          _quick(context, Icons.location_on_outlined, 'Stops',
              () => push(context, const BusStopsScreen())),
          _quick(context, Icons.map_outlined, 'Live Map',
              () => push(context, const LiveTrackingScreen())),
        ]),
        const SizedBox(height: 14),
        SectionTitle('Popular routes',
            action: 'See all', onAction: () => MainShell.tab.value = 1),
        SizedBox(
          height: 98,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: routes.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final r = routes[i];
              return SizedBox(
                width: 134,
                child: Box(
                  padding: const EdgeInsets.all(12),
                  onTap: () => push(context, RouteDetailsScreen(route: r)),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RouteBadge(r.code, r.color, size: 34),
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(r.to,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: ts(13, w: FontWeight.w700)),
                          Text('${r.mins} min ride', style: ts(10.5, color: C.sub)),
                        ]),
                      ]),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(colors: [C.primary, C.primaryLight]),
          ),
          child: Row(children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.18),
                  borderRadius: BorderRadius.circular(13)),
              child: const Icon(Icons.qr_code_scanner_rounded, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Boarding a bus?',
                  style: ts(13.5, w: FontWeight.w700, color: Colors.white)),
              Text('Scan the QR code inside the bus',
                  style: ts(10.5, color: Colors.white70)),
            ])),
            GestureDetector(
              onTap: () => push(context, const ScanScreen()),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                decoration: BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: Text('Scan', style: ts(12, w: FontWeight.w700, color: C.primary)),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}
