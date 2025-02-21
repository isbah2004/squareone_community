import 'package:squareone_community/constants/app_exports.dart';

class EnhancedFabricPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint backgroundPaint = Paint()..color = Colors.redAccent;
    canvas.drawRect(
        Rect.fromLTWH(0, 0, size.width, size.height), backgroundPaint);

    // Creating a gradient to give a fabric-like appearance
    final Paint foldPaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.red.shade800, Colors.red.shade400, Colors.red.shade900],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    Path foldPath1 = Path()
      ..moveTo(0, size.height * 0.3)
      ..quadraticBezierTo(size.width * 0.4, size.height * 0.35,
          size.width * 0.7, size.height * 0.25)
      ..quadraticBezierTo(
          size.width * 0.9, size.height * 0.2, size.width, size.height * 0.15)
      ..lineTo(size.width, 0)
      ..lineTo(0, 0)
      ..close();

    canvas.drawPath(foldPath1, foldPaint);

    Path foldPath2 = Path()
      ..moveTo(0, size.height * 0.55)
      ..quadraticBezierTo(size.width * 0.3, size.height * 0.65,
          size.width * 0.6, size.height * 0.5)
      ..quadraticBezierTo(
          size.width * 0.8, size.height * 0.45, size.width, size.height * 0.4)
      ..lineTo(size.width, size.height * 0.2)
      ..quadraticBezierTo(
          size.width * 0.6, size.height * 0.3, 0, size.height * 0.3)
      ..close();

    canvas.drawPath(foldPath2, foldPaint);

    Path foldPath3 = Path()
      ..moveTo(0, size.height * 0.75)
      ..quadraticBezierTo(size.width * 0.4, size.height * 0.85,
          size.width * 0.8, size.height * 0.6)
      ..quadraticBezierTo(
          size.width * 0.9, size.height * 0.55, size.width, size.height * 0.5)
      ..lineTo(size.width, size.height * 0.4)
      ..quadraticBezierTo(
          size.width * 0.5, size.height * 0.55, 0, size.height * 0.55)
      ..close();

    canvas.drawPath(foldPath3, foldPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class FabricBackground extends StatelessWidget {
  const FabricBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomPaint(
        size: Size(double.infinity, double.infinity),
        painter: EnhancedFabricPainter(),
      ),
    );
  }
}
