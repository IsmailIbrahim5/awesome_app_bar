import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rive/rive.dart';

class BottomAppBar10 extends StatefulWidget {
  final Size screenSize;
  const BottomAppBar10(this.screenSize, {super.key});
  @override
  State<BottomAppBar10> createState() => _BottomAppBarState10();
}

double iconSize = 0.0;

class _BottomAppBarState10 extends State<BottomAppBar10>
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
  late Animation<double> curvePointAnimation;

  late AnimationController indicatorAnimationCon;
  late Animation<double> indicatorAnimation;

  late AnimationController indexAnimationCon;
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
        curve: Curves.easeInOut,));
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
    iconSize = widget.screenSize.width / 14;
    return Stack(
      children: [
        Container(decoration: const BoxDecoration(color: Color(0xFFFF0035))),
        Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            height: widget.screenSize.height * 0.08,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: AnimatedBuilder(
                    animation: curvePointAnimation,
                    builder: (context, _) => Transform.translate(
                      offset: Offset(curvePointAnimation.value - iconSize,
                          -24.0 - (indicatorAnimation.value * -64)),
                      child: Container(
                        width: iconSize * 2,
                        height: iconSize * 2,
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
                            ]),
                        child: Center(
                            child: SizedBox(
                                width: iconSize,
                                height: iconSize,
                                child: _artBoards.isNotEmpty
                                    ? Rive(
                                        artboard: _artBoards[iconFileIndex],
                                      )
                                    : Container())),
                      ),
                    ),
                  ),
                ),
                AnimatedBuilder(
                  animation: curvePointAnimation,
                  builder: (context, child) => CustomPaint(
                    painter: NavigationBarPainter(curvePointAnimation.value),
                    size:
                        Size(double.infinity, widget.screenSize.height * 0.08),
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0.0, 4.0),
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
    var translation = renderObject.localToGlobal(const Offset(24.0 / 2, 0.0));
    curvePoint = translation.dx;
    return curvePoint;
  }

  Widget tabIcon(int iconIndex) => GestureDetector(
        onTap: () => animateIndicator(iconIndex),
        child: Stack(alignment: Alignment.bottomCenter, children: [
          AnimatedPadding(
            padding:
                EdgeInsets.only(top: iconIndex == currentIndex ? iconSize : 0.0),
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
