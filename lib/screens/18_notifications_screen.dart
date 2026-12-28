import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 18 ------------------------------------------------------- Notifications
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final all = Store.notifs;
    final unread = all.where((n) => n.unread).length;
    final list = _tab == 0 ? all : all.where((n) => n.unread).toList();
    final days = <String>[];
    for (final n in list) {
      if (!days.contains(n.day)) days.add(n.day);
    }
    return AppPage(
      title: 'Notifications',
      trailing: SquareBtn(Icons.done_all_rounded, onTap: () {
        setState(() {
          for (final n in all) {
            n.unread = false;
          }
        });
        snack(context, 'All marked as read');
      }),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SegTabs(['All', 'Unread · $unread'], _tab, (i) => setState(() => _tab = i)),
        const SizedBox(height: 14),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 50),
            child: Center(child: Text("You're all caught up", style: ts(13, color: C.sub))),
          ),
        for (final d in days) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 8, top: 4),
            child: Text(d, style: ts(10.5, w: FontWeight.w600, color: C.sub, spacing: 1)),
          ),
          for (final n in list.where((x) => x.day == d))
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Box(
                padding: const EdgeInsets.all(12),
                onTap: () => setState(() => n.unread = false),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  IconTile(n.icon, color: n.color, size: 40),
                  const SizedBox(width: 12),
                  Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(n.title, style: ts(12.5, w: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text(n.body, style: ts(11, color: C.sub)),
                    const SizedBox(height: 4),
                    Text(n.time, style: ts(10, color: C.sub.withOpacity(.8))),
                  ])),
                  if (n.unread)
                    Container(
                        margin: const EdgeInsets.only(top: 4),
                        width: 8,
                        height: 8,
                        decoration:
                            const BoxDecoration(color: C.primary, shape: BoxShape.circle)),
                ]),
              ),
            ),
        ],
      ]),
    );
  }
}
