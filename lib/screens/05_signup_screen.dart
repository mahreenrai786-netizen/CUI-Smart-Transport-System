import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 5 ------------------------------------------------------------ Sign up
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _name = TextEditingController();
  final _reg = TextEditingController();
  final _mail = TextEditingController();
  final _pw = TextEditingController();
  final _pw2 = TextEditingController();
  bool _agree = true;
  bool _loading = false;

  @override
  void dispose() {
    _name.dispose();
    _reg.dispose();
    _mail.dispose();
    _pw.dispose();
    _pw2.dispose();
    super.dispose();
  }

  // Login screen wali conversion bilkul same honi chahiye
  String _toEmail(String input) {
    final v = input.trim().toLowerCase();
    return v.contains('@') ? v : '$v@cuitransport.app';
  }

  Future<void> _create() async {
    if (_name.text.trim().isEmpty ||
        _reg.text.trim().isEmpty ||
        _mail.text.trim().isEmpty) {
      snack(context, 'Please fill in all fields');
      return;
    } else if (_pw.text.length < 8) {
      snack(context, 'Password must be at least 8 characters');
      return;
    } else if (_pw.text != _pw2.text) {
      snack(context, 'Passwords do not match');
      return;
    } else if (!_agree) {
      snack(context, 'Please accept the Terms of Use');
      return;
    }

    setState(() => _loading = true);
    try {
      final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _toEmail(_reg.text),
        password: _pw.text,
      );
      final name = _name.text.trim();
      await cred.user?.updateDisplayName(name);

      // Firestore mein profile save (alag try, taake auth na ruke)
      try {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(cred.user!.uid)
            .set({
          'name': name,
          'regNo': _reg.text.trim().toUpperCase(),
          'campusEmail': _mail.text.trim().toLowerCase(),
          'role': 'student',
          'createdAt': FieldValue.serverTimestamp(),
        });
      } catch (_) {
        if (mounted) snack(context, 'Account created, but profile not saved');
      }

      Store.name.value = name;
      if (!mounted) return;
      goHome(context);
    } on FirebaseAuthException catch (e) {
      String msg;
      switch (e.code) {
        case 'email-already-in-use':
          msg = 'This registration no is already registered';
          break;
        case 'invalid-email':
          msg = 'Invalid registration no';
          break;
        case 'weak-password':
          msg = 'Password is too weak';
          break;
        case 'network-request-failed':
          msg = 'No internet connection';
          break;
        default:
          msg = 'Signup failed: ${e.message}';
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
    return AppPage(
      padding: const EdgeInsets.fromLTRB(22, 8, 22, 24),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 4),
        Text('Create account', style: ts(24, w: FontWeight.w700)),
        const SizedBox(height: 4),
        Text('It only takes a minute.', style: ts(12.5, color: C.sub)),
        const SizedBox(height: 18),
        AppField(
            label: 'Full name',
            hint: 'Mehreen Fatima',
            icon: Icons.person_outline_rounded,
            controller: _name),
        const SizedBox(height: 12),
        AppField(
            label: 'Registration No',
            hint: 'FA24-BSE-108',
            icon: Icons.description_outlined,
            controller: _reg),
        const SizedBox(height: 12),
        AppField(
            label: 'Campus email',
            hint: 'name@cuisahiwal.edu.pk',
            icon: Icons.mail_outline_rounded,
            keyboard: TextInputType.emailAddress,
            controller: _mail),
        const SizedBox(height: 12),
        AppField(
            label: 'Password',
            hint: 'Min. 8 characters',
            icon: Icons.lock_outline_rounded,
            password: true,
            controller: _pw),
        const SizedBox(height: 12),
        AppField(
            label: 'Confirm password',
            hint: 'Re-enter password',
            icon: Icons.lock_outline_rounded,
            password: true,
            controller: _pw2),
        const SizedBox(height: 12),
        Row(children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Checkbox(
                value: _agree,
                activeColor: C.primary,
                onChanged: (v) => setState(() => _agree = v ?? false)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text.rich(TextSpan(
                text: 'I agree to the ',
                style: ts(11.5, color: C.sub),
                children: [
                  TextSpan(
                      text: 'Terms of Use',
                      style: ts(11.5, w: FontWeight.w700, color: C.link)),
                  const TextSpan(text: ' and '),
                  TextSpan(
                      text: 'Privacy Policy',
                      style: ts(11.5, w: FontWeight.w700, color: C.link)),
                ])),
          ),
        ]),
        const SizedBox(height: 18),
        _loading
            ? const Center(child: CircularProgressIndicator())
            : PrimaryButton('Create account', onTap: _create),
        const SizedBox(height: 14),
        Center(
          child: GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            child: Text.rich(TextSpan(
                text: 'Already have an account? ',
                style: ts(12, color: C.sub),
                children: [
                  TextSpan(text: 'Login', style: ts(12, w: FontWeight.w700, color: C.link))
                ])),
          ),
        ),
      ]),
    );
  }
}