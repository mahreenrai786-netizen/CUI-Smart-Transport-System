import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 6 ------------------------------------------------------ Forgot password
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _mail = TextEditingController(text: 'mehreen@cuisahiwal.edu.pk');

  @override
  Widget build(BuildContext context) {
    return AppPage(
      padding: const EdgeInsets.fromLTRB(22, 8, 22, 24),
      bottom: GestureDetector(
        onTap: () => Navigator.of(context).maybePop(),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.arrow_back_rounded, size: 16, color: C.link),
          const SizedBox(width: 6),
          Text('Back to login', style: ts(13, w: FontWeight.w600, color: C.link)),
        ]),
      ),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 14),
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(
              color: C.tint, borderRadius: BorderRadius.circular(22)),
          child: Icon(Icons.lock_outline_rounded, size: 34, color: C.primary),
        ),
        const SizedBox(height: 22),
        Text('Forgot password?', style: ts(24, w: FontWeight.w700)),
        const SizedBox(height: 8),
        Text(
            'No worries. Enter your campus email and we will send you a link to reset your password.',
            style: ts(12.5, color: C.sub, height: 1.5)),
        const SizedBox(height: 22),
        AppField(
            label: 'Campus email',
            hint: 'name@cuisahiwal.edu.pk',
            icon: Icons.mail_outline_rounded,
            keyboard: TextInputType.emailAddress,
            controller: _mail),
        const SizedBox(height: 14),
        PrimaryButton('Send reset link', onTap: () {
          if (_mail.text.trim().isEmpty) {
            snack(context, 'Please enter your campus email');
          } else {
            snack(context, 'Reset link sent to ${_mail.text.trim()}');
          }
        }),
        const SizedBox(height: 16),
        Box(
          shadow: false,
          color: C.tint.withOpacity(.5),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.info_outline_rounded, size: 17, color: C.link),
            const SizedBox(width: 10),
            Expanded(
                child: Text(
                    'The link stays active for 15 minutes. Check your spam folder if you cannot find it.',
                    style: ts(11.5, color: C.sub, height: 1.5))),
          ]),
        ),
      ]),
    );
  }
}
