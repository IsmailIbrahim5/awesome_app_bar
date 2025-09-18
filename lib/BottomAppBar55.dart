import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rive/rive.dart';

import 'main.dart';

int indexDiff = 0;

class BottomAppBar55 extends StatefulWidget {
  const BottomAppBar55({Key? key}) : super(key: key);

  @override
  State<BottomAppBar55> createState() => _BottomAppBarState55();
}

class _BottomAppBarState55 extends State<BottomAppBar55>
    with TickerProviderStateMixin {
  Color selectedColor = const Color(0xBFFFBB00);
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
  int lastIndex = 0;

  final List<String> fileNames = [
    "assets/categories.riv",
    "assets/menu.riv",
    "assets/communications.riv",
    "assets/collection.riv",
    "assets/profile.riv",
  ];
   late final List<StateMachineController> _controllers = [];
  late final List<Artboard> _artboards = [];
  late final List<Artboard> _animatedArtboards  = [];
  @override
  void initState() {
    super.initState();
    _loadRiveFiles();
    tabIndicatorAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    tabIndicatorTween = Tween(begin: 0.0, end: 0.0);
    tabIndicatorAnimation = tabIndicatorTween.animate(CurvedAnimation(
        parent: tabIndicatorAnimationCon, curve: Curves.easeOutQuart));

    tabIndicatorAnimation1Con =
        AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    tabIndicatorTween1 = Tween(begin: 0.0, end: 1.0);
    tabIndicatorAnimation1 = tabIndicatorTween1.animate(CurvedAnimation(
        parent: tabIndicatorAnimation1Con,
        curve: Curves.easeOutQuart,));
    tabIndicatorAnimation1Con.value = 1;
    tabIndicatorAnimation2Con =
        AnimationController(vsync: this, duration: Duration(milliseconds: 200));
    tabIndicatorTween2 = Tween(begin: 0.0, end: 0.0);
    tabIndicatorAnimation2 = tabIndicatorTween2.animate(tabIndicatorAnimation2Con);
    tabIndicatorAnimation2.addListener(() {
      setState((){
        currentIndex = tabIndicatorAnimation2.value.round();
      });
    });

    stretchingAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    stretchingAnimationTween = Tween(begin: 0.0, end: 0.0);
    stretchingAnimation = stretchingAnimationTween.animate(CurvedAnimation(
        parent: stretchingAnimationCon, curve: Curves.easeInOutQuad));
    stretchingAnimation.addListener(() {
      if (stretchingAnimation.isCompleted) {
        startingPoint = curvePoint;
        double? begin = stretchingAnimationTween.begin;
        stretchingAnimationTween.begin = startingPoint;
        stretchingAnimationTween.end = begin;
        stretchingAnimationCon.reverse();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        tabIndicatorTween.begin = tabIndicatorTween.end =
                stretchingAnimationTween.begin =
                    startingPoint = curvePoint = getX(0);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    index = 0;
    tabKeys = [];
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
          alignment: Alignment.bottomCenter,
          child: Container(
            height: screenSize!.height* 0.08,
            child: Stack(
              alignment: Alignment.center,
              children: [

                Align(
                  alignment: Alignment.centerLeft,
                  child: AnimatedBuilder(
                    animation: tabIndicatorAnimation1,
                    builder: (context, _) => Opacity(
                      opacity: tabIndicatorAnimation1.isDismissed ? 0.0 : 1.0,
                      child: Transform.translate(
                        offset: Offset(curvePoint - 27.5, tabIndicatorAnimation1.value * -24.0),
                        child: Container(
                          width: 55.0,
                          height: 55.0,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  offset: Offset(0.0 , 2.0),
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                )
                              ]
                          ),
                          child: Center(
                            child: SizedBox(
                              width: 28.0,
                              height: 28.0,
                              child:  _animatedArtboards.isNotEmpty? Rive(
                                artboard: _animatedArtboards[currentIndexNoAnim],
                              ):Container()
                            )
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                AnimatedBuilder(
                  animation: tabIndicatorAnimation,
                  builder: (context, child) =>  CustomPaint(
                        painter: ContainerPainter(tabIndicatorAnimation.value),
                        size: Size(double.infinity, screenSize!.height * 0.08),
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


                // Transform.translate(
                //   offset: Offset(0.0, 4.0),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //     children: [
                //       TabIcon(),
                //       TabIcon(),
                //       TabIcon(),
                //       TabIcon(),
                //       TabIcon(),
                //     ],
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void animateIndicator(int index) {
    _controllers[index].setInputValue(_controllers[index].stateMachine.inputs[0].id, true);
    double x = getX(index);
    tabIndicatorTween.end! < x ? forward = true : forward = false;
    tabIndicatorTween.begin = tabIndicatorTween.end;
    tabIndicatorTween2.begin = currentIndex.toDouble();
    tabIndicatorTween2.end = index.toDouble();
    tabIndicatorAnimationCon.reset();
    tabIndicatorAnimation1Con.reset();
    tabIndicatorAnimation2Con.reset();
    tabIndicatorTween.end = x;
    stretchingAnimationTween.end = x;
    tabIndicatorAnimationCon.forward();
    Future.delayed(Duration( milliseconds: 100) , (){
      tabIndicatorAnimation1Con.forward();
    });
    tabIndicatorAnimation2Con.forward();
    setState(() {
      forward = currentIndex < index;
      indexDiff = (index - currentIndex).abs();
      currentIndexNoAnim = index;
    });
    stretchingAnimationCon.forward();

  }

  double getX(int index) {
    final RenderBox renderObject =
        tabKeys[index].currentContext?.findRenderObject() as RenderBox;
    var translation = renderObject.localToGlobal(const Offset(24 / 2, 0.0));
    debugPrint('${translation.dx}');
    curvePoint = translation.dx;
    return translation.dx;
  }
  Widget TabIcon() {
    tabKeys.add(GlobalKey());
    int iconIndex = index++;
    return GestureDetector(
      onTap: () {
        _controllers[currentIndexNoAnim].init(
            _controllers[currentIndexNoAnim].core);
          animateIndicator(iconIndex);
      },
      child: Stack(alignment: Alignment.bottomCenter, children: [
        AnimatedOpacity(
          curve: Curves.easeOutQuart,
          duration: const Duration(milliseconds: 200),
          opacity: iconIndex == currentIndex ? 0.0 : 1.0,
          child: AnimatedPadding(
            padding:
                EdgeInsets.only(top: iconIndex == currentIndex ? 28.0 : 0.0),
            curve: Curves.easeOutQuart,
            duration: const Duration(milliseconds: 200),
            child: Container(
              key: tabKeys[iconIndex],
              child: Container(
                width: 28.0,
                height: 28.0,
                child:  _artboards.length == fileNames.length? Rive(
                  artboard: _artboards[iconIndex],
                ) : Container(),
              )
            ),
          ),
        )
      ]),
    );
  }
  void _loadRiveFiles() async{
    for (int i = 0 ; i < fileNames.length ; i++) {
      final bytes = await rootBundle.load(fileNames[i]);
      RiveFile rFile = RiveFile.import(bytes);
      final bytes2 = await rootBundle.load(fileNames[i]);
      RiveFile rFile2 = RiveFile.import(bytes2);
      _artboards.add(rFile.mainArtboard);
      _animatedArtboards.add(rFile.mainArtboard);
      StateMachineController? sController = StateMachineController.fromArtboard(_animatedArtboards[i], 'State Machine 1');
      if(sController!=null) {
        _controllers.add(sController);
        _animatedArtboards[i].addController(_controllers[i]);
      }
      print(i);
    }
    setState(() {

    });
  }

}

class ContainerPainter extends CustomPainter {
  final double _curvePoint;

  ContainerPainter(this._curvePoint);

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    var path = Path()
      ..moveTo(0.0, size.height)
      ..lineTo(0.0, 0.0)
      //
      ..lineTo(_curvePoint - 60.0, 0.0)
      ..cubicTo(
          _curvePoint - 25, 0.0, _curvePoint - 37.5, 45.0, _curvePoint, 45.0)
      ..cubicTo(_curvePoint + 37.5, 45.0, _curvePoint + 25.0, 0.0,
          _curvePoint + 60.0, 0.0)

      //
      ..lineTo(size.width, 0.0)
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
