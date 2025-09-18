import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomAppBar25 extends StatefulWidget {
  const BottomAppBar25({Key? key}) : super(key: key);

  @override
  State<BottomAppBar25> createState() => _BottomAppBarState25();
}

class _BottomAppBarState25 extends State<BottomAppBar25>
    with TickerProviderStateMixin {
  Color selectedColor =  Colors.orangeAccent;
  Color disabledColor = Colors.white12;
  late List<GlobalKey> tabKeys;
  late AnimationController stretchingAnimationCon;
  late Animation<double> stretchingAnimation;
  late int index;
  int currentIndex = 0;
  int cIndex = 0;
  late Size tabSize = Size(0.0 , 0.0);
  late double startX = 0.0;
  bool offset = false;

  @override
  void initState() {
    super.initState();
    stretchingAnimationCon =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300) , reverseDuration: Duration(milliseconds: 300));
    stretchingAnimation = Tween(begin: 0.0, end: 1.0).animate(CurvedAnimation(
        parent: stretchingAnimationCon,
        curve:Curves.easeInOutQuad,
    reverseCurve: Curves.easeInOutQuad,));
    stretchingAnimation.addListener(() {
      if(stretchingAnimation.isCompleted){
        setState(() {
          offset  = true;
          currentIndex = cIndex;
        });
        Future.delayed(Duration(milliseconds: 100) , (){
          stretchingAnimationCon.reverse();
        });
      }
      else if(stretchingAnimation.isDismissed){
        setState(() {
          offset  = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    index = 0;
    tabKeys = [];
    Size screenSize = MediaQuery.of(context).size;
    return Stack(
      children: [
      Container(color: Colors.black87,),
        Align(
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
                        tab(title: "Home"),
                        tab(title: "Menu"),
                        tab(title: "Notifications"),
                        tab(title: "Profile"),
                      ],
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Transform.translate(
                            offset: Offset(startX, 0.0),
                            child: AnimatedBuilder(
                              animation: stretchingAnimation,
                              builder: (context , _) => Transform.translate(
                                offset: Offset(offset ? (1 - stretchingAnimation.value) * tabSize.width : 0.0 , 0.0),
                                child: Container(
                                  width: stretchingAnimation.value * tabSize.width,
                                  height: tabSize.height,
                                  color: selectedColor,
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
        ),
      ],
    );
  }

  void animateIndicator(int index) {
    double x = getX(index);
    startX = x;
    setState(() {
      currentIndex = -1;
    });
    cIndex = index;
    stretchingAnimationCon.forward();
  }

  double getX(int index) {
    final RenderBox renderObject =
    tabKeys[index].currentContext?.findRenderObject() as RenderBox;
    var size = renderObject.size;
    setState(() {
      tabSize = size;
    });
    var translation = renderObject.localToGlobal(Offset.zero);
    debugPrint('${translation.dx}');
    return translation.dx;
  }

  Widget tab({title}) {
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
              duration: const Duration(milliseconds: 200),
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