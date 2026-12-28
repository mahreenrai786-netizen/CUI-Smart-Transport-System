import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'theme.dart';

void push(BuildContext c, Widget w) =>
    Navigator.of(c).push(MaterialPageRoute(builder: (_) => w));

void snack(BuildContext c, String m) {
  ScaffoldMessenger.of(c)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(m, style: ts(13, color: Colors.white)),
      behavior: SnackBarBehavior.floating,
      backgroundColor: C.navy,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
}

// ---------------------------------------------------------------- basics
class AppLogo extends StatelessWidget {
  final double size;
  final bool onDark;
  const AppLogo({super.key, this.size = 84, this.onDark = true});
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: onDark ? Colors.white : C.primary,
          borderRadius: BorderRadius.circular(size * .28),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(.18),
                blurRadius: 20,
                offset: const Offset(0, 8))
          ],
        ),
        child: Icon(Icons.directions_bus_rounded,
            size: size * .52, color: onDark ? C.primary : Colors.white),
      );
}

class Box extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final double radius;
  final Color? color;
  final Color? borderColor;
  final VoidCallback? onTap;
  final bool shadow;
  const Box({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.radius = 16,
    this.color,
    this.borderColor,
    this.onTap,
    this.shadow = true,
  });

  @override
  Widget build(BuildContext context) {
    final inner = Padding(padding: padding, child: child);
    return Container(
      decoration: BoxDecoration(
        color: color ?? C.card,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor ?? C.border),
        boxShadow: shadow
            ? [
                BoxShadow(
                    color: C.primary.withOpacity(.07),
                    blurRadius: 14,
                    offset: const Offset(0, 5))
              ]
            : null,
      ),
      child: onTap == null
          ? inner
          : Material(
              color: Colors.transparent,
              child: InkWell(
                  borderRadius: BorderRadius.circular(radius),
                  onTap: onTap,
                  child: inner)),
    );
  }
}

class IconTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  const IconTile(this.icon, {super.key, this.color = C.primary, this.size = 36});
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
            color: C.tintOf(color), borderRadius: BorderRadius.circular(size * .3)),
        child: Icon(icon, size: size * .5, color: color),
      );
}

class RouteBadge extends StatelessWidget {
  final String code;
  final Color color;
  final double size;
  const RouteBadge(this.code, this.color, {super.key, this.size = 40});
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: C.tintOf(color), borderRadius: BorderRadius.circular(size * .3)),
        child: Text(code, style: ts(size * .27, w: FontWeight.w700, color: color)),
      );
}

class Pill extends StatelessWidget {
  final String text;
  final Color color;
  const Pill(this.text, this.color, {super.key});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
            color: C.tintOf(color), borderRadius: BorderRadius.circular(20)),
        child: Text(text, style: ts(10.5, w: FontWeight.w600, color: color)),
      );
}

class StatusPill extends StatelessWidget {
  final String status;
  const StatusPill(this.status, {super.key});
  @override
  Widget build(BuildContext context) {
    Color c;
    final s = status.toLowerCase();
    if (s.startsWith('delayed')) {
      c = C.orange;
    } else if (s == 'soon' || s == 'departed') {
      c = const Color(0xFF8A94A8);
    } else {
      c = C.green;
    }
    return Pill(status, c);
  }
}

// ---------------------------------------------------------------- buttons
class PrimaryButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool iconAfter;
  final VoidCallback? onTap;
  final Color? color;
  const PrimaryButton(this.label,
      {super.key, this.icon, this.iconAfter = false, this.onTap, this.color});
  @override
  Widget build(BuildContext context) {
    final bg = color ?? C.primary;
    final children = <Widget>[
      if (icon != null && !iconAfter) ...[
        Icon(icon, color: Colors.white, size: 18),
        const SizedBox(width: 8)
      ],
      Text(label, style: ts(14.5, w: FontWeight.w600, color: Colors.white)),
      if (icon != null && iconAfter) ...[
        const SizedBox(width: 8),
        Icon(icon, color: Colors.white, size: 18)
      ],
    ];
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: bg.withOpacity(.32), blurRadius: 16, offset: const Offset(0, 7))
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: children),
        ),
      ),
    );
  }
}

class OutlineBtn extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final Color? color;
  const OutlineBtn(this.label, {super.key, this.icon, this.onTap, this.color});
  @override
  Widget build(BuildContext context) {
    final c = color ?? C.link;
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: C.border),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            if (icon != null) ...[Icon(icon, color: c, size: 18), const SizedBox(width: 8)],
            Text(label, style: ts(14, w: FontWeight.w600, color: c)),
          ]),
        ),
      ),
    );
  }
}

class SquareBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color? iconColor;
  final bool dot;
  final bool glass;
  const SquareBtn(this.icon,
      {super.key, this.onTap, this.iconColor, this.dot = false, this.glass = false});
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Stack(clipBehavior: Clip.none, children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: glass ? Colors.white.withOpacity(.12) : C.card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: glass ? Colors.white24 : C.border),
            ),
            child: Icon(icon, size: 19, color: iconColor ?? (glass ? Colors.white : C.text)),
          ),
          if (dot)
            Positioned(
                right: 9,
                top: 9,
                child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        color: C.red,
                        shape: BoxShape.circle,
                        border: Border.all(color: C.card, width: 1.5)))),
        ]),
      );
}

// ---------------------------------------------------------------- inputs
class AppField extends StatefulWidget {
  final String? label;
  final String hint;
  final IconData? icon;
  final bool password;
  final bool enabled;
  final int maxLines;
  final TextEditingController? controller;
  final TextInputType? keyboard;
  final Widget? trailing;
  final ValueChanged<String>? onChanged;
  const AppField({
    super.key,
    this.label,
    this.hint = '',
    this.icon,
    this.password = false,
    this.enabled = true,
    this.maxLines = 1,
    this.controller,
    this.keyboard,
    this.trailing,
    this.onChanged,
  });
  @override
  State<AppField> createState() => _AppFieldState();
}

class _AppFieldState extends State<AppField> {
  bool _hide = true;
  OutlineInputBorder _b(Color c, [double w = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: c, width: w));

  @override
  Widget build(BuildContext context) {
    Widget? suffix = widget.trailing;
    if (widget.password) {
      suffix = IconButton(
        splashRadius: 18,
        icon: Icon(_hide ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            size: 18, color: C.sub),
        onPressed: () => setState(() => _hide = !_hide),
      );
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (widget.label != null)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(widget.label!, style: ts(12, w: FontWeight.w500, color: C.sub)),
        ),
      TextField(
        controller: widget.controller,
        enabled: widget.enabled,
        obscureText: widget.password && _hide,
        keyboardType: widget.keyboard,
        onChanged: widget.onChanged,
        maxLines: widget.password ? 1 : widget.maxLines,
        style: ts(13.5, w: FontWeight.w500, color: widget.enabled ? C.text : C.sub),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: ts(13, color: C.sub.withOpacity(.65)),
          prefixIcon:
              widget.icon == null ? null : Icon(widget.icon, size: 18, color: C.sub),
          suffixIcon: suffix,
          filled: true,
          fillColor: widget.enabled ? C.card : C.tint,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: _b(C.border),
          enabledBorder: _b(C.border),
          disabledBorder: _b(C.border),
          focusedBorder: _b(C.primary, 1.5),
        ),
      ),
    ]);
  }
}

class PickerField extends StatelessWidget {
  final String? label;
  final String value;
  final IconData? icon;
  final List<String> options;
  final ValueChanged<String> onChanged;
  const PickerField(
      {super.key,
      this.label,
      required this.value,
      this.icon,
      required this.options,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (label != null)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(label!, style: ts(12, w: FontWeight.w500, color: C.sub)),
        ),
      Box(
        radius: 12,
        shadow: false,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        onTap: () => showModalBottomSheet(
          context: context,
          backgroundColor: C.card,
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
          builder: (_) => SafeArea(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const SizedBox(height: 10),
              for (final o in options)
                ListTile(
                  title: Text(o, style: ts(14, w: FontWeight.w500)),
                  trailing: o == value ? Icon(Icons.check, color: C.primary) : null,
                  onTap: () {
                    Navigator.pop(context);
                    onChanged(o);
                  },
                ),
              const SizedBox(height: 10),
            ]),
          ),
        ),
        child: Row(children: [
          if (icon != null) ...[Icon(icon, size: 18, color: C.sub), const SizedBox(width: 10)],
          Expanded(child: Text(value, style: ts(13.5, w: FontWeight.w500))),
          Icon(Icons.keyboard_arrow_down_rounded, color: C.sub),
        ]),
      ),
    ]);
  }
}

class SegTabs extends StatelessWidget {
  final List<String> labels;
  final int index;
  final ValueChanged<int> onChanged;
  const SegTabs(this.labels, this.index, this.onChanged, {super.key});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: C.tint, borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          for (int i = 0; i < labels.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i == index ? C.card : Colors.transparent,
                    borderRadius: BorderRadius.circular(11),
                    boxShadow: i == index
                        ? [BoxShadow(color: Colors.black.withOpacity(.06), blurRadius: 6)]
                        : null,
                  ),
                  child: Text(labels[i],
                      style: ts(12.5,
                          w: FontWeight.w600,
                          color: i == index ? C.link : C.sub)),
                ),
              ),
            ),
        ]),
      );
}

class ChipRow extends StatelessWidget {
  final List<String> labels;
  final int index;
  final ValueChanged<int> onChanged;
  const ChipRow(this.labels, this.index, this.onChanged, {super.key});
  @override
  Widget build(BuildContext context) => Wrap(spacing: 8, runSpacing: 8, children: [
        for (int i = 0; i < labels.length; i++)
          GestureDetector(
            onTap: () => onChanged(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                color: i == index ? C.primary : C.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: i == index ? C.primary : C.border),
              ),
              child: Text(labels[i],
                  style: ts(12.5,
                      w: FontWeight.w600, color: i == index ? Colors.white : C.sub)),
            ),
          ),
      ]);
}

class SectionTitle extends StatelessWidget {
  final String text;
  final String? action;
  final VoidCallback? onAction;
  const SectionTitle(this.text, {super.key, this.action, this.onAction});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10, top: 6),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(text, style: ts(15, w: FontWeight.w700)),
          if (action != null)
            GestureDetector(
                onTap: onAction,
                child: Text(action!, style: ts(12, w: FontWeight.w600, color: C.link))),
        ]),
      );
}

// ---------------------------------------------------------------- page
class AppPage extends StatelessWidget {
  final String? title;
  final Widget body;
  final Widget? trailing;
  final Widget? bottom;
  final bool back;
  final bool scroll;
  final EdgeInsets padding;
  const AppPage({
    super.key,
    this.title,
    required this.body,
    this.trailing,
    this.bottom,
    this.back = true,
    this.scroll = true,
    this.padding = const EdgeInsets.fromLTRB(20, 8, 20, 24),
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bg,
      body: SafeArea(
        child: Column(children: [
          if (title != null || back)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 6),
              child: Row(children: [
                back
                    ? SquareBtn(Icons.arrow_back_rounded,
                        onTap: () => Navigator.of(context).maybePop())
                    : const SizedBox(width: 40),
                Expanded(
                    child: Center(
                        child: Text(title ?? '', style: ts(16, w: FontWeight.w700)))),
                trailing ?? const SizedBox(width: 40),
              ]),
            ),
          Expanded(
            child: scroll
                ? SingleChildScrollView(padding: padding, child: body)
                : Padding(padding: padding, child: body),
          ),
          if (bottom != null)
            Padding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 16), child: bottom),
        ]),
      ),
    );
  }
}

// ---------------------------------------------------------------- fake map
class Mk {
  final double x, y;
  final String kind; // pin, bus, user, dot, label, ring
  final String? label;
  final Color? color;
  const Mk(this.x, this.y, this.kind, {this.label, this.color});
}

class MapView extends StatelessWidget {
  final double? height;
  final double radius;
  final List<Offset>? route;
  final List<Mk> markers;
  const MapView(
      {super.key, this.height, this.radius = 20, this.route, this.markers = const []});

  Widget _marker(Mk m) {
    switch (m.kind) {
      case 'bus':
        return Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: m.color ?? C.primary,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2.5),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(.25), blurRadius: 8)],
          ),
          child: const Icon(Icons.directions_bus_rounded, size: 16, color: Colors.white),
        );
      case 'user':
        return Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(color: C.primary.withOpacity(.18), shape: BoxShape.circle),
          child: Center(
            child: Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                  color: C.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.5)),
            ),
          ),
        );
      case 'dot':
        return Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
              color: m.color ?? C.primary,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2)),
        );
      case 'ring':
        return Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: C.primary.withOpacity(.07),
            border: Border.all(color: C.primary.withOpacity(.25)),
          ),
        );
      case 'label':
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          margin: const EdgeInsets.only(bottom: 4),
          decoration: BoxDecoration(
              color: C.navy, borderRadius: BorderRadius.circular(9)),
          child: Text(m.label ?? '',
              style: ts(10, w: FontWeight.w600, color: Colors.white)),
        );
      default: // pin
        return Icon(Icons.location_on,
            size: 34,
            color: m.color ?? C.primary,
            shadows: [Shadow(color: Colors.black.withOpacity(.25), blurRadius: 6)]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: LayoutBuilder(builder: (context, box) {
          final w = box.maxWidth, h = box.maxHeight;
          return Stack(children: [
            Positioned.fill(
                child: CustomPaint(painter: _MapPainter(route, AppTheme.dark.value))),
            for (final m in markers)
              Positioned(
                left: m.x * w,
                top: m.y * h,
                child: FractionalTranslation(
                  translation: (m.kind == 'pin' || m.kind == 'label')
                      ? const Offset(-.5, -1)
                      : const Offset(-.5, -.5),
                  child: _marker(m),
                ),
              ),
          ]);
        }),
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  final List<Offset>? route;
  final bool dark;
  _MapPainter(this.route, this.dark);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final t = math.min(w, h) * .03;
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h),
        Paint()..color = dark ? const Color(0xFF1B2744) : const Color(0xFFE8EEF8));

    final water = Paint()..color = dark ? const Color(0xFF1F3B6B) : const Color(0xFFCFE1F6);
    canvas.drawOval(
        Rect.fromCenter(center: Offset(w * .97, h * .04), width: w * .5, height: h * .34),
        water);
    canvas.drawOval(
        Rect.fromCenter(center: Offset(w * .02, h * .96), width: w * .42, height: h * .3),
        water);

    final park = Paint()..color = dark ? const Color(0xFF1F3A35) : const Color(0xFFCDE6CD);
    for (final r in const [
      [.04, .14, .18, .16],
      [.60, .60, .20, .14],
      [.27, .68, .14, .12],
      [.72, .10, .14, .12],
      [.05, .50, .12, .12],
    ]) {
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(w * r[0], h * r[1], w * r[2], h * r[3]), const Radius.circular(8)),
          park);
    }

    final road = Paint()
      ..color = dark ? const Color(0xFF2B3C62) : Colors.white
      ..strokeWidth = t
      ..strokeCap = StrokeCap.butt;
    for (final x in const [.24, .46, .70, .90]) {
      canvas.drawLine(Offset(w * x, 0), Offset(w * (x + .02), h), road);
    }
    for (final y in const [.20, .43, .68, .88]) {
      canvas.drawLine(Offset(0, h * y), Offset(w, h * (y - .03)), road);
    }
    canvas.drawLine(Offset(0, h * .62), Offset(w * .6, h), road..strokeWidth = t * .7);

    final rt = route;
    if (rt != null && rt.length > 1) {
      final pts = rt.map((p) => Offset(p.dx * w, p.dy * h)).toList();
      final path = Path()..moveTo(pts.first.dx, pts.first.dy);
      for (int i = 1; i < pts.length - 1; i++) {
        final mid = Offset((pts[i].dx + pts[i + 1].dx) / 2, (pts[i].dy + pts[i + 1].dy) / 2);
        path.quadraticBezierTo(pts[i].dx, pts[i].dy, mid.dx, mid.dy);
      }
      path.lineTo(pts.last.dx, pts.last.dy);
      canvas.drawPath(
          path,
          Paint()
            ..color = C.primary
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4.5
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round);
    }
  }

  @override
  bool shouldRepaint(covariant _MapPainter old) => old.dark != dark || old.route != route;
}
