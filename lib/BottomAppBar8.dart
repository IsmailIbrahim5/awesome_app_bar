import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

int indexDiff = 0;

class BottomAppBar8 extends StatefulWidget {
  const BottomAppBar8({Key? key}) : super(key: key);

  @override
  State<BottomAppBar8> createState() => _BottomAppBarState8();
}

class _BottomAppBarState8 extends State<BottomAppBar8>
    with TickerProviderStateMixin {
  Color selectedColor = const Color(0xFFFFFFFF);
  Color disabledColor = const Color(0xFFD6CED6);
  List<IconData> icons = [
    CupertinoIcons.house_alt_fill,
    CupertinoIcons.square_grid_2x2_fill,
    CupertinoIcons.heart_fill,
    CupertinoIcons.bell_fill,
    CupertinoIcons.person_fill
  ];
  List<Color> colors = [
    Color(0xBFFFBB00),
    Color(0xFF4C50FA),
    Color(0xFFDD2B2B),
    Color(0xFF2BC8DD),
    Color(0xFFFA574C),

  ];
  late List<GlobalKey> tabKeys;
  late AnimationController tabIndicatorAnimationCon;
  late AnimationController tabIndicatorAnimation1Con;
  late AnimationController tabIndicatorAnimation2Con;
  late AnimationController stretchingAnimationCon;
  late Animation tabIndicatorAnimation;
  late Animation tabIndicatorAnimation1;
  late Animation<double> tabIndicatorAnimation2;
  late Animation<double> stretchingAnimation;
  late Tween<double> tabIndicatorTween;
  late Tween<double> tabIndicatorTween1;
  late Tween<double> tabIndicatorTween2;
  late Tween<double> stretchingAnimationTween;
  bool forward = true;
  late int index;
  int currentIndex = 0;
  late int currentIndexNoAnim = 0;
  late double curvePoint = 0.0;
  double startingPoint = 0.0;

  late AnimationController stretchingAnimationCon1;
  late AnimationController stretchingAnimationCon2;
  late AnimationController stretchingAnimationCon3;
  late AnimationController stretchingAnimationCon4;
  late Animation<double> stretchingAnimation1;
  late Animation<double> stretchingAnimation2;
  late Animation<double> stretchingAnimation3;
  late Animation<double> stretchingAnimation4;

  late AnimationController squeezingAnimationCon;
  late Animation<double> squeezingAnimation;

  @override
  void initState() {
    super.initState();
    tabIndicatorAnimationCon =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    tabIndicatorTween = Tween(begin: 0.0, end: 0.0);
    tabIndicatorAnimation = tabIndicatorTween.animate(CurvedAnimation(
        parent: tabIndicatorAnimationCon, curve: Curves.ease));

    tabIndicatorAnimation1Con =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 200) );
    tabIndicatorTween1 = Tween(begin: 1.0, end: 0.0);
    tabIndicatorAnimation1 = tabIndicatorTween1.animate(CurvedAnimation(
        parent: tabIndicatorAnimation1Con,
        curve: Curves.ease,
        reverseCurve: Curves.ease));
    tabIndicatorAnimation1.addListener(() {
      if(tabIndicatorAnimation1.isCompleted){
        tabIndicatorAnimation1Con.reverse();
      }
    });

    tabIndicatorAnimation2Con =
        AnimationController(vsync: this, duration: Duration(milliseconds: 200));
    tabIndicatorTween2 = Tween(begin: 0.0, end: 0.0);
    tabIndicatorAnimation2 = tabIndicatorTween2.animate(tabIndicatorAnimation2Con);
    tabIndicatorAnimation2.addListener(() {
      setState((){
        currentIndex = tabIndicatorAnimation2.value.round();
      });
    });
    //
    // stretchingAnimationCon =
    //     AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    // stretchingAnimationTween = Tween(begin: 0.0, end: 0.0);
    // stretchingAnimation = stretchingAnimationTween.animate(CurvedAnimation(
    //     parent: stretchingAnimationCon, curve: Curves.easeInOutQuad));
    //
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        tabIndicatorTween.begin = tabIndicatorTween.end =
            startingPoint = curvePoint = getX(0);
      });
    });
    stretchingAnimationCon1 =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300) , reverseDuration: Duration(milliseconds: 300));
    stretchingAnimation1 =  Tween(begin: 0.0, end: 1.0).animate(CurvedAnimation(
        parent: stretchingAnimationCon1, curve: Curves.ease , reverseCurve: Curves.easeOutCirc ));
    stretchingAnimation1.addStatusListener((status) {
      if(status == AnimationStatus.completed){
        stretchingAnimationCon1.reverse();
        stretchingAnimationCon3.forward();
        stretchingAnimationCon4.forward();
      }
    });

    stretchingAnimationCon2 =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300) , reverseDuration: Duration(milliseconds: 300));
    stretchingAnimation2 =  Tween(begin: 0.0, end: 1.0).animate(CurvedAnimation(
        parent: stretchingAnimationCon2, curve: Curves.fastOutSlowIn , reverseCurve: Curves.easeInQuart));
    stretchingAnimation2.addStatusListener((status) {
      if(status == AnimationStatus.completed){
        stretchingAnimationCon2.reverse();
      }
    });

    stretchingAnimationCon3 =
        AnimationController(vsync: this, duration: Duration(milliseconds: 400));
    stretchingAnimation3 =  Tween(begin: 0.0,end: 1.0).animate(CurvedAnimation(
        parent: stretchingAnimationCon3, curve: Curves.ease));

    stretchingAnimationCon4 =
        AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    stretchingAnimation4 =  Tween(begin: 0.0, end: 1.0).animate(CurvedAnimation(
        parent: stretchingAnimationCon4, curve: Curves.ease));

    squeezingAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 400));
    squeezingAnimation =  Tween(begin: 1.0, end: .6).animate(CurvedAnimation(
        parent: squeezingAnimationCon, curve: Curves.easeInOutQuad));
    squeezingAnimation.addStatusListener((status) {
      if(status == AnimationStatus.completed){
        squeezingAnimationCon.reverse();
      }
    });
    stretchingAnimation3.addStatusListener((status) {
      if(status == AnimationStatus.completed){
        stretchingAnimationCon3.reset();
      }
    });
    stretchingAnimation4.addStatusListener((status) {
      if(status == AnimationStatus.completed){
        stretchingAnimationCon4.reset();
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    index = 0;
    tabKeys = [];
    Size screenSize = MediaQuery.of(context).size;
    return Stack(
      children: [
        AnimatedContainer(
            duration: Duration(milliseconds: 200),
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
                color: colors[currentIndexNoAnim]
            )
        ),
        Align(
          alignment: Alignment.center,
          child: GestureDetector(
            onTap: (){
             squeezingAnimationCon.forward();
              stretchingAnimationCon1.forward();
        //       stretchingAnimationCon2.forward();
            },
            child: Stack(
              children: [
                Transform.translate(
                  offset: Offset.zero,
                  child:AnimatedBuilder(
                    animation: squeezingAnimation,
                    builder: (context,_)=> Transform.scale(
                      scaleY:  squeezingAnimation.value,
                      child: SizedBox(
                          width: 60.0,
                          height: 60.0,
                          child: AnimatedBuilder(
                            animation: stretchingAnimation1,
                            builder: (context, child) => CustomPaint(
                                painter: IndicatorPainter()
                            ),
                        ),
                      ),
                    ),
                  ),
                ),
                AnimatedBuilder(
                  animation: stretchingAnimation3,
                  builder: (context, child) =>  Transform.translate(
                    offset: Offset(stretchingAnimation3.value * -60 , 0.0),
                    child: AnimatedBuilder(
                      animation: stretchingAnimation4,
                      builder: (context, _)=> Transform.scale(
                        scale: 1 - stretchingAnimation4.value,
                        child: AnimatedBuilder(
                          animation: squeezingAnimation,
                          builder: (context , _)=> Transform.scale(
                            scaleY: squeezingAnimation.value,
                            child: SizedBox(
                              width: 60.0,
                              height: 60.0,
                              child:AnimatedBuilder(
                                animation: stretchingAnimation4,
                                builder: (context, child) => CustomPaint(
                                    painter: IndicatorTailPainter(stretchingAnimation1.value,
                                        stretchingAnimation2.value,
                                        stretchingAnimation3.value,
                                        stretchingAnimation4.value)
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: screenSize.height * 0.08,
            child: Stack(
              alignment: Alignment.center,
              children: [

                AnimatedBuilder(
                  animation: tabIndicatorAnimation,
                  builder: (context, _) => AnimatedBuilder(
                    animation: tabIndicatorAnimation1,
                    builder: (context, child) =>  CustomPaint(
                      painter: ContainerPainter(tabIndicatorAnimation.value , tabIndicatorAnimation1.value),
                      size: Size(double.infinity, screenSize.height * 0.08),
                    ),
                  ),
                ),

                // AnimatedBuilder(animation: tabIndicatorAnimation, builder: (context , _) =>
                //   Positioned(
                //     top: -8.0,
                //     left: tabIndicatorAnimation.value - 7.0,
                //     child: Container(
                //       width: 14.0,
                //       height: 14.0,
                //       decoration: BoxDecoration(
                //         color: Colors.white,
                //         shape: BoxShape.circle
                //       ),
                //     ),
                //   )),

                AnimatedBuilder(
                  animation: tabIndicatorAnimation,
                  builder: (context , _) => Transform.translate(
                    offset: Offset(tabIndicatorAnimation.value - 30 , -12.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: 60.0,
                        height: 60.0 ,
                        child: CustomPaint(
                            painter: IndicatorPainter()
                        ),
                      ),
                    ),
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TabIcon(icon: CupertinoIcons.house_alt, title: "Home"),
                    TabIcon(
                        icon: CupertinoIcons.square_grid_2x2, title: "Menu"),
                    TabIcon(icon: CupertinoIcons.heart, title: "Favorites"),
                    TabIcon(
                        icon: CupertinoIcons.bell, title: "Notifications"),
                    TabIcon(icon: CupertinoIcons.person, title: "Profile"),
                  ],
                ),


              ],
            ),
          ),
        ),
      ],
    );
  }

  void animateIndicator(int index) {
    double x = getX(index);
    tabIndicatorTween.end! < x ? forward = true : forward = false;
    tabIndicatorTween.begin = tabIndicatorTween.end;
    tabIndicatorTween2.begin = currentIndex.toDouble();
    tabIndicatorTween2.end = index.toDouble();
    tabIndicatorAnimationCon.reset();
    // tabIndicatorAnimation1Con.reset();
    tabIndicatorAnimation2Con.reset();
    tabIndicatorTween.end = x;
    // stretchingAnimationTween.end = x;
    tabIndicatorAnimationCon.forward();
    tabIndicatorAnimation1Con.forward();
    tabIndicatorAnimation2Con.forward();
    setState(() {
      forward = currentIndex < index;
      indexDiff = (index - currentIndex).abs();
      currentIndexNoAnim = index;
    });
    // stretchingAnimationCon.forward();
  }

  double getX(int index) {
    final RenderBox renderObject =
    tabKeys[index].currentContext?.findRenderObject() as RenderBox;
    var translation = renderObject.localToGlobal(const Offset(28.0 / 2, 0.0));
    debugPrint('${translation.dx}');
    curvePoint = translation.dx;
    return translation.dx;
  }

  Widget TabIcon({icon, title}) {
    tabKeys.add(GlobalKey());
    int iconIndex = index++;
    return GestureDetector(
      onTap: () {
        animateIndicator(iconIndex);
      },
      child: Stack(alignment: Alignment.bottomCenter, children: [
        AnimatedPadding(
          padding:
          EdgeInsets.only(bottom: iconIndex == currentIndex ? 24.0 : 0.0),
          curve: Curves.easeOutQuart,
          duration: Duration(milliseconds: 200),
          child: Container(
            width: 28.0,

            key: tabKeys[iconIndex],
            child: Icon(
              icon,
              color: currentIndex == iconIndex ? selectedColor : disabledColor,
              size: 28.0,
            ),
          ),
        )
      ]),
    );
  }
}

class ContainerPainter extends CustomPainter {
  final double _curvePoint;
  final double _wavePoint;

  ContainerPainter(this._curvePoint , this._wavePoint);

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    var path = Path()
      ..moveTo(0.0, size.height)
      ..lineTo(0.0, 0.0)
    //
      ..lineTo(_curvePoint - 50.0, 0.0)
      ..cubicTo(_curvePoint - 25.0, 0.0, _curvePoint - 25.0 , -5.0 + (_wavePoint * -10),
          _curvePoint, -5.0 + (_wavePoint * -10))
      ..cubicTo(_curvePoint + 25.0, -5.0 + (_wavePoint * -10), _curvePoint + 25.0 , 0.0,
          _curvePoint + 50.0 , 0.0)

    //
      ..lineTo(size.width, 0.0)
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}


class IndicatorPainter extends CustomPainter {

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = Colors.red
      ..isAntiAlias = true
      ..style = PaintingStyle.fill;

    Offset centerPoint = Offset(size.width / 2 , size.height / 2);

    var circle = Path()
      ..addOval(Rect.fromCenter(center: centerPoint, width: size.width, height: size.height));
    canvas.drawPath(circle, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class IndicatorTailPainter extends CustomPainter{
  final double _width1;
  final double _width2;
  final double _height1;
  final double _height2;


  IndicatorTailPainter(this._width1, this._width2, this._height1, this._height2);

  @override
  void paint(Canvas canvas, Size size) {
  var paint = Paint()
    ..color = Colors.red
    ..isAntiAlias = true
    ..style = PaintingStyle.fill;

  var paint1 = Paint()
    ..color = Colors.yellow
    ..isAntiAlias = true
    ..style = PaintingStyle.fill;

  double radius = size.height / 2;


  // Formula: (4/3) * tan(pi / (2 * curvePointsNum))
  int curvePointsNum = 8;
  double curveDistanceFactor = (4/3) * tan(pi / (2 * curvePointsNum));
  double curveDistance = curveDistanceFactor * radius;

  double sidesNum = 8;
  List<Offset> points = [];

  for (int i = 0; i < sidesNum; i++) {
  //Formula:
  // x = radius * cos(2 * pi / sidesNum)
  // y = radius * sin(2 * pi / sidesNum)
  // Point1:
  // x = radius * cos(2 * 0 'pointIndex' * pi / sidesNum)
  // y = radius * sin(2 * 0 'pointIndex' * pi / sidesNum)
  points.add(Offset(size.width / 2 + radius * cos(2 * pi * i / sidesNum),size.height / 2 + radius * sin(2 * pi * i / sidesNum)));
  print(points[i]);
  }

  List<Offset> curvePoints = [];
  curvePoints.add(Offset(points[2].dx - curveDistance, points[2].dy));
  curvePoints.add(Offset(points[3].dx + curveDistance * sin(45) , points[3].dy + curveDistance * sin(45)));

  curvePoints.add(Offset(points[3].dx - curveDistance * sin(45) , points[3].dy - curveDistance * sin(45)));
  curvePoints.add(Offset(points[4].dx, points[4].dy + curveDistance));

  curvePoints.add(Offset(points[4].dx , points[4].dy - curveDistance));
  curvePoints.add(Offset(points[5].dx - curveDistance * sin(45) , points[5].dy + curveDistance * sin(45)));

  curvePoints.add(Offset(points[5].dx + curveDistance * sin(45) , points[5].dy - curveDistance * sin(45)));
  curvePoints.add(Offset(points[6].dx - curveDistance, points[6].dy ));



  print('$_width2');

  var tail = Path()

    ..moveTo(points[2].dx, points[2].dy)
    ..cubicTo(
        curvePoints[0].dx,
        curvePoints[0].dy,
        curvePoints[1].dx - 2/3 * radius * _width2,
        curvePoints[1].dy - radius / 5* _width1,
        points[3].dx - 2/3 * radius* _width2,
        points[3].dy - radius / 15* _width1
    )
    ..cubicTo(
        curvePoints[2].dx - ((radius - radius / 3.75) * _width2),
        curvePoints[2].dy + radius / 2 / 10* _width1,
        curvePoints[3].dx - _width1 * radius,
        curvePoints[3].dy + radius / 5* _width1,
        points[4].dx - _width1 * radius,
        points[4].dy
    )
    ..cubicTo(
        curvePoints[4].dx - _width1 * radius,
        curvePoints[4].dy - radius / 5* _width1,
        curvePoints[5].dx -  ((radius - radius / 3.75) * _width2),
        curvePoints[5].dy - radius / 2 / 10* _width1,
        points[5].dx - 2/3 * radius* _width2,
        points[5].dy + radius / 15* _width1
    )
    ..cubicTo(
        curvePoints[6].dx - 2/3 * radius* _width2,
        curvePoints[6].dy + radius / 5* _width1,
        curvePoints[7].dx,
        curvePoints[7].dy,
        points[6].dx,
        points[6].dy
    )
    ..quadraticBezierTo(size.width / 2 + 30, size.height / 2, size.width / 2, size.height)
    ..close();

  canvas.drawPath(tail, paint);
}

@override
bool shouldRepaint(CustomPainter oldDelegate) => true;
}
