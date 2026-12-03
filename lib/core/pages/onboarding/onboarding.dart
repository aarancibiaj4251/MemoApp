import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:nihongo_memo/core/pages/onboarding/onboarding_page.dart';
import 'package:nihongo_memo/core/utils/constants.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatefulWidget {
  const new({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController controller = PageController();
  bool onLastPage = false;
  @override
  Widget build(BuildContext context) {
    final onBoardingBox = Hive.box(ON_BOARDING_ENTITY);
    return Scaffold(
      body: Stack(
          children: [
            PageView.builder(
              controller: controller,
              itemBuilder: (context, index) => OnboardingPage(indexPage: index,),
              itemCount: onBoardingPages.length,
              onPageChanged: (value) {
                setState(() {
                  onLastPage = value == onBoardingPages.length - 1;
                });
              },
            ),
            Container(
              alignment: Alignment(0, 0.7),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    child: OutlinedButton(
                      onPressed: () {
                        controller.animateToPage(onBoardingPages.length - 1, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
                      }, 
                      child: Text(
                        'Skip',
                      ),
                    )
                  ),
                  SmoothPageIndicator(    
                    controller: controller,
                    count:  onBoardingPages.length,    
                    effect:  WormEffect(),
                    onDotClicked: (index) {
                      controller.animateToPage(index, duration: Duration(milliseconds: 300), curve: Curves.linear);
                    },
                  ),
                  GestureDetector(
                    child: FilledButton(
                      onPressed: () {
                        if (onLastPage) {
                          onBoardingBox.put(ON_BOARDING_ENTITY, true);
                          Navigator.pushNamed(context, '/');
                          return;
                        }
                        controller.nextPage(duration: Duration(milliseconds: 300), curve: Curves.linear);
                      }, 
                      child: Text(
                        onLastPage ? 'Done' : 'Next'
                      )),
                    ),
                  ],
              ),
            )
          ],
      ),
    );
  }
}