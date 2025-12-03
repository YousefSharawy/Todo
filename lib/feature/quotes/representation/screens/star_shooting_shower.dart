import 'package:flutter/material.dart';
import 'package:todo/feature/quotes/data/models/shooting_star_model.dart';

class MeteorShowerBackground extends StatefulWidget {
  const MeteorShowerBackground({super.key});

  @override
  State<MeteorShowerBackground> createState() => _MeteorShowerBackgroundState();
}

class _MeteorShowerBackgroundState extends State<MeteorShowerBackground>
    with TickerProviderStateMixin {
  late AnimationController controller;
  late List<Meteor> meteors;

  @override
  void initState() {
    super.initState();
    meteors = List.generate(70, (_) => Meteor.random());

    controller = AnimationController(vsync: this, duration: const Duration(days: 999))
      ..addListener(() {
        for (final m in meteors) {
          m.update();
          if (m.isOffScreen()) m.reset();
        }
        setState(() {});
      })
      ..forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: MeteorShowerPainter(meteors),
      size: MediaQuery.of(context).size,
    );
  }
}