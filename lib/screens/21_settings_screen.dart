import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 21 ------------------------------------------------------------ Settings
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _push = true;
  bool _remind = true;
  String _lang = 'English';

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 8),
        child: Text(t, style: ts(10.5, w: FontWeight.w600, color: C.sub, spacing: 1)),
      );

  Widget _row(IconData i, Color c, String t,
          {Widget? trailing, VoidCallback? onTap}) =>
      InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(children: [
            IconTile(i, color: c, size: 36),
            const SizedBox(width: 12),
            Expanded(child: Text(t, style: ts(13, w: FontWeight.w500))),
            trailing ?? Icon(Icons.chevron_right_rounded, color: C.sub),
          ]),
        ),
      );

  Widget _switch(bool v, ValueChanged<bool> f) => Switch(
      value: v,
      onChanged: f,
      activeColor: Colors.white,
      activeTrackColor: C.primary);

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Settings',
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _label('ACCOUNT'),
        Box(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          child: Column(children: [
            _row(Icons.person_outline_rounded, C.primary, 'Edit profile',
                onTap: () => push(context, const EditProfileScreen())),
            Divider(height: 1, color: C.border),
            _row(Icons.lock_outline_rounded, C.orange, 'Change password',
                onTap: () => push(context, const ChangePasswordScreen())),
          ]),
        ),
        _label('PREFERENCES'),
        Box(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          child: Column(children: [
            _row(Icons.dark_mode_outlined, C.sub, 'Dark mode',
                trailing: _switch(AppTheme.dark.value, (v) {
              AppTheme.dark.value = v;
              AppTheme.rebuildAll();
            })),
            Divider(height: 1, color: C.border),
            _row(Icons.language_rounded, C.teal, 'Language',
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(_lang, style: ts(11.5, color: C.sub)),
                  Icon(Icons.chevron_right_rounded, color: C.sub),
                ]),
                onTap: () => showModalBottomSheet(
                      context: context,
                      backgroundColor: C.card,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
                      builder: (_) => SafeArea(
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          const SizedBox(height: 10),
                          for (final l in const ['English', 'اردو (Urdu)'])
                            ListTile(
                              title: Text(l, style: ts(14, w: FontWeight.w500)),
                              trailing: l == _lang
                                  ? Icon(Icons.check, color: C.primary)
                                  : null,
                              onTap: () {
                                Navigator.pop(context);
                                setState(() => _lang = l);
                              },
                            ),
                          const SizedBox(height: 10),
                        ]),
                      ),
                    )),
            Divider(height: 1, color: C.border),
            _row(Icons.notifications_none_rounded, C.orange, 'Push notifications',
                trailing: _switch(_push, (v) => setState(() => _push = v))),
            Divider(height: 1, color: C.border),
            _row(Icons.access_time_rounded, C.pink, 'Trip reminders',
                trailing: _switch(_remind, (v) => setState(() => _remind = v))),
          ]),
        ),
        _label('SUPPORT'),
        Box(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          child: Column(children: [
            _row(Icons.help_outline_rounded, C.teal, 'Help & support',
                onTap: () => push(context, const HelpScreen())),
            Divider(height: 1, color: C.border),
            _row(Icons.info_outline_rounded, C.purple, 'About app',
                onTap: () => push(context, const AboutScreen())),
          ]),
        ),
        const SizedBox(height: 18),
        Center(
            child: Text('CUI Smart Transport · Version 1.0.0',
                style: ts(10.5, color: C.sub))),
      ]),
    );
  }
}
