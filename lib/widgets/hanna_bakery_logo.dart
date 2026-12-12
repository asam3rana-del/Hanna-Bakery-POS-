import 'package:flutter/material.dart';

/// Hanna Software Series — Bakery ka HD logo (app icon jaisa): gehra cocoa-plum chokor (radial chamak),
/// cream "H" ke do sutoon, beech mein 2 manzila mulberry cake, cream frosting aur mom batti.
/// Asal design: app_icon/hanna_bakery_icon.svg (512 x 512) — yahan usi naap se CustomPaint.
class HannaBakeryLogo extends StatelessWidget {
  const HannaBakeryLogo({super.key, this.size = 64, this.glow = false});

  final double size;

  /// Berry chamak (hero / license / about par).
  final bool glow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.22),
        boxShadow: [
          if (glow) BoxShadow(color: const Color(0xFFF29AC6).withValues(alpha: 0.35), blurRadius: size * 0.4),
          BoxShadow(color: Colors.black.withValues(alpha: 0.28), blurRadius: size * 0.12, offset: Offset(0, size * 0.04)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.22),
        child: CustomPaint(size: Size.square(size), painter: const _LogoPainter()),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  const _LogoPainter();

  static const _frosting = Color(0xFFFFF3EE);

  Paint _vgrad(Rect r, Color top, Color bottom) => Paint()
    ..isAntiAlias = true
    ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [top, bottom]).createShader(r);

  /// SVG ke `feDropShadow` jaisa halka saya (neeche 6, blur 7).
  void _shadow(Canvas canvas, RRect r) {
    canvas.drawRRect(
      r.shift(const Offset(0, 6)),
      Paint()
        ..isAntiAlias = true
        ..color = Colors.black.withValues(alpha: 0.45)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 512, size.height / 512);
    const full = Rect.fromLTWH(0, 0, 512, 512);

    // Background: radial cocoa-plum
    canvas.drawRect(
      full,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.36, -0.56),
          radius: 0.95,
          colors: [Color(0xFF5C2A40), Color(0xFF2A141C), Color(0xFF150A0E)],
          stops: [0, 0.55, 1],
        ).createShader(full),
    );
    // Cake ke peeche halki berry chamak
    const glowRect = Rect.fromLTWH(138, 132, 236, 236);
    canvas.drawCircle(
      const Offset(256, 250),
      118,
      Paint()
        ..shader = RadialGradient(colors: [
          const Color(0xFFF29AC6).withValues(alpha: 0.38),
          const Color(0xFFF29AC6).withValues(alpha: 0),
        ]).createShader(glowRect),
    );

    // "H" ke do sutoon
    final left = RRect.fromRectAndRadius(const Rect.fromLTWH(128, 112, 64, 288), const Radius.circular(32));
    final right = RRect.fromRectAndRadius(const Rect.fromLTWH(320, 112, 64, 288), const Radius.circular(32));
    _shadow(canvas, left);
    _shadow(canvas, right);
    canvas.drawRRect(left, _vgrad(left.outerRect, const Color(0xFFFFFAF6), const Color(0xFFEFD9D4)));
    canvas.drawRRect(right, _vgrad(right.outerRect, const Color(0xFFFFFAF6), const Color(0xFFEFD9D4)));

    // Cake: upar / neeche wali manzil
    final top = RRect.fromRectAndRadius(const Rect.fromLTWH(220, 214, 72, 46), const Radius.circular(12));
    final bottom = RRect.fromRectAndRadius(const Rect.fromLTWH(200, 266, 112, 60), const Radius.circular(14));
    final candle = RRect.fromRectAndRadius(const Rect.fromLTWH(250, 176, 12, 36), const Radius.circular(6));
    _shadow(canvas, bottom);
    _shadow(canvas, top);

    // Mom batti (dhaariyon wali)
    canvas.drawRRect(candle, Paint()..color = const Color(0xFFFFF6F1));
    final stripe = Paint()..color = const Color(0xFFE58AB8);
    canvas.drawRect(const Rect.fromLTWH(250, 186, 12, 5), stripe);
    canvas.drawRect(const Rect.fromLTWH(250, 198, 12, 5), stripe);

    // Lau
    final flame = Path()
      ..moveTo(256, 140)
      ..cubicTo(268, 154, 270, 164, 264, 172)
      ..cubicTo(260, 177, 252, 177, 248, 172)
      ..cubicTo(242, 164, 244, 154, 256, 140)
      ..close();
    canvas.drawPath(flame, _vgrad(const Rect.fromLTWH(242, 140, 28, 37), const Color(0xFFFFE9D2), const Color(0xFFFF9B7E)));

    canvas.drawRRect(top, _vgrad(top.outerRect, const Color(0xFFF9BEDA), const Color(0xFFDE77AC)));
    canvas.drawRRect(bottom, _vgrad(bottom.outerRect, const Color(0xFFF29AC6), const Color(0xFFB8467F)));

    // Cream frosting
    final cream = Paint()
      ..isAntiAlias = true
      ..color = _frosting
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(
      Path()
        ..moveTo(222, 228)
        ..quadraticBezierTo(232, 238, 242, 228)
        ..quadraticBezierTo(252, 238, 262, 228)
        ..quadraticBezierTo(272, 238, 282, 228)
        ..quadraticBezierTo(288, 234, 290, 230),
      cream..strokeWidth = 6,
    );
    canvas.drawPath(
      Path()
        ..moveTo(202, 284)
        ..quadraticBezierTo(214, 296, 228, 284)
        ..quadraticBezierTo(242, 296, 256, 284)
        ..quadraticBezierTo(270, 296, 284, 284)
        ..quadraticBezierTo(298, 296, 310, 284),
      cream..strokeWidth = 7,
    );
    // Halki chamak
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(210, 272, 40, 6), const Radius.circular(3)),
      Paint()..color = Colors.white.withValues(alpha: 0.28),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LogoPainter old) => false;
}
