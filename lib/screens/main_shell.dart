import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

void goHome(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainShell()), (r) => false);
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  static final ValueNotifier<int> tab = ValueNotifier<int>(0);
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  @override
  void initState() {
    super.initState();
    MainShell.tab.value = 0;
  }

  Widget _item(int i, IconData icon, String label) {
    return Expanded(
      child: ValueListenableBuilder<int>(
        valueListenable: MainShell.tab,
        builder: (_, cur, __) {
          final sel = cur == i;
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => MainShell.tab.value = i,
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                decoration: BoxDecoration(
                    color: sel ? C.tint : Colors.transparent,
                    borderRadius: BorderRadius.circular(16)),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(icon, size: 21, color: sel ? C.link : C.sub),
                  const SizedBox(height: 2),
                  Text(label,
                      style: ts(9.5,
                          w: sel ? FontWeight.w600 : FontWeight.w500,
                          color: sel ? C.link : C.sub)),
                ]),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bg,
      body: Stack(children: [
        Positioned.fill(
          child: ValueListenableBuilder<int>(
            valueListenable: MainShell.tab,
            builder: (_, i, __) => IndexedStack(index: i, children: const [
              HomeTab(),
              RoutesTab(),
              ScheduleTab(),
              ProfileTab(),
            ]),
          ),
        ),
        Positioned(
          left: 14,
          right: 14,
          bottom: 0,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Stack(clipBehavior: Clip.none, alignment: Alignment.topCenter, children: [
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Container(
                  height: 66,
                  decoration: BoxDecoration(
                    color: C.card,
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(color: C.border),
                    boxShadow: [
                      BoxShadow(
                          color: C.primary.withOpacity(.12),
                          blurRadius: 24,
                          offset: const Offset(0, 8))
                    ],
                  ),
                  child: Row(children: [
                    _item(0, Icons.home_rounded, 'Home'),
                    _item(1, Icons.directions_bus_rounded, 'Routes'),
                    const SizedBox(width: 70),
                    _item(2, Icons.calendar_month_rounded, 'Schedule'),
                    _item(3, Icons.person_rounded, 'Profile'),
                  ]),
                ),
                ),
                Positioned(
                  top: 0,
                  child: GestureDetector(
                    onTap: () => push(context, const ScanScreen()),
                    child: Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [C.primaryLight, C.primary]),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: C.bg, width: 4),
                        boxShadow: [
                          BoxShadow(
                              color: C.primary.withOpacity(.4),
                              blurRadius: 16,
                              offset: const Offset(0, 6))
                        ],
                      ),
                      child: const Icon(Icons.qr_code_scanner_rounded,
                          color: Colors.white, size: 26),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}
