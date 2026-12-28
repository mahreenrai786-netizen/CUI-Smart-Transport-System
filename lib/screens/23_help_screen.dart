import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 23 ------------------------------------------------------------- Help
class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});
  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  int _open = 0;
  String _q = '';

  static const _faqs = [
    ['How do I track my bus live?',
        'Open Routes, pick your route and tap "Track live". The map shows the bus position and arrival time.'],
    ['How can I save a favorite route?',
        'Open any route or stop and tap the heart icon. Saved items appear under Profile > My favorites.'],
    ['What if my bus is delayed?',
        'You will get a push notification and the status on the schedule changes to Delayed with the new time.'],
    ['How do I turn on notifications?',
        'Go to Profile > Settings and switch on Push notifications and Trip reminders.'],
  ];

  Widget _tile(IconData i, Color c, String t, VoidCallback onTap) => Expanded(
        child: Box(
          padding: const EdgeInsets.symmetric(vertical: 14),
          onTap: onTap,
          child: Column(children: [
            IconTile(i, color: c, size: 36),
            const SizedBox(height: 8),
            Text(t, style: ts(11.5, w: FontWeight.w600)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final faqs = [
      for (final f in _faqs)
        if (f[0].toLowerCase().contains(_q.toLowerCase()) ||
            f[1].toLowerCase().contains(_q.toLowerCase()))
          f
    ];
    return AppPage(
      title: 'Help & Support',
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        AppField(
            hint: 'How can we help you?',
            icon: Icons.search_rounded,
            onChanged: (v) => setState(() {
                  _q = v;
                  _open = 0;
                })),
        const SizedBox(height: 14),
        Row(children: [
          _tile(Icons.help_outline_rounded, C.teal, 'FAQs', () {}),
          const SizedBox(width: 10),
          _tile(Icons.chat_bubble_outline_rounded, C.primary, 'Contact',
              () => snack(context, 'Transport Office: +92 41 1234567')),
          const SizedBox(width: 10),
          _tile(Icons.warning_amber_rounded, C.orange, 'Report',
              () => push(context, const ReportIssueScreen())),
        ]),
        SectionTitle('Frequently asked'),
        for (int i = 0; i < faqs.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Box(
              borderColor: i == _open ? C.primary.withOpacity(.4) : null,
              padding: const EdgeInsets.all(14),
              onTap: () => setState(() => _open = _open == i ? -1 : i),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(
                      child: Text(faqs[i][0],
                          style: ts(12.5, w: i == _open ? FontWeight.w700 : FontWeight.w500))),
                  Icon(i == _open ? Icons.keyboard_arrow_down_rounded : Icons.chevron_right_rounded,
                      color: i == _open ? C.link : C.sub),
                ]),
                if (i == _open) ...[
                  const SizedBox(height: 8),
                  Text(faqs[i][1], style: ts(11.5, color: C.sub, height: 1.55)),
                ],
              ]),
            ),
          ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () => snack(context, 'Transport Office: +92 41 1234567'),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                color: C.primary, borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.18),
                    borderRadius: BorderRadius.circular(11)),
                child: const Icon(Icons.phone_outlined, color: Colors.white, size: 19),
              ),
              const SizedBox(width: 12),
              Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Still need help?',
                    style: ts(13, w: FontWeight.w700, color: Colors.white)),
                Text('Contact the CUI Transport Office',
                    style: ts(10.5, color: Colors.white70)),
              ])),
              const Icon(Icons.chevron_right_rounded, color: Colors.white),
            ]),
          ),
        ),
      ]),
    );
  }
}
