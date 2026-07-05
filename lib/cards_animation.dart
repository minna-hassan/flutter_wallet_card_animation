import 'dart:math';

import 'package:flutter/material.dart';
import 'package:staggered_animation/animated_transition.dart';
import 'package:staggered_animation/currency_formatter.dart';
import 'package:staggered_animation/custom_card.dart';
import 'package:staggered_animation/rotating_border.dart';

class CardAnimation extends StatefulWidget {
  const CardAnimation({super.key});

  @override
  State<CardAnimation> createState() => _CardAnimationState();
}

class _CardAnimationState extends State<CardAnimation>
    with TickerProviderStateMixin {
  late AnimationController rotationAnimationController;
  late AnimationController masterAnimationController;

  late Animation<double> mainCardScaleAnimation;
  late Animation<double> textOpacityAnimation;

  late Animation<Offset> greyCardPositionAnimation;
  late Animation<Offset> blackCardPositionAnimation;

  late Animation<Offset> textSlidingAnimation;
  late Animation<Offset> logoSlidingAnimation;

  late Animation<double> rotatingBorderAnimation;
  late Animation<double> runningMoneyCountAnimation;
  late Animation<double> blackCardAngleAnimation;

  bool showCards = false;

  @override
  void initState() {
    super.initState();

    masterAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    rotationAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    mainCardScaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: masterAnimationController,
        curve: Interval(0.0, 0.30, curve: Curves.easeOutBack),
      ),
    );

    greyCardPositionAnimation =
        Tween<Offset>(begin: Offset(-4, 20), end: Offset(0, 40)).animate(
          CurvedAnimation(
            parent: masterAnimationController,
            curve: Interval(0.10, 0.45, curve: Curves.easeOutCubic),
          ),
        );

    blackCardPositionAnimation =
        Tween<Offset>(begin: Offset(-6, 0), end: Offset(0, -40)).animate(
          CurvedAnimation(
            parent: masterAnimationController,
            curve: Interval(0.15, 0.45, curve: Curves.easeOutCubic),
          ),
        );

    blackCardAngleAnimation = Tween<double>(begin: -0.06, end: 0.0).animate(
      CurvedAnimation(
        parent: masterAnimationController,
        curve: Interval(0.15, 0.45, curve: Curves.easeOutCubic),
      ),
    );

    rotatingBorderAnimation = Tween<double>(
      begin: 0,
      end: 2 * pi,
    ).animate(rotationAnimationController);

    logoSlidingAnimation =
        Tween<Offset>(begin: Offset(25, 0), end: Offset(0, 0)).animate(
          CurvedAnimation(
            parent: masterAnimationController,
            curve: Interval(0.50, 0.85, curve: Curves.easeOutBack),
          ),
        );

    textSlidingAnimation =
        Tween<Offset>(begin: Offset(-35, 0), end: Offset(0, 0)).animate(
          CurvedAnimation(
            parent: masterAnimationController,
            curve: Interval(0.55, 0.95, curve: Curves.easeOutBack),
          ),
        );

    textOpacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: masterAnimationController,
        curve: Interval(0.55, 0.90, curve: Curves.easeIn),
      ),
    );

    runningMoneyCountAnimation = Tween<double>(begin: 0, end: 8609100).animate(
      CurvedAnimation(
        parent: masterAnimationController,
        curve: Interval(0.60, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    startAnimation();
  }

  void startAnimation() async {
    setState(() {
      showCards = true;
    });
    await masterAnimationController.forward();

    rotationAnimationController.repeat();
  }

  @override
  void dispose() {
    masterAnimationController.dispose();
    rotationAnimationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          alignment: AlignmentGeometry.center,
          children: [
            if (showCards)
              AnimatedTransition(
                animation: greyCardPositionAnimation,
                child: CustomCard(
                  color: Color.fromARGB(255, 81, 87, 80),
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Container(
                      margin: EdgeInsets.only(right: 10),
                      width: 50,
                      height: 60,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.contain,
                          image: AssetImage("assets/images/monzo_icon.png"),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            if (showCards)
              AnimatedBuilder(
                animation: blackCardAngleAnimation,
                builder: (context, child) => Transform.rotate(
                  angle: blackCardAngleAnimation.value,
                  child: Transform.translate(
                    offset: blackCardPositionAnimation.value,
                    child: child,
                  ),
                ),
                child: CustomCard(
                  color: Color.fromARGB(255, 22, 22, 23),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      margin: EdgeInsets.only(right: 10),
                      width: 50,
                      height: 60,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.contain,
                          opacity: 0.3,
                          image: AssetImage("assets/images/wise_logo.png"),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            AnimatedBuilder(
              animation: mainCardScaleAnimation,
              builder: (context, child) => Transform.scale(
                scale: mainCardScaleAnimation.value,
                child: AnimatedBuilder(
                  animation: rotationAnimationController,
                  builder: (context, child) => CustomPaint(
                    foregroundPainter: RotatingBorder(
                      rotatingBorderAnimation.value,
                    ),
                    child: CustomCard(
                      color: Color.fromARGB(255, 38, 48, 37),
                      child: Stack(
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                            child: AnimatedBuilder(
                              animation: masterAnimationController,
                              builder: (context, child) => Transform.translate(
                                offset: logoSlidingAnimation.value,
                                child: Container(
                                  margin: EdgeInsets.only(right: 10),
                                  width: 50,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      fit: BoxFit.contain,
                                      opacity: textOpacityAnimation.value,
                                      image: const AssetImage(
                                        "assets/images/visa_logo.png",
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            bottom: 80,
                            left: 10,
                            child: AnimatedBuilder(
                              animation: masterAnimationController,
                              builder: (context, child) => Transform.translate(
                                offset: textSlidingAnimation.value,
                                child: Opacity(
                                  opacity: textOpacityAnimation.value,
                                  child: const Row(
                                    children: [
                                      Icon(Icons.apple, color: Colors.white),
                                      SizedBox(width: 4),
                                      Text(
                                        "Cash",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            bottom: 40,
                            left: 15,
                            child: AnimatedBuilder(
                              animation: masterAnimationController,
                              builder: (context, child) => Transform.translate(
                                offset: textSlidingAnimation.value,
                                child: Opacity(
                                  opacity: textOpacityAnimation.value,
                                  child: Text(
                                    runningMoneyCountAnimation.toMoneyString(),
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 30,
                                      letterSpacing: 1.5,
                                      shadows: [
                                        Shadow(
                                          color: Color.fromARGB(
                                            108,
                                            255,
                                            255,
                                            255,
                                          ),
                                          blurRadius: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            bottom: 20,
                            left: 20,
                            child: AnimatedBuilder(
                              animation: masterAnimationController,
                              builder: (context, child) => Transform.translate(
                                offset: textSlidingAnimation.value,
                                child: Opacity(
                                  opacity: textOpacityAnimation.value,
                                  child: Text(
                                    "Total Balance",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
