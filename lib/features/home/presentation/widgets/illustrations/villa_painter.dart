import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

/// فيلا مودرن ليلية مرسومة نيتف. القياس المرجعي 1200x800 وبيتمدد حسب المساحة.
class VillaIllustration extends StatelessWidget {
  const VillaIllustration({super.key});

  @override
  Widget build(BuildContext context) => AspectRatio(
        aspectRatio: 3 / 2,
        child: RepaintBoundary(child: CustomPaint(painter: VillaPainter())),
      );
}

class VillaPainter extends CustomPainter {
  static const _w = 1200.0, _h = 800.0;
  static const _wall = [Color(0xFFF2F0EB), Color(0xFFBEB8B0)];
  static const _side = [Color(0xFF9C9690), Color(0xFF6E6A64)];
  static const _glass = [Color(0xFFFFE7A3), Color(0xFFE9B84A), AppColors.goldDark];
  static const _wood = Color(0xFF6B4A25), _leaf = Color(0xFF1F2A1A), _trunk = Color(0xFF3A2C1A);

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width / _w, size.height / _h);
    canvas
      ..translate((size.width - _w * s) / 2, (size.height - _h * s) / 2)
      ..scale(s);

    _sky(canvas);
    _landscape(canvas);
    _house(canvas);
    _pool(canvas);
    _palm(canvas, const Offset(110, 600), const Offset(130, 380), -20);
    _palm(canvas, const Offset(1080, 600), const Offset(1070, 410), 15);
    for (final e in const [(230.0, 40.0, 18.0), (760.0, 45.0, 20.0), (990.0, 35.0, 15.0)]) {
      canvas.drawOval(Rect.fromCenter(center: Offset(e.$1, 600), width: e.$2 * 2, height: e.$3 * 2),
          Paint()..color = const Color(0xFF1A2316));
    }
  }

  // ---------- helpers ----------
  Paint _grad(Rect r, List<Color> c, {bool horizontal = false}) => Paint()
    ..shader = LinearGradient(
      begin: horizontal ? Alignment.centerLeft : Alignment.topCenter,
      end: horizontal ? Alignment.centerRight : Alignment.bottomCenter,
      colors: c,
    ).createShader(r);

  Path _poly(List<double> p) {
    final path = Path()..moveTo(p[0], p[1]);
    for (var i = 2; i < p.length; i += 2) {
      path.lineTo(p[i], p[i + 1]);
    }
    return path..close();
  }

  Paint _blur(Color c, double sigma) =>
      Paint()..color = c..maskFilter = MaskFilter.blur(BlurStyle.normal, sigma);

  void _glassPane(Canvas c, Rect r, List<double> mullionsX, {double opacity = 1}) {
    c.drawRect(r, _grad(r, _glass.map((e) => e.withValues(alpha: opacity)).toList()));
    c.drawRect(r, Paint()..color = Colors.white.withValues(alpha: .08));
    final m = Paint()..color = AppColors.navySurface2..strokeWidth = 4;
    for (final x in mullionsX) {
      c.drawLine(Offset(x, r.top), Offset(x, r.bottom), m);
    }
  }

  // ---------- layers ----------
  void _sky(Canvas c) {
    const full = Rect.fromLTWH(0, 0, _w, _h);
    c.drawRect(full, _grad(full, const [Color(0xFF0A0A0C), Color(0xFF1A1712), Color(0xFF2A2318)]));
    const moon = Offset(980, 140);
    c.drawCircle(moon, 160, Paint()
      ..shader = RadialGradient(colors: [
        AppColors.goldLight.withValues(alpha: .9),
        AppColors.gold.withValues(alpha: .25),
        AppColors.gold.withValues(alpha: 0),
      ], stops: const [0, .3, 1]).createShader(Rect.fromCircle(center: moon, radius: 160)));
    c.drawCircle(moon, 38, Paint()..color = AppColors.textPrimary.withValues(alpha: .9));

    final star = Paint()..color = AppColors.textPrimary.withValues(alpha: .6);
    for (final p in const [(120, 80), (260, 150), (420, 60), (640, 110), (760, 50), (850, 220), (1120, 260), (560, 200), (330, 240)]) {
      c.drawCircle(Offset(p.$1.toDouble(), p.$2.toDouble()), 1.3, star);
    }
  }

  void _landscape(Canvas c) {
    c.drawPath(
      Path()
        ..moveTo(0, 520)
        ..quadraticBezierTo(200, 440, 420, 500)
        ..quadraticBezierTo(640, 560, 860, 480)
        ..quadraticBezierTo(1030, 420, 1200, 470)
        ..lineTo(_w, _h)
        ..lineTo(0, _h)
        ..close(),
      Paint()..color = const Color(0xFF17150F),
    );
    const g = Rect.fromLTWH(0, 600, _w, 200);
    c.drawRect(g, _grad(g, const [AppColors.navySurface2, AppColors.navy]));
    c.drawOval(Rect.fromCenter(center: const Offset(600, 520), width: 840, height: 240),
        _blur(AppColors.gold.withValues(alpha: .12), 30));
  }

  void _house(Canvas c) {
    // الطابق الأرضي
    const ground = Rect.fromLTWH(240, 430, 560, 170);
    c.drawRect(ground, _grad(ground, _wall));
    c.drawPath(_poly([800, 430, 900, 470, 900, 600, 800, 600]),
        _grad(const Rect.fromLTWH(800, 430, 100, 170), _side, horizontal: true));
    _glassPane(c, const Rect.fromLTWH(300, 460, 380, 140), [395, 490, 585]);
    final furniture = Paint()..color = const Color(0xFF7A5A1A).withValues(alpha: .55);
    c
      ..drawRRect(RRect.fromLTRBR(320, 555, 380, 580, const Radius.circular(6)), furniture)
      ..drawRect(const Rect.fromLTWH(510, 540, 8, 60), furniture)
      ..drawCircle(const Offset(514, 530), 18, furniture)
      ..drawRRect(RRect.fromLTRBR(600, 560, 670, 580, const Radius.circular(5)), furniture);

    // الطابق العلوي البارز
    const upper = Rect.fromLTWH(180, 300, 520, 130);
    c.drawRect(upper, _grad(upper, _wall));
    c.drawPath(_poly([700, 300, 780, 330, 780, 430, 700, 430]),
        _grad(const Rect.fromLTWH(700, 300, 80, 130), _side, horizontal: true));
    c.drawRect(const Rect.fromLTWH(180, 428, 600, 10), Paint()..color = AppColors.navy.withValues(alpha: .5));
    _glassPane(c, const Rect.fromLTWH(230, 325, 300, 80), [330, 430]);
    final wood = Paint()..color = _wood;
    for (var x = 560.0; x <= 660; x += 20) {
      c.drawRect(Rect.fromLTWH(x, 320, 10, 90), wood);
    }

    // السقف + الخط الذهبي + درابزين زجاج
    c
      ..drawRect(const Rect.fromLTWH(160, 288, 640, 14), Paint()..color = AppColors.navySurface2)
      ..drawRect(const Rect.fromLTWH(160, 300, 640, 3), Paint()..color = AppColors.gold)
      ..drawRect(const Rect.fromLTWH(160, 268, 640, 20), Paint()..color = AppColors.textPrimary.withValues(alpha: .12))
      ..drawRect(const Rect.fromLTWH(160, 268, 640, 20),
          Paint()..style = PaintingStyle.stroke..color = AppColors.gold.withValues(alpha: .5));

    // الكتلة الجانبية
    c
      ..drawRect(const Rect.fromLTWH(820, 360, 140, 240), Paint()..color = AppColors.navySurface)
      ..drawRect(const Rect.fromLTWH(815, 350, 150, 10), Paint()..color = AppColors.navySurface2);
    _glassPane(c, const Rect.fromLTWH(845, 390, 90, 180), const [], opacity: .85);

    // إنارة الجدار
    for (final x in const [270.0, 770.0]) {
      c
        ..drawCircle(Offset(x, 480), 4, Paint()..color = AppColors.goldLight)
        ..drawOval(Rect.fromCenter(center: Offset(x, 510), width: 20, height: 70),
            _blur(AppColors.goldLight.withValues(alpha: .35), 6));
    }
  }

  void _pool(Canvas c) {
    c.drawPath(_poly([140, 600, 1060, 600, 1120, 650, 80, 650]), Paint()..color = const Color(0xFF3A3024));
    final water = _poly([220, 650, 980, 650, 1040, 720, 160, 720]);
    c.drawPath(water, _grad(const Rect.fromLTWH(160, 650, 880, 70), const [Color(0xFF2B6F7A), Color(0xFF0D2C33)]));

    c.save();
    c.clipPath(water);
    c.drawRect(const Rect.fromLTWH(320, 655, 360, 40), _blur(_glass[1].withValues(alpha: .45), 6));
    final ripple = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = AppColors.textPrimary.withValues(alpha: .25);
    for (final y in const [(260.0, 680.0), (560.0, 700.0)]) {
      final p = Path()..moveTo(y.$1, y.$2);
      for (var i = 0; i < 3; i++) {
        final x = y.$1 + i * 80;
        p.quadraticBezierTo(x + 40, y.$2 - 6, x + 80, y.$2);
      }
      c.drawPath(p, ripple);
    }
    c.restore();

    c.drawPath(_poly([160, 720, 1040, 720, 1060, 730, 140, 730]),
        Paint()..color = AppColors.gold.withValues(alpha: .5));
  }

  void _palm(Canvas c, Offset base, Offset top, double bend) {
    c.drawPath(
      Path()
        ..moveTo(base.dx, base.dy)
        ..quadraticBezierTo(base.dx + bend, (base.dy + top.dy) / 2, top.dx, top.dy),
      Paint()..color = _trunk..strokeWidth = 10..style = PaintingStyle.stroke..strokeCap = StrokeCap.round,
    );
    final leaf = Paint()..color = _leaf;
    for (final (dx, dy, cx, cy) in const [
      (-110.0, 40.0, -70.0, -10.0), (120.0, 20.0, 70.0, -20.0), (-90.0, -70.0, -30.0, -60.0),
      (100.0, -60.0, 30.0, -60.0), (10.0, -90.0, 0.0, -60.0),
    ]) {
      final tip = top.translate(dx, dy);
      c.drawPath(
        Path()
          ..moveTo(top.dx, top.dy)
          ..quadraticBezierTo(top.dx + cx, top.dy + cy, tip.dx, tip.dy)
          ..quadraticBezierTo(top.dx + cx * .4, top.dy + cy * .2 + dy * .3, top.dx, top.dy),
        leaf,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
