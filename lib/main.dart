import 'package:awesome_app_bar/BottomAppBar25.dart';
import 'package:awesome_app_bar/BottomAppBar5.dart';
import 'package:awesome_app_bar/BottomAppBar9.dart';
import 'package:awesome_app_bar/fill_animated_icon.dart';
import 'package:awesome_app_bar/waterdrop_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'BottomAppBar1.dart';
import 'BottomAppBar10.dart';
import 'BottomAppBar10Show.dart';
import 'BottomAppBar2.dart';
import 'BottomAppBar3.dart';
import 'BottomAppBar4.dart';
import 'BottomAppBar6.dart';
import 'BottomAppBar7.dart';
import 'BottomAppBar8.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyApp(),
  ));
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual , overlays: []);

  // timeDilation = 20;
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  State<MyApp> createState() => _MyAppState();
}

late Size screenSize;

List<String> lottieFiles = [
  'assets/home_anim.json',
  'assets/heart_anim.json',
  'assets/chat_anim.json',
  'assets/folder_anim.json',

];
List<AnimationController> iconAnimations = [];
final List<Future<LottieComposition>> _compositions = [];
List<GlobalKey> tabKeys = [];

double iconSize = 0.0;
Color mainColor = Colors.blue;


class _MyAppState extends State<MyApp> with TickerProviderStateMixin{

  late AnimationController animationController1;
  late Animation animation1;

  late AnimationController animationController2;
  late Animation animation2;

  late AnimationController animationController3;
  late Animation animation3;



  late AnimationController dropController;
  late Animation dropAnimation;



  int indexTapped = 0;
  double value = 0.0;
  bool trigger = false;
  double offset = 0.0;
  int indexTappedAnimation = 0;


  @override
  void initState() {
    super.initState();
    animationController1 = AnimationController(vsync: this , duration: const Duration(milliseconds: 200))
    ..addListener(() {
      setState(() {
        value = trigger ?-animation1.value : animation1.value;
      });
      if(animationController1.isDismissed){
        trigger = !trigger;
        if(trigger){
          animationController1.forward();
          dropController.forward(from: 0.0);
          animationController2.forward();
        }
      }
      if(animationController1.isCompleted){
        animationController1.reverse();
      }
    });
    animation1 = Tween(begin: 0.0 , end: -1.0).animate(CurvedAnimation(parent: animationController1, curve: Curves.easeOut , reverseCurve: Curves.easeOut));



    animationController2 = AnimationController(vsync: this , duration: const Duration(milliseconds: 300) , reverseDuration: const Duration(milliseconds: 600));
    animation2 = CurvedAnimation(parent: animationController2, curve: Curves.easeInQuad ,  reverseCurve: Curves.easeOutBack);


    animationController3 = AnimationController(vsync: this , duration: const Duration(milliseconds: 600));


    dropController = AnimationController(vsync: this,  duration: const Duration(milliseconds: 300));
    dropAnimation = CurvedAnimation(parent: dropController, curve: Curves.easeOut);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        offset = getOffset(0);

      });

      animation3 = Tween(begin: offset , end:offset).animate(CurvedAnimation(parent: animationController3, curve: Curves.fastOutSlowIn));

      animationController3.addListener(() {
        setState(() {
          offset = animation3.value;
        });
      });

    });

    dropController.addListener(() {
      double radius = iconSize * 2.5 * 0.125 - (iconSize * 2.5 * 0.1 * dropAnimation.value);
       if( radius - (dropAnimation.value * (iconSize / 1.5)) <= -iconSize /1.5  + (radius * 2)&& iconAnimations[indexTapped].isDismissed){
        // iconAnimations[indexTapped].forward(from: 0.0);
        indexTappedAnimation = indexTapped;
      }

      setState(() {
      });
    });
    animationController2.addListener(() {
      if(animationController2.isCompleted){
        animationController2.reverse();
      }
      setState(() {
      });
    });

    for(int i = 0; i < lottieFiles.length ; i++) {
      iconAnimations.add(AnimationController(vsync: this));
      _compositions.add(_loadComposition(i));
      tabKeys.add(GlobalKey());
    }
    iconAnimations[0].value = 1.0;
  }

  double getOffset(int index) {
    final RenderBox renderObject =
    tabKeys[index].currentContext?.findRenderObject() as RenderBox;
    var translation = renderObject.localToGlobal(Offset((- iconSize * 2.5 * 0.5) + (iconSize / 2)-64.0, 0.0));
    debugPrint('${translation.dx}');
    return translation.dx;
  }

  Future<LottieComposition> _loadComposition(int index) async {
    ByteData assetData = await rootBundle.load(lottieFiles[index]);
    LottieComposition lottieComposition =
    await LottieComposition.fromByteData(assetData);
    double aspectRatio = lottieComposition.bounds.height.toDouble() /
        lottieComposition.bounds.width.toDouble();
    iconAnimations[index].duration = lottieComposition.duration;
    return lottieComposition;
  }




  @override
  Widget build(BuildContext context) {
    screenSize = MediaQuery.of(context).size;
    iconSize = screenSize.width / 15;
    // if(icons.isEmpty) initIcons(iconSize);
    return  Scaffold(
      body: BottomAppBar2()
      // Stack(
      //
      //   children: [
      //     Container(
      //       color: Colors.blueAccent,
      //     ),
      //     Center(
      //       child: Container(
      //         margin: const EdgeInsets.all(64.0),
      //         decoration: BoxDecoration(
      //           borderRadius: BorderRadius.circular(64.0),
      //           color: Colors.white,
      //         ),
      //         width: double.infinity,
      //         child: Column(
      //           mainAxisAlignment: MainAxisAlignment.end,
      //           mainAxisSize: MainAxisSize.min,
      //           children: [
      //             SizedBox(
      //               height: iconSize,
      //             ),
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //               children: List.generate(icons.length, (index) =>  GestureDetector(
      //                 onTap: (){
      //                   if(indexTapped != index) {
      //                     indexTappedAnimation = -1;
      //                     iconAnimations[indexTapped].reverse();
      //                     indexTapped = index;
      //                     animation3 =
      //                         Tween(begin: offset, end: getOffset(index))
      //                             .animate(CurvedAnimation(
      //                             parent: animationController3,
      //                             curve: Curves.easeOutQuad));
      //                     animationController3.forward(from: 0.0);
      //                     animationController1.forward();
      //
      //                     getOffset(index);
      //                   }
      //                 },
      //                 child: Transform.translate(
      //                   offset: Offset(0.0 , indexTapped == index ? animation2.value * (iconSize / 4) : 0.0),
      //                   child: Transform.scale(
      //                       scale: 1.0 - (indexTapped == index? (animation2.value * 0.2) : 0.0),
      //                       child:
      //                           SizedBox(
      //                               key: tabKeys[index],
      //                               height: iconSize,
      //                               width: iconSize,
      //                               child: FillAnimatedIcon(index: index, filled: indexTappedAnimation == index , weight: iconSize / 5, color: mainColor)),
      //                   ),
      //                 ),
      //               ),)
      //             ),
      //
      //             SizedBox(
      //               height: iconSize / 1.5 ,
      //             ),
      //             Align(
      //               alignment: Alignment.centerLeft,
      //               child: Transform.translate(
      //                 offset: Offset(offset , 0.0),
      //                 child: SizedBox(
      //                   height: ( iconSize * 2.5) * (6 / 23),
      //                   width: iconSize * 2.5,
      //                   child: Stack(
      //                     fit: StackFit.expand,
      //                     children:[
      //                       CustomPaint(
      //                       painter: TabIndicatorPainter(value),
      //
      //                     ),
      //                       dropController.isAnimating ? CustomPaint(
      //                         painter: DropPainter(dropAnimation.value),
      //
      //                       ) : Container()
      //                 ]
      //                   ),
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),
      //           ),
      //     ),
      //   ],
      // ),
    );
  }

  Widget postCard(
      String profilePic, String postPic, String userName, String date) {
    return Padding(
      padding: EdgeInsets.only(left: 4.0, right: 4.0),
      child: Container(
        width: double.infinity,
        height: screenSize.height * 0.65,
        padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 24.0),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24.0),
            color: Colors.white.withOpacity(0.8),
            boxShadow: [
              BoxShadow(
                  color: Colors.white.withOpacity(0.6),
                  blurRadius: 8,
                  spreadRadius: 2)
            ]),
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(
                  width: 66.0,
                  height: 66.0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(33.0),
                    child: Image.asset(profilePic),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: GoogleFonts.roboto(
                            fontWeight: FontWeight.bold, fontSize: 18.0),
                      ),
                      SizedBox(
                        height: 4.0,
                      ),
                      Text(
                        date,
                        style: GoogleFonts.roboto(
                            fontWeight: FontWeight.w400, fontSize: 14.0),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Icon(
                    CupertinoIcons.ellipsis_vertical,
                    color: Color(0xFF32273B),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 24.0,
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24.0),
                    boxShadow: [
                      BoxShadow(
                        spreadRadius: 6.0,
                        blurRadius: 16.0,
                        offset: Offset(0.0, 6.0),
                        color: Color(0xFF663074).withOpacity(0.4),
                      )
                    ]),
                child: Image.asset(
                  postPic,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              height: 24.0,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Row(
                    children: [
                      Icon(
                        CupertinoIcons.hand_thumbsup,
                        color: Color(0xFF463B58),
                        size: 28.0,
                      ),
                      SizedBox(
                        width: 32.0,
                      ),
                      Icon(
                        CupertinoIcons.hand_thumbsdown,
                        color: Color(0xFF463B58),
                        size: 28.0,
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Column(
                      children: [
                        Text(
                          "84,231",
                          style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w900,
                            fontSize: 20.0,
                            color: Color(0xFF32273B),
                          ),
                        ),
                        Text(
                          "Likes",
                          style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w500,
                            fontSize: 14.0,
                            color: Color(0xFF463B58),
                          ),
                        )
                      ],
                    ),
                  ),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Icon(
                      CupertinoIcons.paperplane,
                      color: Color(0xFF32273B),
                      size: 28.0,
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }


}

class TabIndicatorPainter extends CustomPainter{

  double animationValue;

  TabIndicatorPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
        ..color = mainColor;

    double height = -0.4 * animationValue;
    double width = 0.1 * animationValue;
    Path path = Path()
        ..moveTo(0, size.height)
        ..cubicTo(size.width * (0.35 + width) , size.height * 0.9, size.width * (0.35 + width), size.height * height, size.width * 0.5, size.height * height)
        ..cubicTo(size.width * (0.65 - width) , size.height * height, size.width * (0.65 - width), size.height * 0.9, size.width, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;

}

class DropPainter extends CustomPainter{

  double animationValue;


  DropPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = mainColor;

    double radius = size.width * 0.125 - (size.width * 0.1* animationValue);
    canvas.drawCircle(Offset(size.width / 2 ,   radius - (animationValue * ((iconSize / 1.5)))), radius, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class MyBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}

class Tab extends StatefulWidget {
  final int index;
  const Tab(this.index , {super.key});

  @override
  State<Tab> createState() => _TabState();
}

class _TabState extends State<Tab> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      key: tabKeys[widget.index],
      height: iconSize,
      width: iconSize,
      // decoration: BoxDecoration(
      //     color: Colors.white,
      //   border: Border.all(color: Colors.blue , width: 10)
      // ),
      child: FutureBuilder(
        future: _compositions[widget.index],
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.done){
            return Lottie(composition: snapshot.data as LottieComposition , controller: iconAnimations[widget.index],
              fit: BoxFit.fill,
            );
          }
          else{
            return Container();
          }
        },
      ),
    );

  }
}

class MyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    Path path = Path();


    // Path number 1


    paint.color = Color(0xff000000).withOpacity(1);
    path = Path();
    path.lineTo(size.width * 0.13, size.height * 0.1);
    path.cubicTo(size.width * 0.13, size.height * 0.1, size.width * 0.26, size.height * 0.1, size.width * 0.26, size.height * 0.1);
    path.cubicTo(size.width * 0.31, size.height * 0.1, size.width * 0.34, size.height * 0.13, size.width * 0.37, size.height * 0.17);
    path.cubicTo(size.width * 0.37, size.height * 0.17, size.width * 0.43, size.height * 0.26, size.width * 0.43, size.height * 0.26);
    path.cubicTo(size.width * 0.45, size.height * 0.29, size.width * 0.48, size.height * 0.31, size.width * 0.51, size.height * 0.31);
    path.cubicTo(size.width * 0.51, size.height * 0.31, size.width * 0.9, size.height * 0.31, size.width * 0.9, size.height * 0.31);
    path.cubicTo(size.width * 0.96, size.height * 0.31, size.width, size.height * 0.36, size.width, size.height * 0.43);
    path.cubicTo(size.width, size.height * 0.43, size.width, size.height * 0.95, size.width, size.height * 0.95);
    path.cubicTo(size.width, size.height * 1.03, size.width * 0.94, size.height * 1.1, size.width * 0.87, size.height * 1.1);
    path.cubicTo(size.width * 0.87, size.height * 1.1, size.width * 0.13, size.height * 1.1, size.width * 0.13, size.height * 1.1);
    path.cubicTo(size.width * 0.06, size.height * 1.1, 0, size.height * 1.03, 0, size.height * 0.95);
    path.cubicTo(0, size.height * 0.95, 0, size.height * 0.26, 0, size.height * 0.26);
    path.cubicTo(0, size.height * 0.17, size.width * 0.06, size.height * 0.1, size.width * 0.13, size.height * 0.1);
    path.cubicTo(size.width * 0.13, size.height * 0.1, size.width * 0.13, size.height * 0.1, size.width * 0.13, size.height * 0.1);
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
