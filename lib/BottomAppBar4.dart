import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomAppBar4 extends StatefulWidget {
  const BottomAppBar4({Key? key}) : super(key: key);

  @override
  State<BottomAppBar4> createState() => _BottomAppBarState4();
}

class _BottomAppBarState4 extends State<BottomAppBar4>
    with TickerProviderStateMixin {
  Color selectedColor = const Color(0xFFFFFFFF);
  Color disabledColor = const Color(0xFFD6CED6);
  List<Color> colors = [
    Color(0xFF6F09F7),
    Color(0xFFFA574C),
    Color(0xFF2BC8DD),
    Color(0xFF4C50FA),
    Color(0xFFFFBB00),

  ];
  late List<GlobalKey> tabKeys;
  late AnimationController tabIndicatorAnimationCon;
  late Animation tabIndicatorAnimation;
  late Tween<double> tabIndicatorTween;
  bool forward = true;
  late int index;
  int currentIndex = 0;
  late Size screenSize;
  @override
  void initState() {
    super.initState();
    tabIndicatorAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    tabIndicatorTween = Tween(begin: 0.0, end: 0.0);
    tabIndicatorAnimation = tabIndicatorTween.animate(CurvedAnimation(
        parent: tabIndicatorAnimationCon,
        curve: Curves.easeOutBack));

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
     screenSize = MediaQuery.of(context).size;
    return Stack(
      children: [
        AnimatedContainer(
            duration: Duration(milliseconds: 200),
            width: double.infinity,
            height: double.infinity,
                color: colors[currentIndex]
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            height: screenSize.height * 0.08 + ((screenSize.height * 0.08) / 2),
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: screenSize.height * 0.08,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(8.0),
                      ),
                      boxShadow: [
                        BoxShadow(
                            color: Color(0xFFF8DCFF).withOpacity(0.2),
                            blurRadius: 4,
                            spreadRadius: 4)
                      ],
                      color: Colors.white),
                ),

                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: AnimatedBuilder(
                        animation: tabIndicatorAnimation,
                        builder: (context , _) => Transform.translate(
                          offset: Offset(tabIndicatorAnimation.value -  ((screenSize.height * 0.08)/2) + 1.0, 0.0),
                          child: Container(
                            height: screenSize.height * 0.08 ,
                            width: screenSize.height * 0.08,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                            ),
                            child: Transform.scale(
                              scale: 0.9,
                              child: AnimatedContainer(
                                duration: Duration(milliseconds: 300),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: colors[currentIndex],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        TabIcon(icon: CupertinoIcons.house_alt_fill , title: "Home"),
                        TabIcon(icon: CupertinoIcons.square_grid_2x2_fill , title: "Menu"),
                        TabIcon(icon: CupertinoIcons.heart_fill , title: "Favorites"),
                        TabIcon(icon: CupertinoIcons.bell_fill ,title:  "Notifications"),
                        TabIcon(icon: CupertinoIcons.person_fill ,title:  "Profile"),
                      ],
                    ),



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
    tabIndicatorAnimationCon.reset();
    tabIndicatorTween.end = x;
    tabIndicatorAnimationCon.forward();
    setState(() {
      forward = currentIndex < index;
      currentIndex = index;
    });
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
        alignment: Alignment.center,
        children: [
          AnimatedPadding(
            padding: EdgeInsets.only(bottom:  iconIndex == currentIndex ? ((screenSize.height * 0.08) / 2) : 0.0,
                                      top:  iconIndex == currentIndex ? 0.0 : ((screenSize.height * 0.08) / 2)),
            duration: Duration(milliseconds: 300),
            curve: Curves.easeOutBack,
            child: AnimatedScale(
              scale: iconIndex == currentIndex ? 1.4 : 1.0,
              duration: Duration(milliseconds: 300),
              curve: Curves.easeOutBack,
              child: Container(
                alignment: Alignment.center,
                key: tabKeys[iconIndex],
                child: Icon(
                  icon,
                  color: iconIndex == currentIndex ? selectedColor : disabledColor,
                  size: 28.0,
                ),
              ),
            ),
          ),
          AnimatedOpacity(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeOutBack,
            opacity: iconIndex == currentIndex ? 1.0 : 0.0,
            child: AnimatedPadding(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeOutBack,
              padding:  EdgeInsets.only(bottom: iconIndex == currentIndex ? 12.0 : 0.0),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  width: (screenSize.height * 0.08),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      title,
                      maxLines: 1,
                      style: GoogleFonts.robotoCondensed(
                        fontSize: 16.0,
                        color: colors[iconIndex]
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}