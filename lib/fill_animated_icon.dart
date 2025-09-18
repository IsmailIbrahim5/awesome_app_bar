
import 'package:flutter/material.dart';

List<Path> icons = [];
List<double> ARs = [];

void initIcons(double iconSize){
  Size size = Size.square(iconSize);

  icons.add(
      Path()..moveTo(size.width * 0.1, size.height * 0.22)
        ..cubicTo(size.width * 0.1, size.height * 0.22, size.width * 0.38, size.height * 0.04, size.width * 0.38, size.height * 0.04)
        ..cubicTo(size.width * 0.45, -0.01, size.width * 0.55, -0.01, size.width * 0.62, size.height * 0.04)
        ..cubicTo(size.width * 0.62, size.height * 0.04, size.width * 0.91, size.height * 0.23, size.width * 0.91, size.height * 0.23)
        ..cubicTo(size.width * 0.97, size.height * 0.27, size.width, size.height / 3, size.width, size.height * 0.4)
        ..cubicTo(size.width, size.height * 0.4, size.width, size.height * 0.84, size.width, size.height * 0.84)
        ..cubicTo(size.width, size.height * 0.93, size.width * 0.93, size.height, size.width * 0.84, size.height)
        ..cubicTo(size.width * 0.84, size.height, size.width * 0.15, size.height, size.width * 0.15, size.height)
        ..cubicTo(size.width * 0.07, size.height, 0, size.height * 0.93, 0, size.height * 0.85)
        ..cubicTo(0, size.height * 0.85, 0, size.height * 0.41, 0, size.height * 0.41)
        ..cubicTo(0, size.height * 0.34, size.width * 0.04, size.height * 0.27, size.width * 0.1, size.height * 0.22)
        ..cubicTo(size.width * 0.1, size.height * 0.22, size.width * 0.1, size.height * 0.22, size.width * 0.1, size.height * 0.22)
  );

  ARs.add(0.9984779299847793);



  icons.add(

      Path()..moveTo(0, size.height * 0.34)
        ..cubicTo(0, size.height * 0.62, size.width / 5, size.height * 0.77, size.width * 0.35, size.height * 0.91)
        ..cubicTo(size.width * 0.4, size.height * 0.96, size.width * 0.45, size.height, size.width / 2, size.height)
        ..cubicTo(size.width * 0.55, size.height, size.width * 0.6, size.height * 0.96, size.width * 0.65, size.height * 0.91)
        ..cubicTo(size.width * 0.8, size.height * 0.77, size.width, size.height * 0.62, size.width, size.height * 0.34)
        ..cubicTo(size.width, size.height * 0.06, size.width * 0.72, -0.14, size.width / 2, size.height * 0.13)
        ..cubicTo(size.width * 0.28, -0.14, 0, size.height * 0.06, 0, size.height * 0.34)
        ..cubicTo(0, size.height * 0.34, 0, size.height * 0.34, 0, size.height * 0.34)
  );

  ARs.add(0.8605697151424288);



  icons.add( Path()..moveTo(size.width / 2, size.height)
      ..cubicTo(size.width * 0.78, size.height, size.width, size.height * 0.78, size.width, size.height / 2)
  ..cubicTo(size.width, size.height * 0.22, size.width * 0.78, 0, size.width / 2, 0)
  ..cubicTo(size.width * 0.22, 0, 0, size.height * 0.22, 0, size.height / 2)
  ..cubicTo(0, size.height * 0.58, size.width * 0.02, size.height * 0.66, size.width * 0.05, size.height * 0.72)
  ..cubicTo(size.width * 0.06, size.height * 0.74, size.width * 0.06, size.height * 0.76, size.width * 0.06, size.height * 0.78)
  ..cubicTo(size.width * 0.06, size.height * 0.78, size.width * 0.03, size.height * 0.89, size.width * 0.03, size.height * 0.89)
  ..cubicTo(size.width * 0.02, size.height * 0.94, size.width * 0.06, size.height * 0.98, size.width * 0.11, size.height * 0.97)
  ..cubicTo(size.width * 0.11, size.height * 0.97, size.width * 0.22, size.height * 0.94, size.width * 0.22, size.height * 0.94)
  ..cubicTo(size.width * 0.24, size.height * 0.94, size.width * 0.26, size.height * 0.94, size.width * 0.28, size.height * 0.95)
  ..cubicTo(size.width * 0.34, size.height * 0.98, size.width * 0.42, size.height, size.width / 2, size.height)
  ..cubicTo(size.width / 2, size.height, size.width / 2, size.height, size.width / 2, size.height));
  ARs.add(0.9691714836223507);

  icons.add(  Path()..moveTo(size.width, size.height * 0.6)
    ..cubicTo(size.width, size.height * 0.6, size.width, size.height * 0.49, size.width, size.height * 0.49)
    ..cubicTo(size.width, size.height * 0.36, size.width, size.height * 0.29, size.width * 0.96, size.height / 4)
    ..cubicTo(size.width * 0.96, size.height / 4, size.width * 0.95, size.height * 0.24, size.width * 0.95, size.height * 0.24)
    ..cubicTo(size.width * 0.91, size.height / 5, size.width * 0.84, size.height / 5, size.width * 0.71, size.height / 5)
    ..cubicTo(size.width * 0.71, size.height / 5, size.width * 0.69, size.height / 5, size.width * 0.69, size.height / 5)
    ..cubicTo(size.width * 0.63, size.height / 5, size.width * 0.6, size.height / 5, size.width * 0.58, size.height * 0.19)
    ..cubicTo(size.width * 0.56, size.height * 0.19, size.width * 0.55, size.height * 0.18, size.width * 0.54, size.height * 0.17)
    ..cubicTo(size.width * 0.51, size.height * 0.16, size.width * 0.49, size.height * 0.14, size.width * 0.45, size.height * 0.1)
    ..cubicTo(size.width * 0.45, size.height * 0.1, size.width * 0.42, size.height * 0.07, size.width * 0.42, size.height * 0.07)
    ..cubicTo(size.width * 0.41, size.height * 0.06, size.width * 0.4, size.height * 0.05, size.width * 0.39, size.height * 0.05)
    ..cubicTo(size.width * 0.36, size.height * 0.02, size.width / 3, 0, size.width * 0.29, 0)
    ..cubicTo(size.width * 0.28, 0, size.width * 0.27, 0, size.width / 4, 0)
    ..cubicTo(size.width / 5, 0, size.width * 0.18, 0, size.width * 0.16, 0)
    ..cubicTo(size.width * 0.08, size.height * 0.02, size.width * 0.02, size.height * 0.08, 0, size.height * 0.16)
    ..cubicTo(0, size.height * 0.18, 0, size.height / 5, 0, size.height / 4)
    ..cubicTo(0, size.height / 4, 0, size.height * 0.6, 0, size.height * 0.6)
    ..cubicTo(0, size.height * 0.79, 0, size.height * 0.88, size.width * 0.06, size.height * 0.94)
    ..cubicTo(size.width * 0.12, size.height, size.width / 5, size.height, size.width * 0.4, size.height)
    ..cubicTo(size.width * 0.4, size.height, size.width * 0.6, size.height, size.width * 0.6, size.height)
    ..cubicTo(size.width * 0.79, size.height, size.width * 0.88, size.height, size.width * 0.94, size.height * 0.94)
    ..cubicTo(size.width, size.height * 0.88, size.width, size.height * 0.79, size.width, size.height * 0.6)
    ..cubicTo(size.width, size.height * 0.6, size.width, size.height * 0.6, size.width, size.height * 0.6)
  );
  ARs.add(0.837890625);



}


class MyClipper extends CustomClipper<Path>{
  Path path;
  MyClipper(this.path);
  @override
  getClip(Size size) {
    return path;
  }
  @override
  bool shouldReclip(covariant CustomClipper<dynamic> oldClipper) =>  true;
}

class MyPainter extends CustomPainter {
  Color color;
  double weight;
  Path path;

  MyPainter(this.color, this.weight, this.path);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = weight;
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

class FillAnimatedIcon extends StatefulWidget {
  final double  weight;
  final Color color;
  final bool filled;
  final int index;
  const FillAnimatedIcon( {super.key , this.weight = 8.0,  this.color = Colors.blue , required this.index , required this.filled,});

  @override
  State<FillAnimatedIcon> createState() => _FillAnimatedIconState();
}

class _FillAnimatedIconState extends State<FillAnimatedIcon> {


  @override
  Widget build(BuildContext context) {
    return Transform.scale(
        scaleY: ARs[widget.index],
        child: ClipPath(
          clipper: MyClipper(icons[widget.index]),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedSlide(
                offset:  widget.filled ?  Offset.zero: const Offset(0.0, 1.0),
                duration: const Duration(milliseconds: 300),
                curve: Curves.ease,
                child: ClipPath(
                  clipper: MyClipper(icons[widget.index]),
                  child: Container(
                    color: widget.color,
                  ),
                ),
              ),
              CustomPaint(
                painter: MyPainter(widget.color , widget.weight , icons[widget.index]),
              )
            ],
          ),
        )
    );
  }
}
