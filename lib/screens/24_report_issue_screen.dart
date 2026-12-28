import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets.dart';
import 'screens.dart';

// 24 --------------------------------------------------------- Report issue
class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});
  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  int _type = 0;
  String _route = 'R-01 · Campus to City';
  final _desc = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Report an Issue',
      bottom: PrimaryButton('Submit report', icon: Icons.send_outlined, onTap: () {
        if (_desc.text.trim().isEmpty) {
          snack(context, 'Please describe the problem');
          return;
        }
        snack(context, 'Report submitted. Thank you!');
        Navigator.of(context).maybePop();
      }),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Issue type', style: ts(12, w: FontWeight.w500, color: C.sub)),
        const SizedBox(height: 8),
        ChipRow(const ['Bus delay', 'Bus condition', 'Driver', 'App problem', 'Other'],
            _type, (i) => setState(() => _type = i)),
        const SizedBox(height: 16),
        PickerField(
          label: 'Route',
          value: _route,
          icon: Icons.directions_bus_outlined,
          options: [for (final r in routes) '${r.code} · Campus to ${r.to}'],
          onChanged: (v) => setState(() => _route = v),
        ),
        const SizedBox(height: 16),
        AppField(
            label: 'Describe the problem',
            hint: 'Tell us what happened...',
            maxLines: 5,
            controller: _desc),
        const SizedBox(height: 16),
        Text('Attach photo (optional)', style: ts(12, w: FontWeight.w500, color: C.sub)),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => snack(context, 'Photo picker not available in demo'),
          child: Container(
            height: 92,
            width: double.infinity,
            decoration: BoxDecoration(
              color: C.card,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: C.border),
            ),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.photo_camera_outlined, color: C.link),
              const SizedBox(height: 6),
              Text('Tap to add a photo', style: ts(11.5, w: FontWeight.w600, color: C.link)),
            ]),
          ),
        ),
      ]),
    );
  }
}
