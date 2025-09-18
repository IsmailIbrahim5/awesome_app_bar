import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomAppBar2 extends StatefulWidget {
  const BottomAppBar2({Key? key}) : super(key: key);

  @override
  State<BottomAppBar2> createState() => _BottomAppBarState2();
}

class _BottomAppBarState2 extends State<BottomAppBar2>
    with TickerProviderStateMixin {
  Color selectedColor =  Colors.orangeAccent;
  Color disabledColor = Colors.white12;
  late List<GlobalKey> tabKeys;
  late AnimationController tabIndicatorAnimationCon;
  late AnimationController stretchingAnimationCon;
  late Animation tabIndicatorAnimation;
  late Animation<double> stretchingAnimation;
  late Tween<double> tabIndicatorTween;
  bool forward = true;
  late int index;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    tabIndicatorAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    tabIndicatorTween = Tween(begin: 0.0, end: 0.0);
    tabIndicatorAnimation = tabIndicatorTween.animate(CurvedAnimation(
        parent: tabIndicatorAnimationCon,
        curve: Curves.easeInOutQuad));
    stretchingAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    stretchingAnimation = Tween(begin: 0.0, end: 1.0).animate(CurvedAnimation(
        parent: stretchingAnimationCon,
        curve:Curves.easeInOutQuad,
    reverseCurve: Curves.easeOutQuad));
    stretchingAnimation.addListener(() {
      if(stretchingAnimation.isCompleted){
        stretchingAnimationCon.reverse();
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
    index = 0;
    tabKeys = [];
    Size screenSize = MediaQuery.of(context).size;
    return Stack(
      children:[ Container(color: Colors.black87,), Align(
        alignment: Alignment.topCenter,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 32.0 , bottom: 4.0 , left: 12.0 , right: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.menu_rounded,
                    color: Colors.white,
                    size: 28.0,
                  ),
                  Text(
                    "App Name",
                    style: GoogleFonts.roboto(
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      fontSize: 32.0
                    ),
                  ),
                  Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Icon(
                        CupertinoIcons.archivebox,
                        color: Colors.white,
                        size: 28.0,
                      ),
                      Container(
                        width: 12.0,
                        height: 12.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selectedColor,
                        ),
                        child: Center(
                          child: Text(
                            '2',
                            style: TextStyle(
                              fontSize: 10.0,
                              color: Colors.white,
                              fontWeight: FontWeight.w900
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: screenSize.height * 0.08,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Tab(title: "Home"),
                      Tab(title: "Menu"),
                      Tab(title: "Notifications"),
                      Tab(title: "Profile"),
                    ],
                  ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: AnimatedBuilder(
                      animation: tabIndicatorAnimation,
                      builder: (context, _) => Transform.translate(
                        offset: Offset(tabIndicatorAnimation.value   , -8.0),
                        child: AnimatedBuilder(
                          animation: stretchingAnimation,
                          builder: (context , _) => Transform.translate(
                            offset: Offset(forward ? stretchingAnimation.value * -46.0 : 0.0, 0.0),
                            child: Container(
                              width: 8 + (stretchingAnimation.value * 46),
                              height: 8,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                color: selectedColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      )],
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
      forward = currentIndex < index;
      currentIndex = index;
    });
    stretchingAnimationCon.forward();
  }

  double getX(int index) {
    final RenderBox renderObject =
    tabKeys[index].currentContext?.findRenderObject() as RenderBox;
    var size = renderObject.size;
    var translation = renderObject.localToGlobal(Offset((size.width / 2) - 4.0, 0.0));
    debugPrint('${translation.dx}');
    return translation.dx;
  }

  Widget Tab({title}) {
    tabKeys.add(GlobalKey());
    int iconIndex = index++;
    return GestureDetector(
      onTap: () {
        animateIndicator(iconIndex);
      },
      child: Stack(
        children:[
          Container(
          key: tabKeys[iconIndex],
          child: Text(
            title,
            style: GoogleFonts.montserrat(
                fontSize: 14.0,
                color: Colors.transparent,
                fontWeight: FontWeight.w700
            ),
          ),
        ),
          AnimatedDefaultTextStyle(
            duration: Duration(milliseconds: 200),
            curve: Curves.ease,
            style: GoogleFonts.montserrat(
                fontSize: 14.0,
                color: iconIndex == currentIndex ? selectedColor : disabledColor,
                fontWeight: FontWeight.w700
            ),
            child: Text(
              title,
            ),
          ),
      ]
      ),
    );
  }
}