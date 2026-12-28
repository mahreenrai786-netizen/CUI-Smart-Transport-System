import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 9 ------------------------------------------------------- Trip in progress
class TripScreen extends StatelessWidget {
  const TripScreen({super.key});

  Widget _stat(String l, String v) => Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l, style: ts(10, color: C.sub)),
          const SizedBox(height: 3),
          Text(v, style: ts(12.5, w: FontWeight.w700)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Trip in Progress',
      back: false,
      trailing: SquareBtn(Icons.close_rounded,
          onTap: () => Navigator.of(context).popUntil((r) => r.isFirst)),
      bottom: Column(mainAxisSize: MainAxisSize.min, children: [
        PrimaryButton('View live trip',
            icon: Icons.navigation_outlined,
            onTap: () => push(context, const LiveTrackingScreen())),
        const SizedBox(height: 10),
        OutlineBtn('End trip', color: C.red, onTap: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              backgroundColor: C.card,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              title: Text('End this trip?', style: ts(16, w: FontWeight.w700)),
              content: Text('Your trip will be saved to your history.',
                  style: ts(13, color: C.sub)),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Cancel', style: ts(13, color: C.sub))),
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.of(context).popUntil((r) => r.isFirst);
                    },
                    child: Text('End trip',
                        style: ts(13, w: FontWeight.w700, color: C.red))),
              ],
            ),
          );
        }),
      ]),
      body: Column(children: [
        const SizedBox(height: 14),
        Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(shape: BoxShape.circle, color: C.green.withOpacity(.12)),
          child: Center(
            child: Container(
              width: 54,
              height: 54,
              decoration: const BoxDecoration(shape: BoxShape.circle, color: C.green),
              child: const Icon(Icons.check_rounded, color: Colors.white, size: 32),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text("You're on board!", style: ts(19, w: FontWeight.w700)),
        const SizedBox(height: 4),
        Text('Verified by QR scan · 08:31 AM', style: ts(11.5, color: C.sub)),
        const SizedBox(height: 18),
        Box(
          padding: const EdgeInsets.all(14),
          child: Column(children: [
            Row(children: [
              const RouteBadge('R-01', C.primary, size: 40),
              const SizedBox(width: 12),
              Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Campus → City', style: ts(13.5, w: FontWeight.w700)),
                Text('Bus #07', style: ts(11, color: C.sub)),
              ])),
              const Pill('Active', C.green),
            ]),
            const SizedBox(height: 12),
            Divider(height: 1, color: C.border),
            const SizedBox(height: 12),
            Row(children: [
              _stat('Boarded at', 'Main Gate'),
              _stat('Destination', 'Sahiwal City'),
              _stat('ETA', '42 min'),
            ]),
          ]),
        ),
        const SizedBox(height: 14),
        Stack(children: [
          const MapView(height: 200, radius: 20, route: [
            Offset(.05, .75),
            Offset(.30, .62),
            Offset(.55, .48),
            Offset(.82, .30),
            Offset(.95, .10)
          ], markers: [
            Mk(.30, .62, 'user'),
            Mk(.55, .48, 'bus'),
            Mk(.95, .10, 'pin', color: C.teal),
          ]),
          Positioned(
            left: 12,
            top: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                  color: C.card, borderRadius: BorderRadius.circular(20)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(color: C.green, shape: BoxShape.circle)),
                const SizedBox(width: 6),
                Text('GPS live', style: ts(10.5, w: FontWeight.w600)),
              ]),
            ),
          ),
        ]),
      ]),
    );
  }
}
