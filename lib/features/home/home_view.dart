import 'package:chadanenglish/core/constants/app_icons.dart';
import 'package:chadanenglish/core/constants/app_strings/home_strings.dart';
import 'package:chadanenglish/features/help_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'bottom_navigation_item/course_screen.dart';
import 'bottom_navigation_item/first_item_view.dart';

class HomeScreen extends StatelessWidget {
  final int? screenIndex;
  HomeScreen({super.key, this.screenIndex});
  final ValueNotifier<int> changeCurrentIndex = ValueNotifier(0);

  final List<Widget> bodyItem = [FirstItem(), CourseScreen(), HelpPage()];

  @override
  Widget build(BuildContext context) {
    if (screenIndex != null) {
      changeCurrentIndex.value = screenIndex!;
    }
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (changeCurrentIndex.value != 0) {
          changeCurrentIndex.value = 0;
        } else {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: SafeArea(
          top: false,
          child: ValueListenableBuilder(
            valueListenable: changeCurrentIndex,
            builder: (context, value, child) {
              return bodyItem[value];
            },
          ),
        ),

        bottomNavigationBar: Container(
          height: 80,
          width: double.infinity,
          color: Colors.white,
          child: Row(
            children: [
              bottomNavItem(
                text: HomeStrings.homeBottomNav,
                icon: AppIcons.homeIcon,
                itemIndex: 0,
              ),
              bottomNavItem(
                text: HomeStrings.courseBottomNav,
                icon: AppIcons.courseIcon,
                itemIndex: 1,
              ),
              bottomNavItem(
                text: HomeStrings.helpBottomNav,
                icon: AppIcons.helpIcon,
                itemIndex: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget bottomNavItem({
    required String text,
    required IconData icon,
    required int itemIndex,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () {
          changeCurrentIndex.value = itemIndex;
        },
        child: ValueListenableBuilder(
          valueListenable: changeCurrentIndex,
          builder: (context, value, child) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 24,
                  color: value == itemIndex ? Colors.black : Colors.grey,
                ),
                SizedBox(height: 5),
                Text(
                  text,
                  style: TextStyle(
                    color: value == itemIndex ? Colors.black : Colors.grey,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}


