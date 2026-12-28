import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

const _navPad = EdgeInsets.fromLTRB(20, 8, 20, 120);

// 19 ------------------------------------------------------------ Profile
class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  Widget _menu(IconData i, Color c, String t, VoidCallback onTap) => InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 11),
          child: Row(children: [
            IconTile(i, color: c, size: 38),
            const SizedBox(width: 14),
            Expanded(child: Text(t, style: ts(13, w: FontWeight.w500))),
            Icon(Icons.chevron_right_rounded, color: C.sub),
          ]),
        ),
      );

  Widget _stat(String v, String l) => Expanded(
        child: Column(children: [
          Text(v, style: ts(18, w: FontWeight.w700, color: C.link)),
          Text(l, style: ts(10.5, color: C.sub)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Profile',
      back: false,
      padding: _navPad,
      trailing: SquareBtn(Icons.tune_rounded,
          onTap: () => push(context, const SettingsScreen())),
      body: Column(children: [
        const SizedBox(height: 8),
        ValueListenableBuilder<String>(
          valueListenable: Store.name,
          builder: (_, name, __) => Column(children: [
            Container(
              width: 92,
              height: 92,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                  shape: BoxShape.circle, border: Border.all(color: C.primary, width: 2)),
              child: Container(
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [C.primaryLight, C.primary])),
                child: Text(Store.initials,
                    style: ts(28, w: FontWeight.w700, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 12),
            Text(name, style: ts(18, w: FontWeight.w700)),
            const SizedBox(height: 2),
            Text('FA24-BSE-108 · 5th Semester', style: ts(11.5, color: C.sub)),
          ]),
        ),
        const SizedBox(height: 16),
        Box(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: IntrinsicHeight(
            child: Row(children: [
              ValueListenableBuilder<Set<String>>(
                valueListenable: Store.savedRoutes,
                builder: (_, s, __) => _stat('${s.length}', 'Saved'),
              ),
              VerticalDivider(width: 1, color: C.border),
              _stat('24', 'Trips'),
              VerticalDivider(width: 1, color: C.border),
              _stat('${Store.notifs.where((n) => n.unread).length}', 'Alerts'),
            ]),
          ),
        ),
        const SizedBox(height: 14),
        Box(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Column(children: [
            _menu(Icons.person_outline_rounded, C.primary, 'Edit profile',
                () => push(context, const EditProfileScreen())),
            Divider(height: 1, color: C.border),
            _menu(Icons.favorite_border_rounded, C.pink, 'My favorites',
                () => push(context, const SavedScreen())),
            Divider(height: 1, color: C.border),
            _menu(Icons.help_outline_rounded, C.teal, 'Help & support',
                () => push(context, const HelpScreen())),
            Divider(height: 1, color: C.border),
            _menu(Icons.info_outline_rounded, C.purple, 'About app',
                () => push(context, const AboutScreen())),
          ]),
        ),
        const SizedBox(height: 14),
        OutlineBtn('Log out', icon: Icons.logout_rounded, color: C.red, onTap: () {
          Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginScreen()), (r) => false);
        }),
      ]),
    );
  }
}
