import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/luxury_theme.dart';

class RingingScreen extends StatefulWidget {
  const RingingScreen({super.key, this.enemyName = 'Rahul'});

  final String enemyName;

  @override
  State<RingingScreen> createState() => _RingingScreenState();
}

class _RingingScreenState extends State<RingingScreen> {
  final _answerController = TextEditingController();
  late int _a;
  late int _b;
  int _snitchSeconds = 180;
  Timer? _timer;
  String? _error;

  @override
  void initState() {
    super.initState();
    _generatePuzzle();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_snitchSeconds > 0) {
        setState(() => _snitchSeconds--);
      }
    });
  }

  void _generatePuzzle() {
    final rng = Random();
    _a = 12 + rng.nextInt(38);
    _b = 3 + rng.nextInt(9);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _answerController.dispose();
    super.dispose();
  }

  void _submitAnswer() {
    final parsed = int.tryParse(_answerController.text.trim());
    if (parsed == _a * _b) {
      Navigator.pop(context);
    } else {
      setState(() => _error = 'Wrong answer — try again');
    }
  }

  @override
  Widget build(BuildContext context) {
    final mins = (_snitchSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_snitchSeconds % 60).toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: LuxuryTheme.bgVoid,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Snitch countdown bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: LuxuryTheme.accentCrimson.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: LuxuryTheme.accentCrimson),
                ),
                child: Text(
                  'AUTO-CALL SNITCH IN $mins:$secs',
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: LuxuryTheme.accentCrimson,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const Spacer(),
              RepaintBoundary(
                child: Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: LuxuryTheme.accentCrimson, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: LuxuryTheme.accentCrimson.withValues(alpha: 0.35),
                        blurRadius: 40,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.alarm_on_rounded,
                    size: 56,
                    color: LuxuryTheme.accentCrimson,
                  ),
                )
                    .animate(onPlay: (c) => c.repeat(reverse: true))
                    .scale(
                      begin: const Offset(0.95, 0.95),
                      end: const Offset(1.06, 1.06),
                      duration: 700.ms,
                    ),
              ),
              const SizedBox(height: 24),
              Text(
                '${widget.enemyName.toUpperCase()} IS WAKING YOU UP',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: LuxuryTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                '$_a × $_b = ?',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                  color: LuxuryTheme.accentGold,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _answerController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 24,
                  color: LuxuryTheme.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'Enter answer',
                  errorText: _error,
                  filled: true,
                  fillColor: LuxuryTheme.bgSurface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: LuxuryTheme.borderSubtle),
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: LuxuryTheme.accentCrimson,
                    foregroundColor: LuxuryTheme.textPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _submitAnswer,
                  child: Text(
                    'DISMISS ALARM',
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
      ),
    );
  }
}
