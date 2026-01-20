import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/assets_manager.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/feature/calendar/screens/calendar_screen.dart';
import 'package:todo/feature/home/cutom_floating_action_button.dart';
import 'package:todo/feature/home/home_screen.dart';
import 'package:todo/feature/settings/presentation/screens/presentation/screens/settings_screen.dart';

/// Animation type for screen transitions
enum NavAnimationType {
  fade,
  slide,
  fadeSlide,
  scale,
  fadeScale,
}

class CustomFloatingNavBar extends StatefulWidget {
  final NavAnimationType animationType;
  
  const CustomFloatingNavBar({
    super.key,
    this.animationType = NavAnimationType.fadeSlide,
  });

  @override
  State<CustomFloatingNavBar> createState() => _CustomFloatingNavBarState();
}

class _CustomFloatingNavBarState extends State<CustomFloatingNavBar>
    with SingleTickerProviderStateMixin {
  
  List<String> navIcons = [
    AssetsManager.homeIcon,
    AssetsManager.calendarIcon,
    AssetsManager.setttingsIcon,
  ];

  final List<Widget> _screens = [
    const HomeScreen(),
    const CalendarScreen(),
    const SettingsScreen(),
  ];

  int _currentIndex = 0;
  int _previousIndex = 0;
  
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _setupAnimations(goingRight: true);
    _controller.forward();
  }

  void _setupAnimations({required bool goingRight}) {
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: Offset(goingRight ? 0.08 : -0.08, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.94,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (index == _currentIndex) return;

    final goingRight = index > _currentIndex;
    
    setState(() {
      _previousIndex = _currentIndex;
      _currentIndex = index;
    });

    _controller.reset();
    _setupAnimations(goingRight: goingRight);
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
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
          child: const CutomFloatingActionButton(),
        ),
        backgroundColor: ColorManager.background,
        extendBody: true,
        bottomNavigationBar: _buildNavBar(),
        body: _buildAnimatedBody(),
      ),
    );
  }

  Widget _buildAnimatedBody() {
    Widget child = IndexedStack(
      index: _currentIndex,
      children: _screens,
    );

    switch (widget.animationType) {
      case NavAnimationType.fade:
        return FadeTransition(
          opacity: _fadeAnimation,
          child: child,
        );

      case NavAnimationType.slide:
        return SlideTransition(
          position: _slideAnimation,
          child: child,
        );

      case NavAnimationType.fadeSlide:
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: child,
          ),
        );

      case NavAnimationType.scale:
        return ScaleTransition(
          scale: _scaleAnimation,
          child: child,
        );

      case NavAnimationType.fadeScale:
        return FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: child,
          ),
        );
    }
  }

  Widget _buildNavBar() {
    return Container(
      margin: EdgeInsets.only(left: 24.w, bottom: 24.h, right: 24.w),
      height: 55.h,
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.all(Radius.circular(30.r)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: navIcons.asMap().entries.map((entry) {
          int index = entry.key;
          String iconPath = entry.value;
          bool isSelected = _currentIndex == index;

          return _AnimatedNavBarItem(
            iconPath: iconPath,
            isSelected: isSelected,
            onTap: () => _onItemTapped(index),
          );
        }).toList(),
      ),
    );
  }
}

/// Animated nav bar item with scale and color transition
class _AnimatedNavBarItem extends StatefulWidget {
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const _AnimatedNavBarItem({
    required this.iconPath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_AnimatedNavBarItem> createState() => _AnimatedNavBarItemState();
}

class _AnimatedNavBarItemState extends State<_AnimatedNavBarItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.85,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _bounceAnimation = Tween<double>(
      begin: 1.0,
      end: 1.15,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant _AnimatedNavBarItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected && !oldWidget.isSelected) {
      _controller.forward().then((_) => _controller.reverse());
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: widget.isSelected 
                ? _bounceAnimation.value 
                : _scaleAnimation.value,
            child: child,
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? const Color(0xFF7C4DFF).withOpacity(0.15)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Image.asset(
            widget.iconPath,
            width: 24.w,
            height: 24.h,
            color: widget.isSelected
                ? const Color(0xFF7C4DFF)
                : ColorManager.grayCool800.withOpacity(0.5),
          ),
        ),
      ),
    );
  }
}

/// Helper widget for animation builder
class AnimatedBuilder extends StatelessWidget {
  final Animation<double> animation;
  final Widget Function(BuildContext, Widget?) builder;
  final Widget? child;

  const AnimatedBuilder({
    super.key,
    required this.animation,
    required this.builder,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder2(
      animation: animation,
      builder: builder,
      child: child,
    );
  }
}

class AnimatedBuilder2 extends AnimatedWidget {
  final Widget Function(BuildContext, Widget?) builder;
  final Widget? child;

  const AnimatedBuilder2({
    super.key,
    required Animation<double> animation,
    required this.builder,
    this.child,
  }) : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    return builder(context, child);
  }
}