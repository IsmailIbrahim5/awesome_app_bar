import 'package:awesome_app_bar/BottomAppBar8.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';

// ..moveTo( 30.0 , 0.0)
//   ..cubicTo(
//       size.width * .4 + _tailPadding,
//       0.0,
//
//       size.width * width1 + _tailPadding,
//       size.height * height2 ,
//
//       size.width * width2 + _tailPadding ,
//       size.height * .5)
//   ..cubicTo(
//       size.width * width1 + _tailPadding,
//       size.height * height1,
//
//       size.width * .4 + _tailPadding,
//       size.height ,
//
//       _tailPadding ,
//       size.height )
// ..quadraticBezierTo(_tailPadding - 60.0, size.height / 2, _tailPadding, 0.0)
//   ..cubicTo(30.0, size.height / 2 * 0.0 , size.width + _tailPadding, size.height / 2 * .0, size.width + _tailPadding, size.height / 2)
//   ..cubicTo(size.width + _tailPadding, size.height / 2 + size.height / 2 * 1.0,  30.0, size.height / 2+ size.height / 2 * 1.0,  30.0, size.height)
//    ;
// ..moveTo(size.width / 2, 0.0)
// ..cubicTo(
//       size.width / 2 - curveDistance,
//       0.0,
//       0.0,
//       size.height / 2 - curveDistance,
//       0.0,
//       size.height / 2)
//   ..cubicTo(
//       0.0,
//       size.height  / 2 + curveDistance,
//       size.width / 2 - curveDistance,
//       size.height,
//       size.width / 2,
//       size.height );
//   ..cubicTo(
//       size.width / 2 - curveDistance,
//       0.0,
//       size.width / 4,
//       size.height / 4 - curveDistance ,
//       size.width / 4,
//       size.height / 8)


// Formula: (4/3) * tan(pi / (2 * curvePoints))
// int curvePoints = 4;
// double curveDistanceFactor = (4/3) * tan(pi / (2 * curvePoints));
// double curveDistance = curveDistanceFactor * (size.width / 2);
// debugPrint('$curveDistance bro');
class temp extends StatefulWidget {
  const temp({Key? key}) : super(key: key);

  @override
  State<temp> createState() => _tempState();
}
Color selectedColor = const Color(0xFF454CD9);

class _tempState extends State<temp>
    with TickerProviderStateMixin {
  late List<GlobalKey> tabKeys;
  late AnimationController tabIndicatorAnimationCon;
  late AnimationController squeezingAnimationCon;
  late Animation tabIndicatorAnimation;
  late Animation<double> squeezingAnimation;
  late List<AnimationController> iconAnimations = [];
  late AnimationController testAnimation;
  late Tween<double> tabIndicatorTween;
  bool forward = true;
  late int index;
  int currentIndex = 0;
  late final List<Future<LottieComposition>> _compositions = [];
  List<String> lottieAnimationFiles = [
    'assets/folder_anim.json',
    'assets/folder_anim.json',
  ];

  @override
  void initState() {
    super.initState();
    tabIndicatorAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    tabIndicatorTween = Tween(begin: 0.0, end: 0.0);
    tabIndicatorAnimation = tabIndicatorTween.animate(CurvedAnimation(
        parent: tabIndicatorAnimationCon,
        curve: Curves.ease));
    testAnimation = AnimationController(vsync: this);
    squeezingAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300) , reverseDuration: Duration(milliseconds: 200));
    squeezingAnimation = Tween(begin: 1.0, end: 0.75).animate(CurvedAnimation(
        parent: squeezingAnimationCon,
        curve:Curves.easeIn, reverseCurve: Curves.easeOut));
    squeezingAnimation.addListener(() {
      debugPrint('${squeezingAnimation.value}');
      if(squeezingAnimation.isCompleted){
        iconAnimations[currentIndex].forward();
        squeezingAnimationCon.reverse();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        tabIndicatorTween.begin = tabIndicatorTween.end = getX(0);
      });
    });

    for(int i = 0 ; i < lottieAnimationFiles.length ; i++ ) {
      iconAnimations.add(AnimationController(vsync: this));
      _compositions.add( _loadComposition(lottieAnimationFiles[i] , iconAnimations[i]));
    }
  }

  Future<LottieComposition> _loadComposition(String filePath , AnimationController iconAnimation) async {
    var assetData = await rootBundle.load(filePath);
    LottieComposition lottieComposition =  await LottieComposition.fromByteData(assetData);
    iconAnimation.duration = lottieComposition.duration;
    iconAnimation.value = 1.0;
    return lottieComposition;
  }


  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    index = 0;
    tabKeys = [];
    return Stack(
        children:[
          Container(
            color: selectedColor,
          ),
          Align(
            alignment: Alignment.center,
            child: GestureDetector(
              onTap: (){
                if(testAnimation.isDismissed)
                  testAnimation.forward();
                else if(testAnimation.isCompleted)
                  testAnimation.reverse();
              },
              child: Lottie.asset(
                'assets/folder_anim.json',
                width: 150.0,
                controller: testAnimation,
                onLoaded: (composition) {
                  testAnimation
                      .duration = composition.duration;
                },
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child:  Container(
              height: screenSize.height * 0.10,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24.0),
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Color(0xFFF8DCFF).withOpacity(0.2),
                        blurRadius: 1,
                        spreadRadius: 1)
                  ],
                  color: Colors.white),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: AnimatedBuilder(
                      animation: tabIndicatorAnimation,
                      builder: (context, _) => Transform.translate(
                        offset: Offset(tabIndicatorAnimation.value - 35, 0.0),
                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            Transform.translate(
                              offset: Offset(0.0 , -6.0),
                              child: SizedBox(
                                height: 10.0,
                                width: 10.0,
                                child: CustomPaint(
                                  painter: DropPainter(),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 70,
                              height: 16.0,
                              child: CustomPaint(
                                painter: IndicatorPainter(),
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TabIcon(),
                      TabIcon(),
                    ],
                  ),

                ],
              ),
            ),
          ),
        ]
    );
  }

  void animateIndicator(int index) {
    double x = getX(index);
    tabIndicatorTween.end! < x ? forward = true : forward = false;
    tabIndicatorTween.begin = tabIndicatorTween.end;
    tabIndicatorAnimationCon.reset();
    tabIndicatorTween.end = x;
    tabIndicatorAnimationCon.forward();
    iconAnimations[currentIndex].reverse();
    setState(() {
      currentIndex = index;
    });
    squeezingAnimationCon.forward();
  }

  double getX(int index) {
    final RenderBox renderObject =
    tabKeys[index].currentContext?.findRenderObject() as RenderBox;
    var translation = renderObject.localToGlobal(const Offset(30 / 2, 0.0));
    debugPrint('${translation.dx}');
    return translation.dx;
  }

  Widget TabIcon({icon}) {
    debugPrint("??");
    tabKeys.add(GlobalKey());
    int iconIndex = index++;
    return FutureBuilder<LottieComposition>(
      future: _compositions[iconIndex],
      builder: (context, snapshot) => Container(
        key: tabKeys[iconIndex],

        child: GestureDetector(
          onTap: () {
            animateIndicator(iconIndex);
          },
          child: AnimatedBuilder(
            animation: squeezingAnimation,
            builder: (context , _) => Lottie(
              composition: snapshot.data,
              width: currentIndex == iconIndex ? (30.0 * squeezingAnimation.value) : 30.0,
              fit: BoxFit.fill,
              repeat: false,
              controller: iconAnimations[iconIndex],
            ),
          ),
        ),
      ),
    );
  }
}

class IndicatorPainter extends CustomPainter {


  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = selectedColor
      ..style = PaintingStyle.fill;

    var path = Path()
      ..moveTo(0.0, size.height)
    //
      ..cubicTo(
          size.width * .375 ,
          size.height * .9,
          size.width * .3 ,
          size.height * .15,
          size.width * .5,
          size.height * - .0)
      ..cubicTo(
          size.width * .7 ,
          size.height * .15,
          size.width * .625 ,
          size.height * .9,
          size.width,
          size.height)

    //
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class DropPainter extends CustomPainter {


  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = selectedColor
      ..style = PaintingStyle.fill;

    var circle = Path()
      ..addOval(Rect.fromCenter(center: Offset(size.width / 2 ,  size.height / 2), width: 10.0, height: 10.0))
      ..close();
    canvas.drawPath(circle, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
