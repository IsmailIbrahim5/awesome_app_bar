import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomAppBar7 extends StatefulWidget {
  const BottomAppBar7({Key? key}) : super(key: key);

  @override
  State<BottomAppBar7> createState() => _BottomAppBarState7();
}

class _BottomAppBarState7 extends State<BottomAppBar7>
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
    Color(0xFFDD2B2B),
    Color(0xFF2BC8DD),
    Color(0xFFFA574C),

  ];
  late List<GlobalKey> tabKeys;
  late int index;
  late int index1;
  int currentIndex = 0;
  late double curvePoint = 0.0;
  double startingPoint = 0.0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    index = 0;
    index1 = 0;
    tabKeys = [];
    Size screenSize = MediaQuery.of(context).size;
    return Stack(
      children: [

        AnimatedContainer(
            duration: Duration(milliseconds: 200),
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
                color: colors[currentIndex]
            )
        ),

        Align(
          alignment: Alignment.center,
          child:WavyText(
            text: "Notifications",
            style: GoogleFonts.montserrat(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize:  42.0,
            ),
            shown: 1 == currentIndex,
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: screenSize.height * 0.07,
            margin: EdgeInsets.all(8.0),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(screenSize.height * 0.08 / 2),
                boxShadow: [
                  BoxShadow(
                      color: Color(0xFFF8DCFF).withOpacity(0.2),
                      blurRadius: 1,
                      spreadRadius: 1)
                ],
                color: Colors.white),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TabIcon(
                    icon: CupertinoIcons.square_grid_2x2, title: "Menu"),
                TabIcon(icon: CupertinoIcons.heart, title: "Favorites"),
                TabIcon(
                    icon: CupertinoIcons.bell, title: "Notifications"),
                TabIcon(icon: CupertinoIcons.person, title: "Profile"),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void animateIndicator(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  Widget TabIcon({icon, title}) {
    int iconIndex = index++;
    return GestureDetector(
      onTap: () {
        animateIndicator(iconIndex);
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedOpacity(
            opacity:  iconIndex == currentIndex ? 0.0 : 1.0,
            duration: Duration(milliseconds: 200),
            curve: Curves.easeOutQuad,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 200),
              curve: Curves.easeInOutQuad,
              padding: EdgeInsets.only(bottom: iconIndex == currentIndex ? 72.0: 0.0),
              child: Icon(
                icon,
                color: iconIndex == currentIndex ? colors[iconIndex] : disabledColor,
                size: 24.0,
              ),
            ),
          ),
          AnimatedOpacity(
            opacity:  iconIndex == currentIndex ? 1.0 : 0.0,
            duration: Duration(milliseconds: 200),
            curve: Curves.easeOutQuad,
            child: WavyText(
              text: title,
              style: GoogleFonts.montserrat(
                color: colors[iconIndex],
                fontWeight: FontWeight.w800,
                fontSize:  12.0,
              ),
              shown: iconIndex == currentIndex,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedPadding(
              duration: Duration(milliseconds: 200),
              curve: Curves.easeInQuad,
              padding: EdgeInsets.only(bottom: currentIndex == iconIndex ? 12.0 : 0.0),
              child: AnimatedOpacity(
                duration: Duration(milliseconds: 200),
                curve: Curves.easeInQuad,
                opacity: currentIndex == iconIndex ? 1.0 : 0.0,
                child: Container(
                  width: 4.0,
                  height: 4.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors[iconIndex]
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

class WavyText extends StatefulWidget {
  String text;
  TextStyle style;
  bool shown;
  WavyText({Key? key , required this.text , required this.style , required this.shown}) : super(key: key);

  @override
  State<WavyText> createState() => _WavyTextState();
}

class _WavyTextState extends State<WavyText> with TickerProviderStateMixin{

  List<AnimationController> controllers = [];
  List<Animation<double>> animations = [];
  List<Widget> texts = [];


  @override
  void initState() {
    for (int i = 0 ; i < widget.text.length ; i++){
      controllers.add(
        AnimationController(vsync: this , duration: Duration(milliseconds: 200))
      );
      animations.add(
          Tween(begin: 1.0 , end: 0.0).animate(
            CurvedAnimation(parent: controllers[i], curve: Curves.easeInOut)
          )
      );
      texts.add(
          AnimatedBuilder(
            key: GlobalKey(),
            animation: animations[i],
            builder: (context, _) => Padding(
              padding: EdgeInsets.only(top:  animations[i].value * 72.0),
              child: Text(
                widget.text[i],
                style: widget.style,
        ),
            ),
          )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if(widget.shown && controllers[0].isDismissed)
      startAnimations();
    else if(!widget.shown && controllers[0].isCompleted)
      reverseAnimations();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: texts,
    );
  }

  void startAnimations(){
    for (int i = 0 ; i < controllers.length ; i++){
      Future.delayed(Duration(milliseconds: i * 15) , (){
        controllers[controllers.length - i - 1].forward();
      });
    }
  }

  void reverseAnimations(){
    for (int i = 0 ; i < controllers.length ; i++){
      Future.delayed(Duration(milliseconds: i * 15) , (){
        controllers[i].reverse();
      });
    }
  }
}
