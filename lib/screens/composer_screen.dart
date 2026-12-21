import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/luxury_theme.dart';
import '../services/alarm_service.dart';

class ComposerScreen extends StatefulWidget {
  const ComposerScreen({super.key});

  @override
  State<ComposerScreen> createState() => _ComposerScreenState();
}

class _ComposerScreenState extends State<ComposerScreen> {
  TimeOfDay _selectedTime = const TimeOfDay(hour: 5, minute: 30);
  String _challenge = 'math';

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  Future<void> _lockAlarm() async {
    final now = DateTime.now();
    var trigger = DateTime(
      now.year,
      now.month,
      now.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );
    if (trigger.isBefore(now)) {
      trigger = trigger.add(const Duration(days: 1));
    }
    await AlarmService.scheduleEnemyAlarm(
      alarmId: 101,
      triggerAt: trigger,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: LuxuryTheme.bgElevated,
        content: Text(
          'Alarm locked for ${_selectedTime.format(context)} ($_challenge)',
          style: const TextStyle(color: LuxuryTheme.accentGold),
        ),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final formatted = _selectedTime.format(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'SET ENEMY ALARM',
          style: GoogleFonts.spaceGrotesk(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: _pickTime,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
                decoration: BoxDecoration(
                  color: LuxuryTheme.bgSurface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: LuxuryTheme.borderSubtle),
                ),
                child: Column(
                  children: [
                    const Text(
                      'TAP TO CHANGE TIME',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        color: LuxuryTheme.textMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      formatted,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 48,
                        fontWeight: FontWeight.w700,
                        color: LuxuryTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'DISMISS CHALLENGE',
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 1.2,
                color: LuxuryTheme.textMuted,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _ChallengeChip(
                    label: 'Math Puzzle',
                    badge: 'FREE',
                    selected: _challenge == 'math',
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() => _challenge = 'math');
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ChallengeChip(
                    label: 'Photo Proof',
                    badge: 'PRO',
                    selected: _challenge == 'photo',
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() => _challenge = 'photo');
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              '5S VOICE TAUNT (PRO)',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 11,
                letterSpacing: 1.2,
                color: LuxuryTheme.textMuted,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: LuxuryTheme.bgSurface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: LuxuryTheme.borderSubtle),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(
                      12,
                      (i) => Container(
                        width: 4,
                        height: (10 + (i % 4) * 6).toDouble(),
                        margin: const EdgeInsets.only(right: 4),
                        color: LuxuryTheme.accentGold,
                      )
                          .animate(onPlay: (c) => c.repeat(reverse: true))
                          .scaleY(
                            begin: 0.4,
                            end: 1.2,
                            delay: (i * 60).ms,
                            duration: 450.ms,
                          ),
                    ),
                  ),
                  Text(
                    'HOLD TO RECORD',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: LuxuryTheme.accentGold,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: LuxuryTheme.accentGold,
                  foregroundColor: LuxuryTheme.bgVoid,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _lockAlarm,
                child: Text(
                  'LOCK ALARM',
                  style: GoogleFonts.spaceGrotesk(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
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

class _ChallengeChip extends StatelessWidget {
  const _ChallengeChip({
    required this.label,
    required this.badge,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String badge;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: LuxuryTheme.bgSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? LuxuryTheme.accentGold : LuxuryTheme.borderSubtle,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              badge,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: badge == 'PRO'
                    ? LuxuryTheme.accentGold
                    : LuxuryTheme.accentCyan,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: LuxuryTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
