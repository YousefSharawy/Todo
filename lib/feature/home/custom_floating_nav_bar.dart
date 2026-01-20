import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/assets_manager.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/feature/calendar/screens/calendar_screen.dart';
import 'package:todo/feature/home/cutom_floating_action_button.dart';
import 'package:todo/feature/home/home_screen.dart';
import 'package:todo/feature/home/nav_bar_item.dart';
import 'package:todo/feature/settings/presentation/screens/presentation/screens/settings_screen.dart';

class CustomFloatingNavBar extends StatefulWidget {
  CustomFloatingNavBar({super.key});

  @override
  State<CustomFloatingNavBar> createState() => _CustomFloatingNavBarState();
}

class _CustomFloatingNavBarState extends State<CustomFloatingNavBar> {
  List<String> navIcons = [
    (AssetsManager.homeIcon),
    (AssetsManager.calendarIcon),
    (AssetsManager.setttingsIcon),
  ];

  final List<Widget> _screens = [
    HomeScreen(),
    CalendarScreen(),
    SettingsScreen(),
  ];
  int selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(Routes.addTaskScreen);
        },
        hoverColor: ColorManager.transparent,
        splashColor: ColorManager.transparent,
        backgroundColor: ColorManager.transparent,
        elevation: 0,
        disabledElevation: 0,
        hoverElevation: 0,
        child: CutomFloatingActionButton(),
      ),
      backgroundColor: ColorManager.background,
      extendBody: true,
      bottomNavigationBar: Container(
        margin: EdgeInsets.only(left: 24.w, bottom: 24.h, right: 24.w),
        height: 55.h,
        decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: BorderRadius.all(Radius.circular(30.r)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: navIcons.asMap().entries.map((entry) {
            int index = entry.key;
            String iconPath = entry.value;
            bool isSelected = selectedIndex == index;

            return NavBarItem(
              iconPath: iconPath,
              index: index,
              isSelected: isSelected,
              onTap: () => _onItemTapped(index),
            );
          }).toList(),
        ),
      ),

      body: IndexedStack(index: selectedIndex, children: _screens),
    );
  }
}
