import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomAppBar6 extends StatefulWidget {
  const BottomAppBar6({Key? key}) : super(key: key);

  @override
  State<BottomAppBar6> createState() => _BottomAppBarState6();
}

double iconSize = 0.0;
Color disabledColor = const Color(0xFFCECECE);


class _BottomAppBarState6 extends State<BottomAppBar6>
    with SingleTickerProviderStateMixin {

  // Mono-Outlined Icons
  List<Tab> tabs = [
    Tab(const Color(0xFFF56E76), CupertinoIcons.house_alt, 'Home'),
    Tab(const Color(0xFFF56E76), CupertinoIcons.heart, 'Favorites'),
    Tab(const Color(0xFFF56E76), CupertinoIcons.bell, 'Notifications'),
    Tab(const Color(0xFFF56E76), CupertinoIcons.person, 'Profile'),
  ];

  // Multi-Fill Icons
  // List<Tab> tabs = [
  //   Tab(const Color(0xFFFFDC6D), CupertinoIcons.house_alt_fill, 'Home'),
  //   Tab(const Color(0xFFFA574C), CupertinoIcons.heart_fill, 'Favorites'),
  //   Tab(const Color(0xFF42CA79), CupertinoIcons.bell_fill, 'Notifications'),
  //   Tab(const Color(0xFF6C46CE), CupertinoIcons.person_fill, 'Profile'),
  // ];
  int currentIndex = 0;
  Size? screenSize;
  late AnimationController animationController;
  late Animation animation;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(vsync: this , duration: const Duration(milliseconds: 600));
    animation = CurvedAnimation(parent: animationController, curve: SineCurve());
    animationController.addListener(() {
      if(animationController.isCompleted){
        animationController.reset();
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    if(screenSize == null) {
      screenSize = MediaQuery
          .of(context)
          .size;
      iconSize = screenSize!.width / 15;
    }
    return Stack(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeOutQuad,
          color: tabs[currentIndex].color,
        ),
        Transform.scale(
          scale: 0.75,
          child: Align(
            alignment: Alignment.center,
            child: Container(
              height: screenSize!.height * 0.1,
              // Show
              // height: screenSize!.height * 0.5,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(
                     Radius.circular(iconSize / 1.5),
                  ),
                  color: Colors.white,


              ),
              child: Stack(alignment: Alignment.center, children: [
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children:
                        List.generate(tabs.length, (index) => tabIcon(index))),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children:
                    List.generate(tabs.length, (index) => tabText(index))),
              ]),
            ),
          ),
        ),
      ],
    );
  }


  Widget tabIcon(int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          currentIndex = index;
        });
        animationController.forward();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeOutQuad,
        padding: EdgeInsets.symmetric(vertical: iconSize / 4, horizontal: iconSize / 2),
        decoration: BoxDecoration(
            color: tabs[index]
                .color
                .withOpacity(index == currentIndex ? 0.2 : 0.0),
            borderRadius: BorderRadius.circular(iconSize)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            AnimatedBuilder(
              animation: animation,
              builder: (context, child) => Transform.scale(
                scale: 1.0 + ((index == currentIndex ? animation.value > 0 ? 0.1: 0.25:0.0) * animation.value),
                child: child,
              ),
              child: IconAnimated(
                icon: tabs[index].icon,
                color: index == currentIndex ? tabs[index].color : disabledColor,
                size: iconSize,
              ),
            ),
            AnimatedPadding(
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutQuart,
              padding: EdgeInsets.symmetric(horizontal: index == currentIndex ? iconSize / 2 : 0.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOutQuart,
                    style: GoogleFonts.montserrat(
                      color: Colors.transparent,
                      fontWeight: FontWeight.w600,
                      fontSize: index == currentIndex ? iconSize / 2.5 : 0.0,
                    ),
                    child: Text(
                      tabs[index].title,
                    ),
                  ),

                ],
              ),
            )
          ],
        ),
      ),
    );
  }


  Widget tabText(int index) {
    return IgnorePointer(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: iconSize / 4, horizontal: iconSize / 2),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(
              tabs[index].icon,
              color: Colors.transparent,
              size: iconSize,
            ),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: index == currentIndex ? iconSize / 2 : 0.0),
              child:index == currentIndex?
                TextToCharacters(text: tabs[index].title , color: tabs[index].color,):SizedBox(),
            )
          ],
        ),
      ),
    );
  }
}


class IconAnimated extends StatefulWidget {
  final Color color;
  final IconData icon;
  final double size;
  const IconAnimated({required this.color ,required this.icon , required this.size, super.key});

  @override
  State<IconAnimated> createState() => _IconAnimatedState();
}

class _IconAnimatedState extends State<IconAnimated> with SingleTickerProviderStateMixin{
  late AnimationController animationController;
  late Animation animation;
  Color prevColor = disabledColor;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    animation = ColorTween(begin: prevColor, end: prevColor).animate(animationController);
  }

  @override
  Widget build(BuildContext context) {
    if(prevColor != widget.color){
      animation = ColorTween(begin: prevColor, end: widget.color).animate(animationController);
      animationController.forward(from: 0.0);
      prevColor = widget.color;
    }
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) =>  Icon(
        widget.icon,
        color: animation.value,
        size: widget.size,
      ),
    );
  }
}


class SineCurve extends Curve{
  @override
  double transformInternal(double t) => -sin(2 * pi * t);
}

class Tab {
  final Color color;
  final IconData icon;
  final String title;

  Tab(this.color, this.icon, this.title);
}


class TextToCharacters extends StatelessWidget {
  final String text;
  final Color color;
  const TextToCharacters({required this.text , required this.color, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        text.length,
            (index) => FutureBuilder(
          future: Future.delayed(Duration(milliseconds: ((200 ~/ text.length) * index)+ 200) ),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              return TweenAnimationBuilder(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOutBack,
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: Text(
                      text[index],
                          style: GoogleFonts.montserrat(
                            color:color,
                            fontWeight: FontWeight.w600,
                            fontSize: iconSize / 2.5,
                          ),
                    ),
                  );
                },
              );
            } else {
              return Text(
                text[index],
                style: GoogleFonts.montserrat(
                  color:Colors.transparent,
                  fontWeight: FontWeight.w600,
                  fontSize: iconSize / 2.5,
                ),
              );
            }
          },
        ),
      ),
    );
  }
}

