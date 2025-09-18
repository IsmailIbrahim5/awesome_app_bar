  class MyPainter extends CustomPainter {
    @override
    void paint(Canvas canvas, Size size) {
      Paint paint = Paint();
      Path path = Path();
  

      // Path number 1
  

      paint.color = Color(0xff4F67F9);
      path = Path();
      path.lineTo(size.width, size.height * 0.32);
      path.cubicTo(size.width, size.height * 0.69, size.width * 0.54, size.height * 0.98, size.width * 0.52, size.height);
      path.cubicTo(size.width * 0.51, size.height, size.width * 0.51, size.height, size.width / 2, size.height);
      path.cubicTo(size.width * 0.49, size.height, size.width * 0.49, size.height, size.width * 0.48, size.height);
      path.cubicTo(size.width * 0.46, size.height * 0.98, 0, size.height * 0.69, 0, size.height * 0.32);
      path.cubicTo(0, size.height * 0.24, size.width * 0.03, size.height * 0.16, size.width * 0.08, size.height * 0.09);
      path.cubicTo(size.width * 0.13, size.height * 0.03, size.width / 5, 0, size.width * 0.28, 0);
      path.cubicTo(size.width * 0.37, 0, size.width * 0.4, size.height * 0.05, size.width / 2, size.height * 0.05);
      path.cubicTo(size.width * 0.6, size.height * 0.05, size.width * 0.63, 0, size.width * 0.72, 0);
      path.cubicTo(size.width * 0.8, 0, size.width * 0.87, size.height * 0.03, size.width * 0.92, size.height * 0.09);
      path.cubicTo(size.width * 0.97, size.height * 0.16, size.width, size.height * 0.24, size.width, size.height * 0.32);
      path.cubicTo(size.width, size.height * 0.32, size.width, size.height * 0.32, size.width, size.height * 0.32);
      canvas.drawPath(path, paint);
    }
    @override
    bool shouldRepaint(CustomPainter oldDelegate) {
      return true;
    }
  }
