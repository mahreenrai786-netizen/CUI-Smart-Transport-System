import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 20 -------------------------------------------------------- Edit profile
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _name = TextEditingController(text: Store.name.value);
  final _mail = TextEditingController(text: 'mehreen@cuisahiwal.edu.pk');
  final _phone = TextEditingController(text: '+92 300 1234567');
  String _sem = '5th Semester';

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Edit Profile',
      bottom: PrimaryButton('Save changes', onTap: () {
        if (_name.text.trim().isEmpty) {
          snack(context, 'Name cannot be empty');
          return;
        }
        Store.name.value = _name.text.trim();
        snack(context, 'Profile updated');
        Navigator.of(context).maybePop();
      }),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Center(
          child: GestureDetector(
            onTap: () => snack(context, 'Photo picker not available in demo'),
            child: Column(children: [
              Stack(clipBehavior: Clip.none, children: [
                Container(
                  width: 82,
                  height: 82,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: [C.primaryLight, C.primary])),
                  child: ValueListenableBuilder<String>(
                    valueListenable: Store.name,
                    builder: (_, __, ___) => Text(Store.initials,
                        style: ts(26, w: FontWeight.w700, color: Colors.white)),
                  ),
                ),
                Positioned(
                  right: -2,
                  bottom: -2,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                        color: C.card,
                        shape: BoxShape.circle,
                        border: Border.all(color: C.border)),
                    child: Icon(Icons.photo_camera_outlined, size: 14, color: C.link),
                  ),
                ),
              ]),
              const SizedBox(height: 8),
              Text('Change photo', style: ts(11.5, w: FontWeight.w600, color: C.link)),
            ]),
          ),
        ),
        const SizedBox(height: 18),
        AppField(
            label: 'Full name',
            hint: 'Full name',
            icon: Icons.person_outline_rounded,
            controller: _name),
        const SizedBox(height: 12),
        AppField(
            label: 'Registration No',
            hint: 'FA24-BSE-108',
            icon: Icons.description_outlined,
            enabled: false,
            controller: TextEditingController(text: 'FA24-BSE-108')),
        const SizedBox(height: 12),
        AppField(
            label: 'Campus email',
            hint: 'Campus email',
            icon: Icons.mail_outline_rounded,
            controller: _mail),
        const SizedBox(height: 12),
        AppField(
            label: 'Phone number',
            hint: 'Phone number',
            icon: Icons.phone_outlined,
            keyboard: TextInputType.phone,
            controller: _phone),
        const SizedBox(height: 12),
        PickerField(
          label: 'Semester',
          value: _sem,
          icon: Icons.groups_outlined,
          options: [for (int i = 1; i <= 8; i++) '${i}${i == 1 ? 'st' : i == 2 ? 'nd' : i == 3 ? 'rd' : 'th'} Semester'],
          onChanged: (v) => setState(() => _sem = v),
        ),
      ]),
    );
  }
}
