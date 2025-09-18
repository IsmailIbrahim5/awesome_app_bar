import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
int indexDiff = 0;

class BottomAppBar3 extends StatefulWidget {
  const BottomAppBar3({Key? key}) : super(key: key);

  @override
  State<BottomAppBar3> createState() => _BottomAppBarState3();
}

class _BottomAppBarState3 extends State<BottomAppBar3>
    with TickerProviderStateMixin {
  Color selectedColor = const Color(0x3DFF0DA7);
  Color disabledColor = const Color(0xFFD6CED6);
  late List<GlobalKey> tabKeys;
  late AnimationController tabIndicatorAnimationCon;
  late AnimationController tabIndicatorAnimation1Con;
  late AnimationController tabIndicatorAnimation2Con;
  late AnimationController stretchingAnimationCon;
  late Animation tabIndicatorAnimation;
  late Animation tabIndicatorAnimation1;
  late Animation tabIndicatorAnimation2;
  late Animation<double> stretchingAnimation;
  late Tween<double> tabIndicatorTween;
  late Tween<double> tabIndicatorTween1;
  late Tween<double> tabIndicatorTween2;
  late Tween<double> stretchingAnimationTween;
  bool forward = true;
  late int index;
  int currentIndex = 0;
  late double curvePoint = 0.0;
  double startingPoint = 0.0;

  @override
  void initState() {
    super.initState();
    tabIndicatorAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    tabIndicatorTween = Tween(begin: 0.0, end: 0.0);
    tabIndicatorAnimation = tabIndicatorTween.animate(CurvedAnimation(
        parent: tabIndicatorAnimationCon,
        curve: Curves.easeOutQuart));

    tabIndicatorAnimation1Con =
        AnimationController(vsync: this, duration: Duration(milliseconds: 200));
    tabIndicatorTween1 = Tween(begin: 0.0, end: 1.0);
    tabIndicatorAnimation1 = tabIndicatorTween1.animate(CurvedAnimation(
        parent: tabIndicatorAnimation1Con,
        curve: Curves.easeOut,
        reverseCurve: Curves.ease));
    tabIndicatorAnimation1.addListener(() {
      if(tabIndicatorAnimation1.isCompleted) {
        tabIndicatorAnimation1Con.reverse();
      }
    });

    tabIndicatorAnimation2Con =
        AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    tabIndicatorTween2 = Tween(begin: 0.0, end: 0.0);
    tabIndicatorAnimation2 =  tabIndicatorTween2.animate(CurvedAnimation(
        parent: tabIndicatorAnimation2Con,
        curve: Curves.easeOut));

    stretchingAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    stretchingAnimationTween = Tween(begin: 0.0, end: 0.0);
    stretchingAnimation = stretchingAnimationTween.animate(CurvedAnimation(
        parent: stretchingAnimationCon,
        curve:Curves.easeInOutQuad));
    stretchingAnimation.addListener(() {
      if(stretchingAnimation.isCompleted){
        startingPoint = curvePoint;
        double? begin = stretchingAnimationTween.begin;
        stretchingAnimationTween.begin = startingPoint;
        stretchingAnimationTween.end = begin;
        stretchingAnimationCon.reverse();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        tabIndicatorTween.begin = tabIndicatorTween.end = tabIndicatorTween2.begin = tabIndicatorTween2.end= stretchingAnimationTween.begin = startingPoint = curvePoint = getX(0);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    index = 0;
    tabKeys = [];
    Size screenSize = MediaQuery.of(context).size;
    return Stack(
      children: [
        Container(
          color: selectedColor,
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
                  builder: (context, child) => AnimatedBuilder(
                    animation: tabIndicatorAnimation1,
                    builder: (context, child) =>  AnimatedBuilder(
                      animation: tabIndicatorAnimation2,
                      builder: (contex , _) => CustomPaint(
                        painter: ContainerPainter(tabIndicatorAnimation.value, tabIndicatorAnimation1.value , tabIndicatorAnimation2.value),size: Size( double.infinity , screenSize.height * 0.08),
                      ),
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
                Transform.translate(
                  offset: Offset(0.0 ,4.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TabIcon(icon: CupertinoIcons.house_alt_fill , title: "Home"),
                      TabIcon(icon: CupertinoIcons.square_grid_2x2_fill , title: "Menu"),
                      TabIcon(icon: CupertinoIcons.heart_fill , title: "Favorites"),
                      TabIcon(icon: CupertinoIcons.bell_fill ,title:  "Notifications"),
                      TabIcon(icon: CupertinoIcons.person_fill ,title:  "Profile"),
                    ],
                  ),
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
    tabIndicatorTween2.begin = tabIndicatorTween2.end;
    tabIndicatorAnimationCon.reset();
    tabIndicatorAnimation2Con.reset();
    tabIndicatorTween.end = x;
    tabIndicatorTween2.end = x;
    stretchingAnimationTween.end = x;
    tabIndicatorAnimationCon.forward();
    tabIndicatorAnimation1Con.forward();
    tabIndicatorAnimation2Con.forward();
    setState(() {
      forward = currentIndex < index;
      indexDiff = (index - currentIndex).abs();
      currentIndex = index;
    });
    stretchingAnimationCon.forward();
  }

  double getX(int index) {
    final RenderBox renderObject =
    tabKeys[index].currentContext?.findRenderObject() as RenderBox;
    var translation = renderObject.localToGlobal(const Offset(24 / 2, 0.0));
    debugPrint('${translation.dx}');
    return translation.dx;
  }

  Widget TabIcon({icon , title}) {
    tabKeys.add(GlobalKey());
    int iconIndex = index++;
    return GestureDetector(
      onTap: () {
        animateIndicator(iconIndex);
      },
      child: Stack(
        alignment: Alignment.bottomCenter,
        children:[
          AnimatedPadding(
            padding: EdgeInsets.only(bottom: iconIndex == currentIndex ? 10.0 : 0.0 ),
            curve: Curves.easeInOutQuad,
            duration: Duration(milliseconds: 300),
            child: Container(
            key: tabKeys[iconIndex],
            child: Icon(
              icon,
              color: iconIndex == currentIndex ? selectedColor : disabledColor,
              size: 28.0,
            ),
        ),
          ),
          AnimatedOpacity(
            curve: Curves.easeInOutQuad,
            duration: Duration(milliseconds: 300),
            opacity: iconIndex == currentIndex ? 1.0 : 0.0,
            child: Text(
              title,
              style: GoogleFonts.roboto(
                fontSize: 8.0,
                fontWeight: FontWeight.w800,
                color: selectedColor
              ),
            ),
          )
      ]
      ),
    );
  }
}

class ContainerPainter extends CustomPainter{

  final double _curvePoint;

  final double _indicatorOffsetY;

  final double _indicatorOffsetX;

  ContainerPainter(this._curvePoint , this._indicatorOffsetY , this._indicatorOffsetX);

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;

    var path = Path()
      ..moveTo(0.0, size.height)
      ..lineTo(0.0, 24.0)
      ..quadraticBezierTo(0.0, 0.0, 24.0, 0.0)
      //
      ..lineTo(_curvePoint - 28.0, 0.0)
      ..cubicTo(_curvePoint - 14.0, 0.0, _curvePoint - 14.0, 14.0, _curvePoint, 14.0)
      ..cubicTo(_curvePoint + 14.0, 14.0, _curvePoint + 14.0, 0.0, _curvePoint + 28.0, 0.0)
      //
      ..lineTo(size.width - 24, 0.0)
      ..quadraticBezierTo(size.width, 0.0, size.width, 24.0)
      ..lineTo(size.width, size.height)
      ..close();


    debugPrint('$_indicatorOffsetY');
    var dotPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 12.0;

    var dotPath = Path()
      ..moveTo(_indicatorOffsetX , 2 + (_indicatorOffsetY) * indexDiff * -16.0 )
      ..close();



    canvas.drawPath(dotPath, dotPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class IndicatorPainter extends CustomPainter{

  final double _curvePoint;


  IndicatorPainter(this._curvePoint);

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 12.0;

    var path = Path()
      ..moveTo(size.width / 2, size.height / 2)..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}