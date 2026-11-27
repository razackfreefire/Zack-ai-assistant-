
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme.dart';

/// TEMPORARY pearl. Final look and animation wait for the reference
/// that the creator will provide. Do not treat this as the final design.
class PearlOrb extends StatefulWidget {
  final double size;
  const PearlOrb({super.key, this.size = 150});

  @override
  State<PearlOrb> createState() => _PearlOrbState();
}

class _PearlOrbState extends State<PearlOrb>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 16),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => CustomPaint(
        size: Size.square(widget.size),
        painter: _PearlPainter(_c.value),
      ),
    );
  }
}

class _PearlPainter extends CustomPainter {
  final double t;
  _PearlPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2;
    final center = Offset(r, r);
    final body = r * 0.88;

    // Soft outer glow
    canvas.drawCircle(
      center,
      body,
      Paint()
        ..color = alpha(ZColors.purple, 0.35)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.3),
    );

    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: body)),
    );

    // Dark base
    canvas.drawCircle(
      center,
      body,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFF1B2358), Color(0xFF080C26)],
        ).createShader(Rect.fromCircle(center: center, radius: body)),
    );

    // Slowly moving colour liquid
    const colors = [ZColors.gold, ZColors.blue, ZColors.purple, ZColors.cyan];
    for (var i = 0; i < colors.length; i++) {
      final a = 2 * math.pi * (t + i / colors.length);
      final pos = center + Offset(math.cos(a), math.sin(a)) * (body * 0.38);
      final blobR = body * 0.7;
      canvas.drawCircle(
        pos,
        blobR,
        Paint()
          ..blendMode = BlendMode.plus
          ..shader = RadialGradient(
            colors: [alpha(colors[i], 0.55), alpha(colors[i], 0)],
          ).createShader(Rect.fromCircle(center: pos, radius: blobR)),
      );
    }
    canvas.restore();

    // Glass highlight (top left)
    final hl = Rect.fromCenter(
      center: center + Offset(-body * 0.35, -body * 0.45),
      width: body * 0.7,
      height: body * 0.35,
    );
    canvas.drawOval(
      hl,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [alpha(Colors.white, 0.45), alpha(Colors.white, 0)],
        ).createShader(hl),
    );
  }

  @override
  bool shouldRepaint(covariant _PearlPainter old) => old.t != t;
}
