import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rive/rive.dart';

class BottomAppBar10Show extends StatefulWidget {
  final Size screenSize;
  const BottomAppBar10Show(this.screenSize, {super.key});
  @override
  State<BottomAppBar10Show> createState() => _BottomAppBarState10Show();
}

class _BottomAppBarState10Show extends State<BottomAppBar10Show>
    with TickerProviderStateMixin {
  final List<GlobalKey> tabKeys = [];
  final List<String> fileNames = [
    "assets/categories.riv",
    "assets/menu.riv",
    "assets/communications.riv",
    "assets/collection.riv",
    "assets/profile.riv",
  ];
  final List<StateMachineController> _controllers = [];
  final List<Artboard> _artBoards = [];
  late AnimationController curvePointAnimationCon;
  late AnimationController indicatorAnimationCon;
  late AnimationController indexAnimationCon;
  late Animation<double> curvePointAnimation;
  late Animation<double> indicatorAnimation;
  late Animation<double> indexAnimation;
  late Tween<double> curvePointTween;
  late Tween<double> indexTween;
  double curvePoint = 0.0;
  int currentIndex = 0;
  int indexDiff = 0;
  int iconFileIndex = 0;
  @override
  void initState() {
    super.initState();

    _loadRiveFiles();

    curvePointAnimationCon = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    curvePointTween = Tween(begin: 0.0, end: 0.0);
    curvePointAnimation = curvePointTween.animate(CurvedAnimation(
        parent: curvePointAnimationCon, curve: Curves.easeOutCubic));

    indicatorAnimationCon = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 150),
        reverseDuration: const Duration(milliseconds: 250));
    indicatorAnimation = Tween(begin: 0.0, end: 1.0).animate(CurvedAnimation(
        parent: indicatorAnimationCon,
        curve: Curves.easeInOut,
        reverseCurve: Curves.easeInOut));
    indicatorAnimationCon.addListener(() {
      if (indicatorAnimationCon.isCompleted) {
        indicatorAnimationCon.reverse();
        iconFileIndex = indexTween.end!.round();
        Future.delayed(
          const Duration(milliseconds: 100),
          () => _controllers[iconFileIndex].setInputValue(
              _controllers[iconFileIndex].stateMachine.inputs[0].id, true),
        );
      }
    });

    indexAnimationCon = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    indexTween = Tween(begin: 0.0, end: 0.0);
    indexAnimation = indexTween.animate(
        CurvedAnimation(parent: indexAnimationCon, curve: Curves.easeOutCubic));
    indexAnimation.addListener(() {
      setState(() {
        currentIndex = indexAnimation.value.round();
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        curvePointTween.begin = curvePointTween.end = curvePoint = getX(0);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(decoration: const BoxDecoration(color: Color(0xFFFF0035))),
        Align(
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 700.0),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 12.0),
                  child: SizedBox(
                    height: widget.screenSize.height * 0.07,
                    child: Transform.translate(
                      offset: const Offset(0.0 , 8.0),
                      child: Transform.scale(
                        scale: 1.02,
                        child: Stack(
                          children: [
                            Container(
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: AnimatedBuilder(
                              animation: curvePointAnimation,
                              builder: (context, child) => CustomPaint(
                                painter: NavigationBarPainterWithShadow(curvePointAnimation.value),
                                size:
                                    Size(double.infinity, widget.screenSize.height * 0.07),
                              ),
                            ),
                      ),
                        BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 5.0,
                            sigmaY: 5.0,
                          ),
                          child: Container(
                            color: Colors.transparent,
                          ),
                        )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  height: widget.screenSize.height * 0.07 + 24.0,
                  clipBehavior: Clip.antiAlias,
                  width: widget.screenSize.width,
                  decoration: BoxDecoration(
                    color: Colors.transparent
                  ),
                  margin: EdgeInsets.only(bottom: 12.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: AnimatedBuilder(
                      animation: curvePointAnimation,
                      builder: (context, _) => Transform.translate(
                        offset: Offset(curvePointAnimation.value - 27.5,
                            -24.0 - (indicatorAnimation.value * -64) + 12.0),
                        child: Container(
                          width: 55.0,
                          height: 55.0,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  offset: const Offset(0.0, 2.0),
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                )
                              ]
                          ),

                          child: Center(
                              child: SizedBox(
                                  width: 28.0,
                                  height: 28.0,
                                  child: _artBoards.isNotEmpty
                                      ? Rive(
                                    artboard: _artBoards[iconFileIndex],
                                  )
                                      : Container())),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 12.0),

                  child: Container(
                    height: widget.screenSize.height * 0.07,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: AnimatedBuilder(
                      animation: curvePointAnimation,
                      builder: (context, child) => CustomPaint(
                        painter: NavigationBarPainter(curvePointAnimation.value),
                        size:
                        Size(double.infinity, widget.screenSize.height * 0.07),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: widget.screenSize.height * 0.07,
                  child: Transform.translate(
                    offset: const Offset(0.0, 8.0),
                    child: LayoutBuilder(
                      builder: (_, __) {
                        List<Widget> tabIcons = [];
                        for (int i = 0; i < fileNames.length; i++) {
                          tabKeys.add(GlobalKey());
                          tabIcons.add(tabIcon(i));
                        }
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: tabIcons,
                        );
                      },
                    ),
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
    indexDiff = (index - currentIndex).abs();
    _controllers[currentIndex].setInputValue(
        _controllers[currentIndex].stateMachine.inputs[0].id, false);
    curvePointTween.begin = curvePointTween.end;
    curvePointTween.end = getX(index);
    indexTween.begin = currentIndex.toDouble();
    indexTween.end = index.toDouble();
    indexAnimationCon.reset();
    curvePointAnimationCon.reset();
    curvePointAnimationCon.forward();
    indicatorAnimationCon.forward();
    indexAnimationCon.forward();
  }

  double getX(int index) {
    final RenderBox renderObject =
        tabKeys[index].currentContext?.findRenderObject() as RenderBox;
    var translation = renderObject.localToGlobal(const Offset(0.0, 0.0));
    curvePoint = translation.dx /2.5 - (50.0 * 2.5);
    print(curvePoint);
    return curvePoint;
  }

  Widget tabIcon(int iconIndex) => GestureDetector(
        onTap: () => animateIndicator(iconIndex),
        child: Stack(alignment: Alignment.bottomCenter, children: [
          AnimatedPadding(
            padding:
                EdgeInsets.only(top: iconIndex == currentIndex ? 28.0 : 0.0),
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            child: AnimatedOpacity(
              curve: iconIndex == currentIndex
                  ? Curves.easeOutExpo
                  : Curves.easeInCirc,
              duration: iconIndex == currentIndex
                  ? Duration(milliseconds: (fileNames.length - indexDiff) * 10)
                  : const Duration(milliseconds: 200),
              opacity: iconIndex == currentIndex ? 0.0 : 1.0,
              child: Container(
                  key: tabKeys[iconIndex],
                  child: SizedBox(
                    width: 28.0,
                    height: 28.0,
                    child: _artBoards.length == fileNames.length
                        ? Rive(
                            artboard: _artBoards[iconIndex],
                          )
                        : Container(),
                  )),
            ),
          )
        ]),
      );

  void _loadRiveFiles() async {
    for (int i = 0; i < fileNames.length; i++) {
      final bytes = await rootBundle.load(fileNames[i]);
      RiveFile rFile = RiveFile.import(bytes);
      _artBoards.add(rFile.mainArtboard);
      _controllers.add(StateMachineController.fromArtboard(
          _artBoards[i], 'State Machine 1')!);
      _artBoards[i].addController(_controllers[i]);
    }
    setState(() {
      _controllers.first
          .setInputValue(_controllers.first.stateMachine.inputs.first.id, true);
    });
  }
}

class NavigationBarPainter extends CustomPainter {
  final double _curvePoint;
  NavigationBarPainter(this._curvePoint);
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    var path = Path()
      ..moveTo(0.0, size.height)
      ..lineTo(0.0, 0.0)
      ..lineTo(_curvePoint - 60.0, 0.0)
      ..cubicTo(
          _curvePoint - 25, 0.0, _curvePoint - 37.5, 45.0, _curvePoint, 45.0)
      ..cubicTo(_curvePoint + 37.5, 45.0, _curvePoint + 25.0, 0.0,
          _curvePoint + 60.0, 0.0)
      ..lineTo(size.width, 0.0)
      ..lineTo(size.width, size.height)
      ..close();


    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}



class NavigationBarPainterWithShadow extends CustomPainter {
  final double _curvePoint;
  NavigationBarPainterWithShadow(this._curvePoint);
  @override
  void paint(Canvas canvas, Size size) {
    Paint shadowPaint = Paint()
      ..color = Colors.black26
      ..style = PaintingStyle.fill;

    var path = Path()
      ..moveTo(0.0, size.height)
      ..lineTo(0.0, 0.0)
      ..lineTo(_curvePoint - 60.0, 0.0)
      ..cubicTo(
          _curvePoint - 25, 0.0, _curvePoint - 37.5, 45.0, _curvePoint, 45.0)
      ..cubicTo(_curvePoint + 37.5, 45.0, _curvePoint + 25.0, 0.0,
          _curvePoint + 60.0, 0.0)
      ..lineTo(size.width, 0.0)
      ..lineTo(size.width, size.height)
      ..close();


    canvas.drawPath(path, shadowPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}