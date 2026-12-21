import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/luxury_theme.dart';
import 'services/alarm_service.dart';
import 'screens/pairing_screen.dart';
import 'screens/composer_screen.dart';
import 'screens/ringing_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AlarmService.init();
  runApp(const AlarmEnemyApp());
}

class AlarmEnemyApp extends StatelessWidget {
  const AlarmEnemyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AlarmEnemy',
      debugShowCheckedModeBanner: false,
      theme: LuxuryTheme.darkTheme,
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Timer _clockTimer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _clockTimer.cancel();
    super.dispose();
  }

  void _openRoute(Widget page) {
    HapticFeedback.mediumImpact();
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, anim, __, child) => SlideTransition(
          position: Tween(begin: const Offset(0, 0.06), end: Offset.zero)
              .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
          child: FadeTransition(opacity: anim, child: child),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hh = _now.hour.toString().padLeft(2, '0');
    final mm = _now.minute.toString().padLeft(2, '0');
    final ss = _now.second.toString().padLeft(2, '0');

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top Instrument Header Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: LuxuryTheme.borderSubtle, width: 1),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'ALARM // ENEMY',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.8,
                      color: LuxuryTheme.textPrimary,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _openRoute(const PairingScreen()),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: LuxuryTheme.bgSurface,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: LuxuryTheme.accentCyan, width: 1),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            color: LuxuryTheme.accentCyan,
                          )
                              .animate(onPlay: (c) => c.repeat(reverse: true))
                              .fade(begin: 1.0, end: 0.2, duration: 700.ms),
                          const SizedBox(width: 8),
                          Text(
                            'LINK: RAHUL',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: LuxuryTheme.accentCyan,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Asymmetric Telemetry Grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'INCOMING // ARMED',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 11,
                            letterSpacing: 1.6,
                            color: LuxuryTheme.textMuted,
                          ),
                        ),
                        Text(
                          'SYS $hh:$mm:$ss',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 11,
                            color: LuxuryTheme.accentCyan,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => _openRoute(const RingingScreen()),
                      child: RepaintBoundary(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: LuxuryTheme.bgSurface,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: LuxuryTheme.borderSubtle),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '05:30',
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 72,
                                  fontWeight: FontWeight.w700,
                                  height: 0.95,
                                  letterSpacing: -2.0,
                                  color: LuxuryTheme.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Divider(color: LuxuryTheme.borderSubtle, height: 1),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'SET BY: RAHUL',
                                    style: GoogleFonts.jetBrainsMono(
                                      fontSize: 12,
                                      color: LuxuryTheme.textMuted,
                                    ),
                                  ),
                                  Text(
                                    'TAP TO TEST RING →',
                                    style: GoogleFonts.jetBrainsMono(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: LuxuryTheme.accentCyan,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 300.ms)
                            .slideY(begin: 0.04, end: 0),
                      ),
                    ),
                    const Spacer(),
                    // Tactile Vermilion Trigger Button
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: LuxuryTheme.accentGold,
                          foregroundColor: LuxuryTheme.bgVoid,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () => _openRoute(const ComposerScreen()),
                        child: Text(
                          'ARM ENEMY ALARM  →',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
