import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rive/rive.dart';

class BottomAppBar9 extends StatefulWidget {
  const BottomAppBar9({Key? key}) : super(key: key);

  @override
  State<BottomAppBar9> createState() => _BottomAppBar9State();
}

class _BottomAppBar9State extends State<BottomAppBar9>
    with TickerProviderStateMixin {
  Color selectedColor = const Color(0xFF454CD9);
  Color disabledColor = const Color(0xFF2B2B2B);
  late List<GlobalKey> tabKeys;
  late AnimationController tabIndicatorAnimationCon;
  late AnimationController squeezingAnimationCon;
  late Animation tabIndicatorAnimation;
  late Animation<double> squeezingAnimation;
  late Tween<double> tabIndicatorTween;
  bool forward = true;
  late int index;
  int currentIndex = 0;

  final List<String> fileNames = [
    "assets/categories.riv",
    "assets/menu.riv",
    "assets/communications.riv",
    "assets/collection.riv",
    "assets/profile.riv",
  ];
  late final List<StateMachineController> _controllers;
  late final List<Artboard> _artboards ;
  int selected = 0;
  @override
  void initState() {
    super.initState();
    _controllers = <StateMachineController>[];
    _artboards = <Artboard>[];
    _loadRiveFiles();
    tabIndicatorAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    tabIndicatorTween = Tween(begin: 0.0, end: 0.0);
    tabIndicatorAnimation = tabIndicatorTween.animate(CurvedAnimation(
        parent: tabIndicatorAnimationCon,
        curve: Curves.easeInOutBack));
    squeezingAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 150));
    squeezingAnimation = Tween(begin: 1.0, end: 0.0).animate(CurvedAnimation(
        parent: squeezingAnimationCon,
        curve:Curves.easeOut, reverseCurve: Curves.easeIn));
    squeezingAnimation.addListener(() {
      if(squeezingAnimation.isCompleted){
        squeezingAnimationCon.reverse();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        tabIndicatorTween.begin = tabIndicatorTween.end = getX(0);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    index = 0;
    tabKeys = [];
    return Align(
      alignment: Alignment.bottomCenter,
      child:  Container(
        height: screenSize.height * 0.08,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                 InkWell(
                   onTap: ()=>select(0),
                   child: SizedBox(
                    width: 28.0,
                      height: 28.0,
                      child:  _artboards.isNotEmpty? Rive(
                        artboard: _artboards[0],
                      ) : Container(),
                   ),
                 ),

                InkWell(
                  onTap: ()=>select(1),
                  child: SizedBox(
                    width: 28.0,
                    height: 28.0,
                    child:  _artboards.isNotEmpty ? Rive(
                      artboard: _artboards[1],
                    ) : Container(),
                  ),
                ),
                InkWell(
                  onTap: ()=>select(2),
                  child: SizedBox(
                    width: 28.0,
                    height: 28.0,
                    child:  _artboards.isNotEmpty ? Rive(
                      artboard: _artboards[2],
                    ) : Container(),
                  ),
                ),
                InkWell(
                  onTap: ()=>select(3),
                  child: SizedBox(
                    width: 28.0,
                    height: 28.0,
                    child:  _artboards.isNotEmpty ? Rive(
                      artboard: _artboards[3],
                    ) : Container(),
                  ),
                ),
                InkWell(
                  onTap: ()=>select(4),
                  child: SizedBox(
                    width: 28.0,
                    height: 28.0,
                    child:  _artboards.isNotEmpty ? Rive(
                      artboard: _artboards[4],
                    ) : Container(),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: AnimatedBuilder(
                animation: tabIndicatorAnimation,
                builder: (context, _) => Transform.translate(
                  offset: Offset(tabIndicatorAnimation.value, -4.0),
                  child: Container(
                    width: 50,
                    height: 4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.0),
                      color: Color(0xFF454CD9),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  void animateIndicator(int index) {
    double x = getX(index);
    tabIndicatorTween.end! < x ? forward = true : forward = false;
    tabIndicatorTween.begin = tabIndicatorTween.end;
    tabIndicatorAnimationCon.reset();
    tabIndicatorTween.end = x;
    tabIndicatorAnimationCon.forward();
    setState(() {
      currentIndex = index;
    });
    squeezingAnimationCon.forward();
  }

  double getX(int index) {
    final RenderBox renderObject =
    tabKeys[index].currentContext?.findRenderObject() as RenderBox;
    var translation = renderObject.localToGlobal(const Offset(-22 / 2, 0.0));
    debugPrint('${translation.dx}');
    return translation.dx;
  }

  Widget TabIcon({icon}) {
    tabKeys.add(GlobalKey());
    int iconIndex = index++;
    return GestureDetector(
      onTap: () {
        animateIndicator(iconIndex);
      },
      child: Container(
        key: tabKeys[iconIndex],
        child: Icon(
          icon,
          color: selectedColor,
          size: 28.0,
        ),
      ),
    );
  }

  void _loadRiveFiles() async{
    for (int i = 0 ; i < fileNames.length ; i++) {
      final bytes = await rootBundle.load(fileNames[i]);
      RiveFile rFile = RiveFile.import(bytes);
      _artboards.add(rFile.mainArtboard);
      _controllers.add(StateMachineController.fromArtboard(_artboards[i], 'State Machine 1')!);
      if(_controllers[i] != null)
        _artboards[i].addController(_controllers[i]);
      print(i);
  }
    setState(() {

    });
  }

  void select(int index) {
    _controllers[selected].setInputValue(_controllers[selected].stateMachine.inputs[0].id, false);
    selected = index;
    _controllers[selected].setInputValue(_controllers[selected].stateMachine.inputs[0].id, true);
  }
}

