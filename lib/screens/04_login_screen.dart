import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 4 ------------------------------------------------------------- Login
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _id = TextEditingController();
  final _pw = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _id.dispose();
    _pw.dispose();
    super.dispose();
  }

  // Reg no ko email mein badalta hai (signup mein bhi yehi use karein)
  String _toEmail(String input) {
    final v = input.trim().toLowerCase();
    return v.contains('@') ? v : '$v@cuitransport.app';
  }

  Future<void> _login() async {
    if (_id.text.trim().isEmpty || _pw.text.isEmpty) {
      snack(context, 'Please enter your registration no and password');
      return;
    }
    setState(() => _loading = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _toEmail(_id.text),
        password: _pw.text,
      );
      if (!mounted) return;
      goHome(context);
    } on FirebaseAuthException catch (e) {
      String msg;
      switch (e.code) {
        case 'invalid-credential':
        case 'user-not-found':
        case 'wrong-password':
          msg = 'Wrong registration no or password';
          break;
        case 'invalid-email':
          msg = 'Invalid registration no or email';
          break;
        case 'too-many-requests':
          msg = 'Too many attempts. Try again later';
          break;
        case 'network-request-failed':
          msg = 'No internet connection';
          break;
        default:
          msg = 'Login failed: ${e.message}';
      }
      if (mounted) snack(context, msg);
    } catch (e) {
      if (mounted) snack(context, 'Something went wrong');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 26, 22, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const AppLogo(size: 54, onDark: false),
            const SizedBox(height: 22),
            Text('Welcome back', style: ts(25, w: FontWeight.w700)),
            const SizedBox(height: 6),
            Text('Sign in with your campus account to continue.',
                style: ts(12.5, color: C.sub)),
            const SizedBox(height: 24),
            AppField(
                label: 'Registration No / Email',
                hint: 'FA24-BSE-108',
                icon: Icons.mail_outline_rounded,
                controller: _id),
            const SizedBox(height: 14),
            AppField(
                label: 'Password',
                hint: 'Password',
                icon: Icons.lock_outline_rounded,
                password: true,
                controller: _pw),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () => push(context, const ForgotPasswordScreen()),
                child: Text('Forgot password?',
                    style: ts(12, w: FontWeight.w600, color: C.link)),
              ),
            ),
            const SizedBox(height: 18),
            _loading
                ? const Center(child: CircularProgressIndicator())
                : PrimaryButton('Login', onTap: _login),
            const SizedBox(height: 14),
            Center(child: Text('or', style: ts(12, color: C.sub))),
            const SizedBox(height: 14),
            OutlineBtn('Continue as Guest', onTap: () => goHome(context)),
            const SizedBox(height: 60),
            Center(
              child: GestureDetector(
                onTap: () => push(context, const SignUpScreen()),
                child: Text.rich(TextSpan(
                    text: 'New to CUI Smart Transport? ',
                    style: ts(12, color: C.sub),
                    children: [
                      TextSpan(
                          text: 'Create account',
                          style: ts(12, w: FontWeight.w700, color: C.link))
                    ])),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}