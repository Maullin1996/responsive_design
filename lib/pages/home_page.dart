import 'package:flutter/material.dart';
import 'package:homework/configs/screen/break_points.dart';
import 'package:homework/pages/large_screen.dart';
import 'package:homework/pages/medium_screen.dart';
import 'package:homework/pages/small_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    //late Widget returnedWidget;
    double sizeScreen = MediaQuery.of(context).size.width * 0.5;
    //num sidesSum = pow(sizeScreen.width, 2) + pow(sizeScreen.height, 2);
    //double diagonal = sqrt(sidesSum)*0.2;
    if (sizeScreen <= BreakPoints.small) {
      return SmallScreen();
    } else if (sizeScreen > BreakPoints.small &&
        sizeScreen < BreakPoints.medium) {
      return MediumScreen();
    }
    return LargeScreen();
    // return LayoutBuilder(
    //   builder: (context, constraints) {
    //     if (constraints.maxWidth < BreakPoints.small) {
    //       return returnedWidget = const SmallScreen();
    //     } else if (constraints.maxWidth < BreakPoints.medium ||
    //         BreakPoints.medium < constraints.maxWidth) {
    //       return returnedWidget = const MediumScreen();
    //     } else {
    //       return returnedWidget = const LargeScreen();
    //     }
    //   },
    // );
  }
}
