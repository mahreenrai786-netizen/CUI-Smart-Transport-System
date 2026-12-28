import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 10 ------------------------------------------------------- Live tracking
class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key});
  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  bool _notify = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bg,
      body: Stack(fit: StackFit.expand, children: [
        const Positioned.fill(
          child: MapView(radius: 0, route: livePath, markers: [
            Mk(.36, .10, 'label', label: 'CUI Campus'),
            Mk(.40, .22, 'dot'),
            Mk(.50, .34, 'bus'),
            Mk(.52, .48, 'dot'),
            Mk(.62, .88, 'pin', color: C.teal),
            Mk(.74, .78, 'label', label: 'Sahiwal City'),
          ]),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                SquareBtn(Icons.arrow_back_rounded,
                    onTap: () => Navigator.of(context).maybePop()),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  decoration: BoxDecoration(
                      color: C.card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: C.border)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Container(
                        width: 8,
                        height: 8,
                        decoration:
                        const BoxDecoration(color: C.green, shape: BoxShape.circle)),
                    const SizedBox(width: 7),
                    Text('Live · GPS', style: ts(11.5, w: FontWeight.w600)),
                  ]),
                ),
                SquareBtn(Icons.my_location_rounded,
                    onTap: () => snack(context, 'Centered on your location')),
              ]),
            ),
          ),
        ),
        Positioned(
          left: 14,
          right: 14,
          bottom: 14,
          child: SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              decoration: BoxDecoration(
                color: C.card,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(.15),
                      blurRadius: 24,
                      offset: const Offset(0, 8))
                ],
              ),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                    width: 34,
                    height: 4,
                    decoration: BoxDecoration(
                        color: C.border, borderRadius: BorderRadius.circular(3))),
                const SizedBox(height: 12),
                Row(children: [
                  const RouteBadge('R-01', C.primary, size: 40),
                  const SizedBox(width: 12),
                  Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Campus → City', style: ts(14, w: FontWeight.w700)),
                        Text('Next stop · Library Stop · 1.2 km',
                            style: ts(10.5, color: C.sub)),
                      ])),
                ]),
                const SizedBox(height: 14),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Arriving in', style: ts(10.5, color: C.sub)),
                    Text('8 min', style: ts(21, w: FontWeight.w700)),
                  ]),
                  const Pill('On time', C.green),
                ]),
                const SizedBox(height: 12),
                _Progress(),
                const SizedBox(height: 16),
                Row(children: [
                  Expanded(
                    child: PrimaryButton(_notify ? 'Notifying you' : 'Notify me',
                        icon: _notify
                            ? Icons.notifications_active_rounded
                            : Icons.notifications_none_rounded,
                        onTap: () {
                          setState(() => _notify = !_notify);
                          snack(context,
                              _notify ? 'We will alert you before arrival' : 'Alert turned off');
                        }),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlineBtn('Share',
                        icon: Icons.share_outlined,
                        onTap: () => snack(context, 'Trip link copied')),
                  ),
                ]),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}

class _Progress extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Widget dot(bool filled) => Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? C.primary : C.card,
        border: Border.all(color: filled ? C.primary : C.border, width: 2),
      ),
    );
    return Column(children: [
      Row(children: [
        dot(true),
        Expanded(child: Container(height: 3, color: C.primary)),
        dot(true),
        Expanded(child: Container(height: 3, color: C.border)),
        dot(false),
      ]),
      const SizedBox(height: 6),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('Campus', style: ts(10, color: C.sub)),
        Text('Library', style: ts(10, color: C.sub)),
        Text('City', style: ts(10, color: C.sub)),
      ]),
    ]);
  }
}