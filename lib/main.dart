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
import 'screens/pro_screen.dart';
import 'screens/feed_screen.dart';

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
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = const [
      DashboardScreen(),
      PairingScreen(),
      FeedScreen(),
      ProScreen(),
    ];

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: CustomPaint(painter: _MonolithGridPainter()),
            ),
          ),
          IndexedStack(index: _tabIndex, children: pages),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: LuxuryTheme.bgVoid,
          border: Border(
            top: BorderSide(color: LuxuryTheme.borderSubtle, width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _tabIndex,
          onTap: (i) {
            HapticFeedback.selectionClick();
            setState(() => _tabIndex = i);
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: LuxuryTheme.bgVoid,
          selectedItemColor: LuxuryTheme.accentCrimson,
          unselectedItemColor: LuxuryTheme.textMuted,
          selectedLabelStyle: GoogleFonts.jetBrainsMono(
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
          unselectedLabelStyle: GoogleFonts.jetBrainsMono(fontSize: 10),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.alarm), label: 'ALARMS'),
            BottomNavigationBarItem(icon: Icon(Icons.group), label: 'ENEMIES'),
            BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'FEED'),
            BottomNavigationBarItem(
              icon: Icon(Icons.workspace_premium),
              label: 'PRO',
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _heroArmed = true;
  late Timer _timer;
  int _countdownSecs = 6 * 3600 + 12 * 60 + 8;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_countdownSecs > 0) setState(() => _countdownSecs--);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _openRoute(Widget page) {
    HapticFeedback.mediumImpact();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final h = (_countdownSecs ~/ 3600).toString().padLeft(2, '0');
    final m = ((_countdownSecs % 3600) ~/ 60).toString().padLeft(2, '0');
    final s = (_countdownSecs % 60).toString().padLeft(2, '0');

    return SafeArea(
      child: Column(
        children: [
          // Sticky Glassmorphic Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: LuxuryTheme.bgVoid,
              border: Border(
                bottom: BorderSide(color: LuxuryTheme.borderSubtle, width: 1),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: LuxuryTheme.bgElevated,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: LuxuryTheme.borderSubtle),
                      ),
                      child: Text(
                        'AE',
                        style: GoogleFonts.chakraPetch(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: LuxuryTheme.accentCyan,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'AlarmEnemy',
                          style: GoogleFonts.chakraPetch(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: LuxuryTheme.textPrimary,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: LuxuryTheme.accentCyan,
                                shape: BoxShape.circle,
                              ),
                            )
                                .animate(onPlay: (c) => c.repeat(reverse: true))
                                .fade(begin: 1.0, end: 0.3, duration: 800.ms),
                            const SizedBox(width: 6),
                            Text(
                              'SYNC · 3 ENEMIES',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 10,
                                color: LuxuryTheme.accentCyan,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => _openRoute(const RingingScreen()),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: LuxuryTheme.bgSurface,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: LuxuryTheme.accentCrimson.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: LuxuryTheme.accentCrimson,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'TEST RING',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: LuxuryTheme.accentCrimson,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Main Scrollable Telemetry Feed
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // 1. Hero Armed Alarm Card
                Container(
                  decoration: BoxDecoration(
                    color: LuxuryTheme.bgSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: LuxuryTheme.borderSubtle),
                  ),
                  child: Column(
                    children: [
                      // Top Telemetry Strip
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: const BoxDecoration(
                          color: LuxuryTheme.bgElevated,
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(11)),
                          border: Border(
                            bottom: BorderSide(color: LuxuryTheme.borderSubtle),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'ARMED BY RAHUL',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 11,
                                color: LuxuryTheme.accentCyan,
                              ),
                            ),
                            Text(
                              'T-$h:$m:$s',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: LuxuryTheme.accentCrimson,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Clock + Toggle
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '5:30 AM',
                                  style: GoogleFonts.chakraPetch(
                                    fontSize: 38,
                                    fontWeight: FontWeight.w700,
                                    color: LuxuryTheme.textPrimary,
                                    height: 1.0,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Hostel Leg Day · 100% Stream',
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: LuxuryTheme.textMuted,
                                  ),
                                ),
                              ],
                            ),
                            Switch(
                              value: _heroArmed,
                              activeThumbColor: LuxuryTheme.bgVoid,
                              activeTrackColor: LuxuryTheme.accentCyan,
                              onChanged: (v) {
                                HapticFeedback.selectionClick();
                                setState(() => _heroArmed = v);
                              },
                            ),
                          ],
                        ),
                      ),
                      // 5S Voice Taunt Strip
                      Container(
                        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: LuxuryTheme.bgElevated,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: LuxuryTheme.borderSubtle),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '5S VOICE TAUNT',
                                    style: GoogleFonts.jetBrainsMono(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: LuxuryTheme.accentCrimson,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '"Wake up bro, gym starts in 10 mins!"',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.inter(
                                      fontSize: 13,
                                      color: LuxuryTheme.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () => _openRoute(const RingingScreen()),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: LuxuryTheme.accentCrimson,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'RING',
                                  style: GoogleFonts.jetBrainsMono(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: LuxuryTheme.bgVoid,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Footer Telemetry
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: const BoxDecoration(
                          color: LuxuryTheme.bgElevated,
                          borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(11)),
                          border: Border(
                            top: BorderSide(color: LuxuryTheme.borderSubtle),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'PROOF: TOOTHBRUSH',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 11,
                                color: LuxuryTheme.accentCyan,
                              ),
                            ),
                            Text(
                              'SNITCH: 3M',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 11,
                                color: LuxuryTheme.accentCrimson,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // 2. 3-Column Telemetry Metrics Strip
                Row(
                  children: [
                    _MetricBox('STREAK', '12 DAYS', LuxuryTheme.accentCyan),
                    const SizedBox(width: 8),
                    _MetricBox('SNITCHED', '02×', LuxuryTheme.accentCrimson),
                    const SizedBox(width: 8),
                    _MetricBox('PROOFS', '19 OK', LuxuryTheme.textPrimary),
                  ],
                ),

                const SizedBox(height: 20),

                // 3. Paired Enemies Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Paired Enemies',
                      style: GoogleFonts.chakraPetch(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: LuxuryTheme.textPrimary,
                      ),
                    ),
                    Text(
                      'ENEMY-7492',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: LuxuryTheme.accentCyan,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Paired Enemies List
                Container(
                  decoration: BoxDecoration(
                    color: LuxuryTheme.bgSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: LuxuryTheme.borderSubtle),
                  ),
                  child: Column(
                    children: [
                      _EnemyRow('Rahul Sharma', 'Roommate · 6:00 AM Math',
                          () => _openRoute(const ComposerScreen())),
                      const Divider(color: LuxuryTheme.borderSubtle, height: 1),
                      _EnemyRow('Ananya Nair', '8:15 AM · Voice Roast',
                          () => _openRoute(const ComposerScreen())),
                      const Divider(color: LuxuryTheme.borderSubtle, height: 1),
                      _EnemyRow('Kabir Singh', 'Gym · 5:45 AM Photo Proof',
                          () => _openRoute(const ComposerScreen())),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Primary CTA
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: LuxuryTheme.accentCrimson,
                      foregroundColor: LuxuryTheme.bgVoid,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => _openRoute(const ComposerScreen()),
                    icon: const Icon(Icons.alarm_add),
                    label: Text(
                      'Set Enemy Alarm',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MonolithGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2C2C32).withValues(alpha: 0.28)
      ..strokeWidth = 1;
    const step = 24.0;
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MetricBox extends StatelessWidget {
  const _MetricBox(this.label, this.value, this.valueColor);

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: LuxuryTheme.bgSurface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: LuxuryTheme.borderSubtle),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 10,
                color: LuxuryTheme.textMuted,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.chakraPetch(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: valueColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EnemyRow extends StatelessWidget {
  const _EnemyRow(this.name, this.subtitle, this.onArm);

  final String name;
  final String subtitle;
  final VoidCallback onArm;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: GoogleFonts.chakraPetch(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: LuxuryTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: LuxuryTheme.textMuted,
                ),
              ),
            ],
          ),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: LuxuryTheme.borderSubtle),
              foregroundColor: LuxuryTheme.textPrimary,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            onPressed: onArm,
            child: Text(
              'ARM',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
