import 'package:computing_project/widgets/button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:one_clock/one_clock.dart';
import 'package:get/get.dart';
import '../../navigation/app_routes.dart';
import 'home_controller.dart';

class HomePage extends GetView<HomeController> {
  final ColorScheme colorScheme;
  const HomePage({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      controller.onInit();
    });
    return LayoutBuilder(builder: (context, constraints) {
      return Column(
        children: [
          buildShelfRow(constraints),
          buildClockRow(constraints, context),
          buildDesktop(constraints),
          buildTableLegRow(constraints)
        ],
      );
    });
  }

  Container buildShelfRow(BoxConstraints constraints) {
    return Container(
      color: Colors.brown[500],
      height: constraints.maxHeight * 0.15,
      padding: const EdgeInsets.all(20),
      child: Container(
        color: Colors.brown[800],
        padding: const EdgeInsets.only(right: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                Container(
                  key: controller.bookKey,  
                  width: (constraints.maxHeight * 0.15 - 40),
                  height: (constraints.maxHeight * 0.15 - 40),
                  alignment: Alignment.center,
                  child: CustomPaint(
                    foregroundPainter: BookPainter(),
                    child: const SizedBox.expand(),
                  ),
                ),
                SizedBox.square(
                  dimension: (constraints.maxHeight * 0.15 - 40),
                  child: GestureDetector(
                    onTap: () {
                      Get.toNamed(AppRoutes.taskList);
                    },
                  ),
                )
              ],
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(AppRoutes.settings);
              },
              child: Container(
                key: controller.profileKey,
                width: constraints.maxHeight * 0.15 - 40,
                height: constraints.maxHeight * 0.15 - 40,
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    Flexible(
                      flex: 4,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        color: Colors.white,
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: Colors.grey,
                              width: 1,
                              strokeAlign: BorderSide.strokeAlignInside,
                            ),
                          ),
                          child: const FittedBox(
                            fit: BoxFit.contain,
                            child: Icon(Icons.person, size: 200),
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      child: CustomPaint(
                        foregroundPainter: FrameLegPainter(),
                        child: const SizedBox.expand(),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Expanded buildDesktop(BoxConstraints constraints) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Padding(
            key: controller.desktopKey,
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Container(
                padding: const EdgeInsets.all(10),
                height: constraints.maxHeight * 0.3,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: CarouselView.weighted(
                    flexWeights: [1],
                    itemSnapping: true,
                    enableSplash: false,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.taskList);
                        },
                        child: Container(
                          alignment: Alignment.center,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Welcome ${controller.username.value.isEmpty ? "User" : controller.username.value}!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),),
                              const SizedBox(height: 40,),
                              Center(
                                child: ButtonWidget(colorScheme: Get.theme.colorScheme, onPressed: () {
                                  Get.toNamed(AppRoutes.taskList);
                                }, child: const Text("Task List", style: TextStyle(fontWeight: FontWeight.bold))),
                              )
                            ],
                          )
                        ),
                      ),GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.taskList);
                        },
                        child: Container(
                          alignment: Alignment.center,
                          color: Colors.cyan,
                          child: const Text("Sneak Peak! Look out for new updates as we release more features here!",textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                        ),
                      ),
                    ])),
          ),
          Container(
              height: constraints.maxHeight * 0.175,
              child: Stack(
                children: [
                  Positioned(
                    top: 35,
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      color: Colors.brown[800],
                    ),
                  ),
                  Positioned(
                      bottom: (constraints.maxHeight * 0.15 / 2) - 20,
                      left: constraints.maxWidth * 0.3,
                      right: constraints.maxWidth * 0.3,
                      child: Column(
                        children: [
                          CustomPaint(
                            foregroundPainter: DesktopBasePainter(),
                            willChange: false,
                            child: Container(
                              height: 40,
                            ),
                          ),
                          Container(
                            color: Colors.black,
                            height: 10,
                          ),
                        ],
                      )),
                  Positioned(
                      top: 0,
                      bottom: (constraints.maxHeight * 0.15 / 2) + 10,
                      left: constraints.maxWidth * 0.45,
                      right: constraints.maxWidth * 0.45,
                      child: Container(color: Colors.black)),
                ],
              )),
        ],
      ),
    );
  }

  Container buildClockRow(BoxConstraints constraints, BuildContext context) {
    return Container(
      color: colorScheme.surface,
      height: constraints.maxHeight * 0.2,
      width: constraints.maxWidth,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Get.toNamed(AppRoutes.studyMethod);
            },
            child: Container(
              key: controller.clockKey,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius:
                    BorderRadius.circular((constraints.maxHeight * 0.2 - 40) / 2),
              ),
              child: AnalogClock(
                isLive: true,
                secondHandColor: Colors.red,
                showDigitalClock: false,
                showSecondHand: true,
                tickColor: Colors.black,
                textScaleFactor: 2,
                width: constraints.maxHeight * 0.2 - 50,
                height: constraints.maxHeight * 0.2 - 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(
                      (constraints.maxHeight * 0.2 - 50) / 2),
                ),
              ),
            ),
          ),
          const SizedBox(width: 40),
          Expanded(
            child: Container(
              height: double.maxFinite,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.brown[800],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Container(
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  color: Colors.brown[300],
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Positioned(
                      top: 10,
                      right: 10,
                      child: GestureDetector(
                        onTap: () {
                          controller.startTutorial(context);
                        },
                        child: Container(
                          height: 80,
                          width: 80,
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Colors.yellow[300],
                          ),
                          child: Column(
                            children: [
                              Container(
                                height: 10,
                                width: 10,
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                              const Expanded(
                                  child: Center(
                                      child: Text(
                                "Feeling Lost?",
                                textAlign: TextAlign.center,
                              )))
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Container buildTableLegRow(BoxConstraints constraints) {
    return Container(
      color: Colors.brown[500],
      height: constraints.maxHeight * 0.15,
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
      child: Container(
        color: colorScheme.surface,
      ),
    );
  }
}

class BookPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double width = size.width;
    double height = size.height;

    double bookWidth = width / 4;

    Path path = Path();
    path
      ..moveTo(0, height * 0.1)
      ..lineTo(bookWidth, height * 0.1)
      ..lineTo(bookWidth, height)
      ..lineTo(bookWidth, height * 0.3)
      ..lineTo(bookWidth * 2, height * 0.3)
      ..lineTo(bookWidth * 2, height)
      ..lineTo(bookWidth * 2, height * 0.2)
      ..lineTo(bookWidth * 3, height * 0.2)
      ..lineTo(bookWidth * 3, height)
      ..lineTo(bookWidth * 3, height * 0.5)
      ..lineTo(bookWidth * 4, height * 0.5)
      ..lineTo(bookWidth * 4, height)
      ..lineTo(0, height);

    canvas.clipPath(path);

    Paint fillPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawPath(path, fillPaint);

    Paint strokePaint = Paint()
      ..strokeWidth = 3
      ..color = Colors.grey
      ..style = PaintingStyle.stroke;

    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class FrameLegPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double width = size.width;
    double height = size.height;

    Path path = Path();
    Paint paint = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    path
      ..moveTo(0, height / 2)
      ..lineTo(width, height)
      ..lineTo(0, height)
      ..lineTo(0, 0);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class DesktopBasePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double width = size.width;
    double height = size.height;

    Path path = Path();
    Paint paint = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    path
      ..moveTo(0, height)
      ..lineTo(20, 0)
      ..lineTo(width - 20, 0)
      ..lineTo(width, height);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class StickyNotePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double width = size.width;
    double height = size.height;

    Path notePath = Path();
    Paint paint = Paint()
      ..color = Colors.yellow[300]!
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    notePath
      ..moveTo(0, height)
      ..lineTo(width, height)
      ..lineTo(width, height * 0.3)
      ..lineTo(width * 0.7, 0)
      ..lineTo(0, 0);

    canvas.drawPath(notePath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
