import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';

import 'main.dart';

class BottomAppBar1 extends StatefulWidget {
  const BottomAppBar1({Key? key}) : super(key: key);

  @override
  State<BottomAppBar1> createState() => _BottomAppBar1State();
}

Color selectedColor = const Color(0xFF4f67f9);
double iconSize = 28.0;

class _BottomAppBar1State extends State<BottomAppBar1>
    with TickerProviderStateMixin {
  late List<GlobalKey> tabKeys = [];
  late AnimationController tabIndicatorAnimationCon;
  late AnimationController squeezingAnimationCon;
  late AnimationController squeezingAnimationCon1;
  late AnimationController waveAnimationCon;
  late AnimationController dropAnimationCon;
  late Animation tabIndicatorAnimation;
  late Animation<double> waveAnimation;
  late Animation<double> waveAnimation2;
  late Animation<double> waveAnimation3;
  late Animation<double> waveAnimation4;
  late Animation<double> dropAnimation;
  late Animation<double> squeezingAnimation;
  late Animation<double> squeezingAnimation1;
  late Tween<double> dropAnimationTween;
  late Tween<double> tabIndicatorTween;
  late Tween<double> waveAnimationTween;
  late Tween<double> waveAnimationTween2;
  late Tween<double> waveAnimationTween3;
  late Tween<double> waveAnimationTween4;
  int currentIndex = 0;
  int currentIndexAnim = 0;

  late final List<Future<LottieComposition>> _compositions = [];

  List<String> lottieAnimationFiles = [
    'assets/heart.json',
    'assets/home.json',
    'assets/chat.json',
  ];

  List<AnimationController> iconAnimations = [];

  List<double> lottieHeights = [];

  @override
  void initState() {
    super.initState();
    tabIndicatorAnimationCon = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    tabIndicatorTween = Tween(begin: 0.0, end: 0.0);
    tabIndicatorAnimation = tabIndicatorTween.animate(CurvedAnimation(
        parent: tabIndicatorAnimationCon, curve: Curves.easeInOut));
    dropAnimationCon = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
    dropAnimationTween = Tween(begin: -6.0, end: 0.0);
    dropAnimation = dropAnimationTween.animate(
        CurvedAnimation(parent: dropAnimationCon, curve: Curves.easeIn));
    dropAnimation.addListener(() {
      if (dropAnimation.value <
          -(screenSize.height - getOffset(0).dy) +
              lottieHeights[currentIndex] +
              12.0) {
        iconAnimations[currentIndex].forward();
      }
      if (dropAnimation.isCompleted) {
        dropAnimationCon.reset();
        squeezingAnimationCon1.reset();
      }
    });
    waveAnimationCon = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    waveAnimationTween = Tween(begin: .0, end: .6);
    waveAnimationTween2 = Tween(begin: .15, end: .55);
    waveAnimationTween3 = Tween(begin: .3, end: .3);
    waveAnimationTween4 = Tween(begin: .7, end: .7);
    waveAnimation = waveAnimationTween.animate(CurvedAnimation(
        parent: waveAnimationCon,
        curve: Curves.easeIn,
        reverseCurve: Curves.easeOut));
    waveAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        waveAnimationCon.reverse();
      }
      if (status == AnimationStatus.dismissed && waveAnimationTween.end == .6) {
        waveAnimationCon.duration = const Duration(milliseconds: 150);
        waveAnimationTween.end = -.5;
        waveAnimationTween2.end = -.3;
        waveAnimationTween3.end = .4;
        waveAnimationTween4.end = .6;
        waveAnimationCon.forward();
        dropAnimationCon.forward();
        squeezingAnimationCon1.forward();
        squeezingAnimationCon.forward();
      }
    });
    waveAnimation2 = waveAnimationTween2.animate(CurvedAnimation(
        parent: waveAnimationCon,
        curve: Curves.easeIn,
        reverseCurve: Curves.easeOut));
    waveAnimation3 = waveAnimationTween3.animate(CurvedAnimation(
        parent: waveAnimationCon,
        curve: Curves.easeIn,
        reverseCurve: Curves.easeOut));
    waveAnimation4 = waveAnimationTween4.animate(CurvedAnimation(
        parent: waveAnimationCon,
        curve: Curves.easeIn,
        reverseCurve: Curves.easeOut));
    squeezingAnimationCon = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
        reverseDuration: const Duration(milliseconds: 200));
    squeezingAnimation = Tween(begin: 1.0, end: 0.75).animate(CurvedAnimation(
        parent: squeezingAnimationCon,
        curve: Curves.easeIn,
        reverseCurve: Curves.easeOut));
    squeezingAnimation.addListener(() {
      if (squeezingAnimation.isCompleted) {
        squeezingAnimationCon.reverse();
      }
    });

    squeezingAnimationCon1 = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
    squeezingAnimation1 = Tween(begin: 1.0, end: 0.5).animate(
        CurvedAnimation(parent: squeezingAnimationCon1, curve: Curves.easeIn));

    squeezingAnimation1.addListener(() {
      debugPrint('${squeezingAnimation1.value}');
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        tabIndicatorTween.begin = tabIndicatorTween.end = getOffset(0).dx;
      });
    });

    for (int i = 0; i < lottieAnimationFiles.length; i++) {
      iconAnimations.add(AnimationController(vsync: this));
      _compositions.add(_loadComposition(i));
    }

    iconAnimations[0].value = 1.0;
  }

  Future<LottieComposition> _loadComposition(int index) async {
    ByteData assetData = await rootBundle.load(lottieAnimationFiles[index]);
    LottieComposition lottieComposition =
        await LottieComposition.fromByteData(assetData);
    double aspectRatio = lottieComposition.bounds.height.toDouble() /
        lottieComposition.bounds.width.toDouble();
    lottieHeights.add(24.0 * aspectRatio);
    iconAnimations[index].duration = lottieComposition.duration;
    return lottieComposition;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Container(
        color: const Color(0xFF3844C2),
      ),
      Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          height: screenSize.height * 0.1,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(24.0),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0F0F2A).withOpacity(0.2),
                blurRadius: 2.0,
                spreadRadius: 4.0,
              )
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.bottomLeft,
                child: AnimatedBuilder(
                  animation: tabIndicatorAnimation,
                  builder: (context, _) => Transform.translate(
                    offset: Offset(tabIndicatorAnimation.value , 0.0),
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        AnimatedBuilder(
                          animation: dropAnimation,
                          builder: (context, _) => Opacity(
                            opacity: dropAnimationCon.isAnimating ? 1.0 : 0.0,
                            child: Transform.translate(
                              offset: Offset(0.0, dropAnimation.value),
                              child: AnimatedBuilder(
                                  animation: squeezingAnimation1,
                                  builder: (context, _) => SizedBox(
                                        height:
                                            squeezingAnimation1.value * 12.0,
                                        width: squeezingAnimation1.value * 12.0,
                                        child: CustomPaint(
                                          painter: DropPainter(),
                                        ),
                                      )),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 70,
                          height: 16.0,
                          child: AnimatedBuilder(
                            animation: waveAnimationCon,
                            builder: (context, _) => CustomPaint(
                              painter: IndicatorPainter(
                                  waveAnimation.value,
                                  waveAnimation2.value,
                                  waveAnimation3.value,
                                  waveAnimation4.value),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                    lottieAnimationFiles.length,
                    (index) => tabIcon(
                        icon: lottieAnimationFiles[index], iconIndex: index)),
              )
            ],
          ),
        ),
      ),
    ]);
  }

  void animateIndicator(int index) {
    double x = getOffset(index).dx;
    tabIndicatorTween.begin = tabIndicatorTween.end;
    tabIndicatorAnimationCon.reset();
    tabIndicatorTween.end = x;
    tabIndicatorAnimationCon.forward();
    waveAnimationTween.end = .6;
    waveAnimationTween2.end = .55;
    waveAnimationTween3.end = .3;
    waveAnimationTween4.end = .7;
    dropAnimationTween.end =
        -(screenSize.height - getOffset(0).dy) + lottieHeights[index];
    debugPrint('${dropAnimationTween.end}');
    waveAnimationCon.duration = const Duration(milliseconds: 200);
    waveAnimationCon.forward();
    iconAnimations[currentIndex].reverse();
    setState(() {
      currentIndex = index;
      currentIndexAnim = -1;
    });
  }

    Offset getOffset(int index) {
      final RenderBox renderObject =
          tabKeys[index].currentContext?.findRenderObject() as RenderBox;
      var translation = renderObject.localToGlobal(Offset((iconSize / 2) - 35.0, 0.0));
      debugPrint('${translation.dx}');
      return translation;
    }

  Widget tabIcon({icon, iconIndex}) {
    tabKeys.add(GlobalKey());
    return FutureBuilder<LottieComposition>(
        future: _compositions[iconIndex],
        builder: (context, snapshot) {
          double aspectRatio = 0.0;

          if(snapshot.connectionState == ConnectionState.done){
            aspectRatio = snapshot.data!.bounds.height.toDouble() /
                snapshot.data!.bounds.width.toDouble();
          }
          debugPrint("aspectRatio: $aspectRatio");

          return GestureDetector(
            onTap: () {
              animateIndicator(iconIndex);
            },
            child: AnimatedBuilder(
              animation: squeezingAnimation,
              builder: (context, _) => Transform.scale(
                scale:
                    currentIndex == iconIndex ? squeezingAnimation.value : 1.0,
                child: Transform.translate(
                  offset: Offset(
                      0.0,
                      currentIndex == iconIndex
                          ? (1 - squeezingAnimation.value) * iconSize * aspectRatio
                          : 0.0),
                  child: SizedBox(
                    height: iconSize * aspectRatio,
                    key: tabKeys[iconIndex],
                    child: Lottie(
                      composition: snapshot.data,
                      width: iconSize,
                      fit: BoxFit.fill,
                      repeat: false,
                      controller: iconAnimations[iconIndex],
                    ),
                  ),
                ),
              ),
            ),
          );
        });
  }
}

class IndicatorPainter extends CustomPainter {
  final double _height1;
  final double _height2;
  final double _width1;
  final double _width2;

  IndicatorPainter(this._height1, this._height2, this._width1, this._width2);

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = selectedColor
      ..style = PaintingStyle.fill;

    var path = Path()
      ..moveTo(0.0, size.height)
      //
      ..cubicTo(size.width * .375, size.height * .9, size.width * _width1,
          size.height * _height2, size.width * .5, size.height * _height1)
      ..cubicTo(size.width * _width2, size.height * _height2, size.width * .625,
          size.height * .9, size.width, size.height)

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
      ..addOval(Rect.fromCenter(
          center: Offset(size.width / 2, size.height / 2),
          width: size.width,
          height: size.height))
      ..close();
    canvas.drawPath(circle, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class TestPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = Colors.white
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 4.0
      ..style = PaintingStyle.stroke;

    var path = Path()
      ..moveTo(0.0, size.height * .1)
      ..lineTo(size.width * .375, size.height * .1)
      ..lineTo(size.width * .5625, size.height * .3125)
      ..lineTo(size.width, size.height * .3125)
      ..lineTo(size.width, size.height * 0.9)
      ..lineTo(0.0, size.height * .9)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
