import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 22 ------------------------------------------------------ Change password
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});
  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _cur = TextEditingController();
  final _new = TextEditingController();
  final _conf = TextEditingController();

  bool get _len => _new.text.length >= 8;
  bool get _up => _new.text.contains(RegExp(r'[A-Z]'));
  bool get _num => _new.text.contains(RegExp(r'[0-9]'));
  bool get _spec => _new.text.contains(RegExp(r'[^A-Za-z0-9]'));
  int get _score => [_len, _up, _num, _spec].where((e) => e).length;

  Widget _rule(bool ok, String t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(children: [
          Icon(ok ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
              size: 17, color: ok ? C.green : C.border),
          const SizedBox(width: 10),
          Text(t, style: ts(11.5, color: ok ? C.text : C.sub)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    const labels = ['', 'Weak password', 'Fair password', 'Good password', 'Strong password'];
    final colors = [C.border, C.red, C.orange, C.green, C.green];
    final match = _conf.text.isNotEmpty && _conf.text == _new.text;
    return AppPage(
      title: 'Change Password',
      bottom: PrimaryButton('Update password', onTap: () {
        if (_cur.text.isEmpty) {
          snack(context, 'Enter your current password');
        } else if (_score < 3) {
          snack(context, 'Choose a stronger password');
        } else if (!match) {
          snack(context, 'Passwords do not match');
        } else {
          snack(context, 'Password updated');
          Navigator.of(context).maybePop();
        }
      }),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Choose a strong password you do not use anywhere else.',
            style: ts(12.5, color: C.sub, height: 1.5)),
        const SizedBox(height: 16),
        AppField(
            label: 'Current password',
            hint: 'Current password',
            icon: Icons.lock_outline_rounded,
            password: true,
            controller: _cur),
        const SizedBox(height: 12),
        AppField(
            label: 'New password',
            hint: 'New password',
            icon: Icons.lock_outline_rounded,
            password: true,
            controller: _new,
            onChanged: (_) => setState(() {})),
        const SizedBox(height: 8),
        Row(children: [
          for (int i = 0; i < 4; i++)
            Expanded(
              child: Container(
                height: 4,
                margin: EdgeInsets.only(right: i == 3 ? 0 : 6),
                decoration: BoxDecoration(
                    color: i < _score ? colors[_score] : C.border,
                    borderRadius: BorderRadius.circular(3)),
              ),
            ),
        ]),
        if (_score > 0) ...[
          const SizedBox(height: 4),
          Text(labels[_score],
              style: ts(10.5, w: FontWeight.w600, color: colors[_score])),
        ],
        const SizedBox(height: 12),
        AppField(
            label: 'Confirm new password',
            hint: 'Confirm new password',
            icon: Icons.lock_outline_rounded,
            password: true,
            controller: _conf,
            onChanged: (_) => setState(() {})),
        const SizedBox(height: 14),
        Box(
          shadow: false,
          child: Column(children: [
            _rule(_len, 'At least 8 characters'),
            _rule(_up, 'One uppercase letter'),
            _rule(_num, 'One number'),
            _rule(_spec, 'One special character'),
          ]),
        ),
      ]),
    );
  }
}
