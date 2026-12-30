import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

enum RoosterMood { idle, ringing, snitched }

class RoosterMascot extends StatelessWidget {
  const RoosterMascot({
    super.key,
    this.mood = RoosterMood.idle,
    this.size = 42,
  });

  final RoosterMood mood;
  final double size;

  @override
  Widget build(BuildContext context) {
    final img = ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.22),
      child: Image.asset(
        'assets/mascot/rooster.jpg',
        width: size,
        height: size,
        fit: BoxFit.cover,
      ),
    );

    if (mood == RoosterMood.ringing) {
      return img
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .shake(hz: 6, offset: const Offset(2, 0), duration: 350.ms)
          .scale(
            begin: const Offset(0.96, 0.96),
            end: const Offset(1.06, 1.06),
            duration: 350.ms,
          );
    }

    if (mood == RoosterMood.snitched) {
      return img
          .animate()
          .scale(
            begin: const Offset(0.8, 0.8),
            end: const Offset(1.0, 1.0),
            duration: 280.ms,
            curve: Curves.easeOutBack,
          );
    }

    return img
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .scale(
          begin: const Offset(0.98, 0.98),
          end: const Offset(1.02, 1.02),
          duration: 1800.ms,
        );
  }
}
