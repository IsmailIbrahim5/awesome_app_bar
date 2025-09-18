import 'package:flutter/material.dart';

Color mainColor = Colors.blue;
List<GlobalKey> tabKeys = [];
double iconSize = 0.0;

List<Path> icons = [];
List<double> ars = [];

class WaterDropBar extends StatefulWidget {
  const WaterDropBar({super.key});

  @override
  State<WaterDropBar> createState() => _WaterDropBarState();
}

class _WaterDropBarState extends State<WaterDropBar>
    with TickerProviderStateMixin {
  Size? screenSize;
  int indexTapped = 0;
  int indexTappedAnimation = 0;
  bool trigger = false;

  AnimationController? indicatorCurveController;
  Animation? indicatorCurveAnimation;

  AnimationController? iconTransformController;
  Animation? iconTransformAnimation;

  AnimationController? indicatorOffsetController;
  Animation? indicatorOffsetAnimation;

  AnimationController? dropTransformController;
  Animation? dropTransformAnimation;

  @override
  void initState() {
    super.initState();
    indicatorCurveController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200) )
      ..addListener(() {
        setState(() {});
        if (indicatorCurveController!.isDismissed) {
          trigger = !trigger;
          if (trigger) {
            indicatorCurveController?.forward();
            dropTransformController?.forward(from: 0.0);
            iconTransformController?.forward();
          }
        }
        if (indicatorCurveController!.isCompleted) {
          indicatorCurveController?.reverse();
        }
      });
    indicatorCurveAnimation = CurvedAnimation(
        parent: indicatorCurveController!, curve: Curves.easeOut);

    iconTransformController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
        reverseDuration: const Duration(milliseconds: 600));
    iconTransformAnimation = CurvedAnimation(
        parent: iconTransformController!,
        curve: Curves.easeInQuad,
        reverseCurve: Curves.easeOutBack);

    iconTransformController?.addListener(() {
      if (iconTransformController!.isCompleted) {
        iconTransformController?.reverse();
      }
      setState(() {});
    });

    dropTransformController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
    dropTransformAnimation = CurvedAnimation(
        parent: dropTransformController!, curve: Curves.easeOut);

    dropTransformController?.addListener(() {
      double radius = iconSize * 2.5 * 0.125 -
          (iconSize * 2.5 * 0.1 * dropTransformAnimation?.value);
      if (radius - (dropTransformAnimation?.value * (iconSize / 1.5)) <=
          -iconSize / 1.5 + (radius * 2)) {
        setState(() {
          indexTappedAnimation = indexTapped;
        });
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        indicatorOffsetController = AnimationController(
            vsync: this, duration: const Duration(milliseconds: 600));
        indicatorOffsetAnimation = Tween(begin: getOffset(0), end: getOffset(0))
            .animate(CurvedAnimation(
            parent: indicatorOffsetController!,
            curve: Curves.fastOutSlowIn));
      });
    });
  }

  void initIcons() {
    Size size = Size.square(iconSize);

    icons.add(Path()
      ..moveTo(size.width * 0.1, size.height * 0.22)
      ..cubicTo(size.width * 0.1, size.height * 0.22, size.width * 0.38,
          size.height * 0.04, size.width * 0.38, size.height * 0.04)
      ..cubicTo(size.width * 0.45, -0.01, size.width * 0.55, -0.01,
          size.width * 0.62, size.height * 0.04)
      ..cubicTo(size.width * 0.62, size.height * 0.04, size.width * 0.91,
          size.height * 0.23, size.width * 0.91, size.height * 0.23)
      ..cubicTo(size.width * 0.97, size.height * 0.27, size.width,
          size.height / 3, size.width, size.height * 0.4)
      ..cubicTo(size.width, size.height * 0.4, size.width, size.height * 0.84,
          size.width, size.height * 0.84)
      ..cubicTo(size.width, size.height * 0.93, size.width * 0.93, size.height,
          size.width * 0.84, size.height)
      ..cubicTo(size.width * 0.84, size.height, size.width * 0.15, size.height,
          size.width * 0.15, size.height)
      ..cubicTo(size.width * 0.07, size.height, 0, size.height * 0.93, 0,
          size.height * 0.85)
      ..cubicTo(
          0, size.height * 0.85, 0, size.height * 0.41, 0, size.height * 0.41)
      ..cubicTo(0, size.height * 0.34, size.width * 0.04, size.height * 0.27,
          size.width * 0.1, size.height * 0.22)
      ..cubicTo(size.width * 0.1, size.height * 0.22, size.width * 0.1,
          size.height * 0.22, size.width * 0.1, size.height * 0.22));
    ars.add(0.9984779299847793);

    icons.add(Path()
      ..moveTo(0, size.height * 0.34)
      ..cubicTo(0, size.height * 0.62, size.width / 5, size.height * 0.77,
          size.width * 0.35, size.height * 0.91)
      ..cubicTo(size.width * 0.4, size.height * 0.96, size.width * 0.45,
          size.height, size.width / 2, size.height)
      ..cubicTo(size.width * 0.55, size.height, size.width * 0.6,
          size.height * 0.96, size.width * 0.65, size.height * 0.91)
      ..cubicTo(size.width * 0.8, size.height * 0.77, size.width,
          size.height * 0.62, size.width, size.height * 0.34)
      ..cubicTo(size.width, size.height * 0.06, size.width * 0.72, -0.14,
          size.width / 2, size.height * 0.13)
      ..cubicTo(size.width * 0.28, -0.14, 0, size.height * 0.06, 0,
          size.height * 0.34)
      ..cubicTo(
          0, size.height * 0.34, 0, size.height * 0.34, 0, size.height * 0.34));
    ars.add(0.8605697151424288);

    icons.add(Path()
      ..moveTo(size.width / 2, size.height)
      ..cubicTo(size.width * 0.78, size.height, size.width, size.height * 0.78,
          size.width, size.height / 2)
      ..cubicTo(size.width, size.height * 0.22, size.width * 0.78, 0,
          size.width / 2, 0)
      ..cubicTo(size.width * 0.22, 0, 0, size.height * 0.22, 0, size.height / 2)
      ..cubicTo(0, size.height * 0.58, size.width * 0.02, size.height * 0.66,
          size.width * 0.05, size.height * 0.72)
      ..cubicTo(size.width * 0.06, size.height * 0.74, size.width * 0.06,
          size.height * 0.76, size.width * 0.06, size.height * 0.78)
      ..cubicTo(size.width * 0.06, size.height * 0.78, size.width * 0.03,
          size.height * 0.89, size.width * 0.03, size.height * 0.89)
      ..cubicTo(size.width * 0.02, size.height * 0.94, size.width * 0.06,
          size.height * 0.98, size.width * 0.11, size.height * 0.97)
      ..cubicTo(size.width * 0.11, size.height * 0.97, size.width * 0.22,
          size.height * 0.94, size.width * 0.22, size.height * 0.94)
      ..cubicTo(size.width * 0.24, size.height * 0.94, size.width * 0.26,
          size.height * 0.94, size.width * 0.28, size.height * 0.95)
      ..cubicTo(size.width * 0.34, size.height * 0.98, size.width * 0.42,
          size.height, size.width / 2, size.height)
      ..cubicTo(size.width / 2, size.height, size.width / 2, size.height,
          size.width / 2, size.height));
    ars.add(0.9691714836223507);

    icons.add(Path()
      ..moveTo(size.width, size.height * 0.6)
      ..cubicTo(size.width, size.height * 0.6, size.width, size.height * 0.49,
          size.width, size.height * 0.49)
      ..cubicTo(size.width, size.height * 0.36, size.width, size.height * 0.29,
          size.width * 0.96, size.height / 4)
      ..cubicTo(size.width * 0.96, size.height / 4, size.width * 0.95,
          size.height * 0.24, size.width * 0.95, size.height * 0.24)
      ..cubicTo(size.width * 0.91, size.height / 5, size.width * 0.84,
          size.height / 5, size.width * 0.71, size.height / 5)
      ..cubicTo(size.width * 0.71, size.height / 5, size.width * 0.69,
          size.height / 5, size.width * 0.69, size.height / 5)
      ..cubicTo(size.width * 0.63, size.height / 5, size.width * 0.6,
          size.height / 5, size.width * 0.58, size.height * 0.19)
      ..cubicTo(size.width * 0.56, size.height * 0.19, size.width * 0.55,
          size.height * 0.18, size.width * 0.54, size.height * 0.17)
      ..cubicTo(size.width * 0.51, size.height * 0.16, size.width * 0.49,
          size.height * 0.14, size.width * 0.45, size.height * 0.1)
      ..cubicTo(size.width * 0.45, size.height * 0.1, size.width * 0.42,
          size.height * 0.07, size.width * 0.42, size.height * 0.07)
      ..cubicTo(size.width * 0.41, size.height * 0.06, size.width * 0.4,
          size.height * 0.05, size.width * 0.39, size.height * 0.05)
      ..cubicTo(size.width * 0.36, size.height * 0.02, size.width / 3, 0,
          size.width * 0.29, 0)
      ..cubicTo(size.width * 0.28, 0, size.width * 0.27, 0, size.width / 4, 0)
      ..cubicTo(size.width / 5, 0, size.width * 0.18, 0, size.width * 0.16, 0)
      ..cubicTo(size.width * 0.08, size.height * 0.02, size.width * 0.02,
          size.height * 0.08, 0, size.height * 0.16)
      ..cubicTo(0, size.height * 0.18, 0, size.height / 5, 0, size.height / 4)
      ..cubicTo(0, size.height / 4, 0, size.height * 0.6, 0, size.height * 0.6)
      ..cubicTo(0, size.height * 0.79, 0, size.height * 0.88, size.width * 0.06,
          size.height * 0.94)
      ..cubicTo(size.width * 0.12, size.height, size.width / 5, size.height,
          size.width * 0.4, size.height)
      ..cubicTo(size.width * 0.4, size.height, size.width * 0.6, size.height,
          size.width * 0.6, size.height)
      ..cubicTo(size.width * 0.79, size.height, size.width * 0.88, size.height,
          size.width * 0.94, size.height * 0.94)
      ..cubicTo(size.width, size.height * 0.88, size.width, size.height * 0.79,
          size.width, size.height * 0.6)
      ..cubicTo(size.width, size.height * 0.6, size.width, size.height * 0.6,
          size.width, size.height * 0.6));
    ars.add(0.837890625);

    tabKeys.addAll(List.generate(icons.length, (index) => GlobalKey()));
  }

  double getOffset(int index) {
    final RenderBox renderObject =
    tabKeys[index].currentContext?.findRenderObject() as RenderBox;
    var translation = renderObject.localToGlobal(
        Offset((-iconSize * 2.5 * 0.5) + (iconSize / 2) - 102.0, 0.0));
    return translation.dx;
  }

  @override
  Widget build(BuildContext context) {
    // Initialize Screen Size and Icon Size
    if (screenSize == null) {
      screenSize = MediaQuery.of(context).size;
      iconSize = screenSize!.width / 15;
      initIcons();
    }
    return Center(
      child: Container(
        margin: const EdgeInsets.all(102.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(102.0),
          color: Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: iconSize,
            ),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  icons.length,
                      (index) => GestureDetector(
                    onTap: () {
                      if (indexTapped != index) {
                        indexTappedAnimation = -1;
                        indexTapped = index;
                        indicatorOffsetAnimation = Tween(
                            begin: indicatorOffsetAnimation?.value,
                            end: getOffset(index))
                            .animate(CurvedAnimation(
                            parent: indicatorOffsetController!,
                            curve: Curves.easeOutQuad));
                        indicatorOffsetController?.forward(from: 0.0);
                        indicatorCurveController?.forward();
                      }
                    },
                    child: Transform.translate(
                      offset: Offset(
                          0.0,
                          indexTapped == index
                              ? iconTransformAnimation?.value * (iconSize / 4)
                              : 0.0),
                      child: Transform.scale(
                        scale: 1.0 -
                            (indexTapped == index
                                ? (iconTransformAnimation?.value * 0.2)
                                : 0.0),
                        child: SizedBox(
                            key: tabKeys[index],
                            height: iconSize,
                            width: iconSize,
                            child: FillAnimatedIcon(
                              index: index,
                              filled: indexTappedAnimation == index,
                              weight: iconSize / 5,
                            )),
                      ),
                    ),
                  ),
                )),
            SizedBox(
              height: iconSize / 1.5,
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Transform.translate(
                offset: Offset(indicatorOffsetAnimation?.value ?? 0.0, 0.0),
                child: SizedBox(
                  height: (iconSize * 2.5) * (6 / 23),
                  width: iconSize * 2.5,
                  child: Stack(fit: StackFit.expand, children: [
                    CustomPaint(
                      painter: TabIndicatorPainter(
                          indicatorCurveAnimation?.value * (trigger ? 1 : -1)),
                    ),
                    if (dropTransformController!.isAnimating)
                      CustomPaint(
                        painter: DropPainter(dropTransformAnimation?.value),
                      )
                  ]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FillAnimatedIcon extends StatefulWidget {
  final double weight;
  final bool filled;
  final int index;
  const FillAnimatedIcon({
    super.key,
    this.weight = 8.0,
    required this.index,
    required this.filled,
  });

  @override
  State<FillAnimatedIcon> createState() => _FillAnimatedIconState();
}

class _FillAnimatedIconState extends State<FillAnimatedIcon> {
  @override
  Widget build(BuildContext context) {
    return Transform.scale(
        scaleY: ars[widget.index],
        child: ClipPath(
          clipper: IconClipper(icons[widget.index]),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedSlide(
                offset: widget.filled ? Offset.zero : const Offset(0.0, 1.0),
                duration: const Duration(milliseconds: 300),
                curve: Curves.ease,
                child: ClipPath(
                  clipper: IconClipper(icons[widget.index]),
                  child: Container(
                    color: mainColor,
                  ),
                ),
              ),
              CustomPaint(
                painter: IconStrokePainter(
                    mainColor, widget.weight, icons[widget.index]),
              )
            ],
          ),
        ));
  }
}

class TabIndicatorPainter extends CustomPainter {
  final double animationValue;

  const TabIndicatorPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..color = mainColor;

    double height = -0.4 * animationValue;
    double width = 0.1 * animationValue;

    Path path = Path()
      ..moveTo(0, size.height)
      ..cubicTo(
          size.width * (0.35 + width),
          size.height * 0.9,
          size.width * (0.35 + width),
          size.height * height,
          size.width * 0.5,
          size.height * height)
      ..cubicTo(
          size.width * (0.65 - width),
          size.height * height,
          size.width * (0.65 - width),
          size.height * 0.9,
          size.width,
          size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class DropPainter extends CustomPainter {
  final double animationValue;

  const DropPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..color = mainColor;

    double radius = size.width * 0.125 - (size.width * 0.1 * animationValue);
    canvas.drawCircle(
        Offset(size.width / 2, radius - (animationValue * ((iconSize / 1.5)))),
        radius,
        paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class IconClipper extends CustomClipper<Path> {
  final Path path;

  const IconClipper(this.path);

  @override
  getClip(Size size) => path;

  @override
  bool shouldReclip(covariant CustomClipper<dynamic> oldClipper) => true;
}

class IconStrokePainter extends CustomPainter {
  final Color color;
  final double weight;
  final Path path;

  const IconStrokePainter(this.color, this.weight, this.path);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = weight;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
