import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:nihongo_memo/core/utils/constants.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required this.indexPage});
  final int indexPage;
  @override
  State<OnboardingPage> createState() => OnboardingPageState();
}

class OnboardingPageState extends State<OnboardingPage>
    with TickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var onBoardingPage = onBoardingPages[widget.indexPage];

    return Scaffold(
      // backgroundColor: Colors.black87,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  onBoardingPage.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight(700)),
                ),
                Text(
                  onBoardingPage.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight(500)),
                ),
                Container(
                  child: Lottie.asset(
                    onBoardingPage.image,
                    controller: controller,
                    onLoaded: (composition) {
                      controller.duration = Duration(
                        seconds: onBoardingPage.duration,
                      );
                      controller.repeat(reverse: true);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
