import 'package:flutter/material.dart';

/// The nearly empty drop of the app icon, without its background: the outline
/// takes the colour of the theme.
class AppLogo extends StatelessWidget {
  final double height;

  const AppLogo({super.key, this.height = 44});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(
        height * _DropPainter.bounds.width / _DropPainter.bounds.height,
        height,
      ),
      painter: _DropPainter(Theme.of(context).colorScheme.primary),
    );
  }
}

/// Same shapes as android/app/src/main/res/drawable/ic_launcher_foreground.xml.
class _DropPainter extends CustomPainter {
  /// Of the drop with its outline, in the 100 x 100 drawing.
  static const bounds = Rect.fromLTRB(24, 17, 76, 86);

  static const _liquidColor = Color(0xFFFFB52E);

  final Color color;

  const _DropPainter(this.color);

  static Path _drop({
    required double top,
    required double left,
    required double shoulder,
    required double centerY,
  }) =>
      Path()
        ..moveTo(50, top)
        ..cubicTo(50, top, left, shoulder, left, centerY)
        ..arcToPoint(
          Offset(100 - left, centerY),
          radius: Radius.circular(50 - left),
          clockwise: false,
        )
        ..cubicTo(100 - left, shoulder, 50, top, 50, top)
        ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final liquid = Path()
      ..moveTo(30, 65)
      ..quadraticBezierTo(40, 60.5, 50, 65)
      ..quadraticBezierTo(60, 69.5, 70, 65)
      ..lineTo(70, 80)
      ..lineTo(30, 80)
      ..close();

    canvas
      ..save()
      ..scale(size.height / bounds.height)
      ..translate(-bounds.left, -bounds.top)
      ..drawPath(
        _drop(top: 21, left: 28, shoulder: 47, centerY: 60),
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 7
          ..strokeJoin = StrokeJoin.round,
      )
      ..clipPath(_drop(top: 32, left: 34.5, shoulder: 51.5, centerY: 60.5))
      ..drawPath(liquid, Paint()..color = _liquidColor)
      ..restore();
  }

  @override
  bool shouldRepaint(_DropPainter oldDelegate) => oldDelegate.color != color;
}
