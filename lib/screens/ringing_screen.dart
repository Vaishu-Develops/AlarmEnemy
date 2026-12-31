import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import '../theme/luxury_theme.dart';

class RingingScreen extends StatefulWidget {
  const RingingScreen({
    super.key,
    this.enemyName = 'Rahul',
    this.sound = 'SIREN',
  });

  final String enemyName;
  final String sound;

  @override
  State<RingingScreen> createState() => _RingingScreenState();
}

class _RingingScreenState extends State<RingingScreen>
    with SingleTickerProviderStateMixin {
  int _snitchSeconds = 133;
  int _liveSec = 14;
  Timer? _timer;
  late AnimationController _orbitCtrl;
  final _player = AudioPlayer();
  bool _usePhotoProof = true;
  bool _disarmed = false;
  String _mathInput = '';
  late String _mathQuestion;
  late int _mathAnswer;
  final Set<String> _primed = {'LIGHTS'};

  @override
  void initState() {
    super.initState();
    _generateMathPuzzle();
    _orbitCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    )..repeat();
    _startAlarmAudio();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_disarmed && _snitchSeconds % 2 == 0) {
        HapticFeedback.heavyImpact();
      }
      setState(() {
        _liveSec = (_liveSec + 1) % 60;
        if (_snitchSeconds > 0 && !_disarmed) _snitchSeconds--;
      });
    });
  }

  void _generateMathPuzzle() {
    final rng = math.Random();
    final a = 12 + rng.nextInt(38); // 12..49
    final b = 3 + rng.nextInt(7);   // 3..9
    final c = 5 + rng.nextInt(25);  // 5..29
    if (rng.nextBool()) {
      _mathQuestion = '$a × $b + $c';
      _mathAnswer = a * b + c;
    } else {
      _mathQuestion = '$a × $b − $c';
      _mathAnswer = a * b - c;
    }
  }

  Future<void> _startAlarmAudio() async {
    try {
      final dir = await getTemporaryDirectory();
      final taunt = File('${dir.path}/voice_taunt.m4a');
      if (widget.sound == 'CUSTOM' && await taunt.exists()) {
        await _player.setFilePath(taunt.path);
      } else if (widget.sound == 'AIRHORN') {
        await _player.setAsset('assets/audio/airhorn.wav');
      } else if (widget.sound == 'BELL') {
        await _player.setAsset('assets/audio/bell.wav');
      } else {
        await _player.setAsset('assets/audio/siren.wav');
      }
      await _player.setLoopMode(LoopMode.one);
      await _player.setVolume(1.0);
      await _player.play();
    } catch (_) {}
  }

  @override
  void dispose() {
    _player.stop();
    _player.dispose();
    _orbitCtrl.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _togglePrime(String key) {
    HapticFeedback.selectionClick();
    setState(() {
      if (_primed.contains(key)) {
        _primed.remove(key);
      } else {
        _primed.add(key);
      }
    });
  }

  void _pressKey(String digit) {
    HapticFeedback.selectionClick();
    if (_mathInput.length < 4) setState(() => _mathInput += digit);
  }

  void _clearMath() {
    HapticFeedback.selectionClick();
    setState(() => _mathInput = '');
  }

  void _submitMath() {
    HapticFeedback.heavyImpact();
    if (int.tryParse(_mathInput) == _mathAnswer) {
      _disarmAndPop('$_mathAnswer OK! Alarm Disarmed');
    } else {
      setState(() => _mathInput = 'ERR');
      Future.delayed(const Duration(milliseconds: 600), () {
        if (mounted) setState(() => _mathInput = '');
      });
    }
  }

  void _verifyPhoto() {
    HapticFeedback.heavyImpact();
    _disarmAndPop('Day 13 Claimed! Alarm Disarmed');
  }

  void _disarmAndPop(String msg) {
    _player.stop();
    setState(() => _disarmed = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: LuxuryTheme.bgElevated,
        content: Text(msg, style: const TextStyle(color: LuxuryTheme.accentCyan)),
      ),
    );
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final mins = (_snitchSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_snitchSeconds % 60).toString().padLeft(2, '0');
    final secStr = _liveSec.toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: LuxuryTheme.bgVoid,
      body: Stack(
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: CustomPaint(painter: _RingingGridPainter()),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                // Top Telemetry Bar
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom:
                          BorderSide(color: LuxuryTheme.borderSubtle, width: 1),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: LuxuryTheme.bgSurface,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: LuxuryTheme.borderSubtle),
                          ),
                          child: const Icon(Icons.arrow_back,
                              color: LuxuryTheme.textPrimary, size: 18),
                        ),
                      ),
                      Text(
                        'DAY 13 · LEG DAY  |  22°C FRESH',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 10,
                          color: LuxuryTheme.accentCyan,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: LuxuryTheme.accentCyan.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                              color: LuxuryTheme.accentCyan
                                  .withValues(alpha: 0.4)),
                        ),
                        child: Text(
                          '12D',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: LuxuryTheme.accentCyan,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                LinearProgressIndicator(
                  value: _snitchSeconds / 180,
                  backgroundColor: LuxuryTheme.bgElevated,
                  color: LuxuryTheme.accentCrimson,
                  minHeight: 3,
                ),

                // Chrono-Horizon Reactor Stage
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: SizedBox(
                    width: 260,
                    height: 190,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        RepaintBoundary(
                          child: AnimatedBuilder(
                            animation: _orbitCtrl,
                            builder: (_, __) => CustomPaint(
                              size: const Size(260, 190),
                              painter: _ChronoHorizonPainter(_orbitCtrl.value),
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${widget.enemyName.toUpperCase()} · ARMED',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 11,
                                color: LuxuryTheme.accentCyan,
                              ),
                            ),
                            const SizedBox(height: 6),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '5:30',
                                    style: GoogleFonts.chakraPetch(
                                      fontSize: 64,
                                      fontWeight: FontWeight.w700,
                                      color: LuxuryTheme.textPrimary,
                                      height: 0.9,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'AM',
                                        style: GoogleFonts.jetBrainsMono(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: LuxuryTheme.accentCrimson,
                                        ),
                                      ),
                                      Text(
                                        ':$secStr',
                                        style: GoogleFonts.jetBrainsMono(
                                          fontSize: 12,
                                          color: LuxuryTheme.textMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'SUNRISE 06:04 · ANANYA UP',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 10,
                                color: LuxuryTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Split-Rail: Voice Roast | Live Snitch Reactor
                Container(
                  decoration: const BoxDecoration(
                    color: LuxuryTheme.bgSurface,
                    border: Border.symmetric(
                      horizontal:
                          BorderSide(color: LuxuryTheme.borderSubtle, width: 1),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 8,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            border: Border(
                              right: BorderSide(
                                  color: LuxuryTheme.borderSubtle, width: 1),
                            ),
                          ),
                          child: Row(
                            children: [
                              Row(
                                children: List.generate(
                                  8,
                                  (i) => Container(
                                    width: 2.5,
                                    height: (10 + (i % 4) * 5).toDouble(),
                                    margin: const EdgeInsets.only(right: 2.5),
                                    color: LuxuryTheme.accentCrimson,
                                  )
                                      .animate(
                                          onPlay: (c) =>
                                              c.repeat(reverse: true))
                                      .scaleY(
                                        begin: 0.3,
                                        end: 1.0,
                                        delay: (i * 60).ms,
                                        duration: 400.ms,
                                      ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '5S ROAST · 100%',
                                      style: GoogleFonts.jetBrainsMono(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: LuxuryTheme.accentCrimson,
                                      ),
                                    ),
                                    Text(
                                      '"Wake up bro, leg day!"',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        color: LuxuryTheme.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          color:
                              LuxuryTheme.accentCrimson.withValues(alpha: 0.12),
                          child: Column(
                            children: [
                              Text(
                                'SNITCH',
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: LuxuryTheme.accentCrimson,
                                ),
                              ),
                              Text(
                                _disarmed ? 'SAFE' : '$mins:$secs',
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: LuxuryTheme.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Freshness Ignition Rail
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'FRESHNESS IGNITION · TAP TO PRIME',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 10,
                              color: LuxuryTheme.textMuted,
                            ),
                          ),
                          Text(
                            '${_primed.length} / 3',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 10,
                              color: LuxuryTheme.accentCyan,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          for (final item in [
                            ('LIGHTS', Icons.light_mode),
                            ('WATER', Icons.water_drop),
                            ('STAND', Icons.directions_run),
                          ])
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                    right: item.$1 == 'STAND' ? 0 : 6),
                                child: GestureDetector(
                                  onTap: () => _togglePrime(item.$1),
                                  child: Container(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    decoration: BoxDecoration(
                                      color: _primed.contains(item.$1)
                                          ? LuxuryTheme.accentCyan
                                              .withValues(alpha: 0.15)
                                          : LuxuryTheme.bgSurface,
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: _primed.contains(item.$1)
                                            ? LuxuryTheme.accentCyan
                                            : LuxuryTheme.borderSubtle,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          item.$2,
                                          size: 14,
                                          color: _primed.contains(item.$1)
                                              ? LuxuryTheme.accentCyan
                                              : LuxuryTheme.textMuted,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          item.$1,
                                          style: GoogleFonts.jetBrainsMono(
                                            fontSize: 10,
                                            color: _primed.contains(item.$1)
                                                ? LuxuryTheme.accentCyan
                                                : LuxuryTheme.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Segmented Switcher + Dismiss HUD
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: LuxuryTheme.bgSurface,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: LuxuryTheme.borderSubtle),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: _ModeTab(
                                  label: 'PHOTO PROOF HUD',
                                  selected: _usePhotoProof,
                                  onTap: () =>
                                      setState(() => _usePhotoProof = true),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: _ModeTab(
                                  label: 'MATH KEYPAD',
                                  selected: !_usePhotoProof,
                                  onTap: () =>
                                      setState(() => _usePhotoProof = false),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: _usePhotoProof
                              ? SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      Container(
                                        width: double.infinity,
                                        height: 84,
                                        decoration: BoxDecoration(
                                          color: LuxuryTheme.bgSurface,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                              color: LuxuryTheme.accentCyan
                                                  .withValues(alpha: 0.6)),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Icon(
                                              Icons.center_focus_strong_rounded,
                                              size: 30,
                                              color: LuxuryTheme.accentCyan,
                                            ),
                                            const SizedBox(width: 10),
                                            Text(
                                              'TOOTHBRUSH · 96% ML MATCH',
                                              style: GoogleFonts.jetBrainsMono(
                                                fontSize: 11,
                                                color: LuxuryTheme.accentCyan,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      SizedBox(
                                        width: double.infinity,
                                        height: 48,
                                        child: ElevatedButton.icon(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                LuxuryTheme.accentCyan,
                                            foregroundColor: LuxuryTheme.bgVoid,
                                            shape: const StadiumBorder(),
                                          ),
                                          onPressed: _verifyPhoto,
                                          icon: const Icon(Icons.photo_camera,
                                              size: 18),
                                          label: Text(
                                            'Verify & Claim Day 13',
                                            style: GoogleFonts.inter(
                                                fontWeight: FontWeight.w700),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Column(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: LuxuryTheme.bgSurface,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                            color: LuxuryTheme.borderSubtle),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            _mathQuestion,
                                            style: GoogleFonts.jetBrainsMono(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w700,
                                              color: LuxuryTheme.textPrimary,
                                            ),
                                          ),
                                          Text(
                                            _mathInput.isEmpty
                                                ? '_'
                                                : _mathInput,
                                            style: GoogleFonts.jetBrainsMono(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w700,
                                              color: LuxuryTheme.accentCyan,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          for (final row in [
                                            ['1', '2', '3'],
                                            ['4', '5', '6'],
                                            ['7', '8', '9'],
                                            ['CLR', '0', 'OK'],
                                          ])
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    bottom: 6),
                                                child: Row(
                                                  children: [
                                                    for (final k in row)
                                                      Expanded(
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                            right: k == row.last
                                                                ? 0
                                                                : 6,
                                                          ),
                                                          child: _KeyBtn(
                                                            k,
                                                            k == 'CLR'
                                                                ? _clearMath
                                                                : (k == 'OK'
                                                                    ? _submitMath
                                                                    : () =>
                                                                        _pressKey(
                                                                            k)),
                                                            muted: k == 'CLR',
                                                            primary: k == 'OK',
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
                                  ],
                                ),
                        ),
                      ],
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

class _ModeTab extends StatelessWidget {
  const _ModeTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? LuxuryTheme.accentCrimson : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          label,
          style: GoogleFonts.jetBrainsMono(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: selected ? LuxuryTheme.bgVoid : LuxuryTheme.textMuted,
          ),
        ),
      ),
    );
  }
}

class _KeyBtn extends StatelessWidget {
  const _KeyBtn(this.label, this.onTap,
      {this.muted = false, this.primary = false});

  final String label;
  final VoidCallback onTap;
  final bool muted;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor:
            primary ? LuxuryTheme.accentCrimson : LuxuryTheme.bgElevated,
        foregroundColor: primary
            ? LuxuryTheme.bgVoid
            : (muted ? LuxuryTheme.textMuted : LuxuryTheme.textPrimary),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: BorderSide(
            color: primary ? LuxuryTheme.accentCrimson : LuxuryTheme.borderSubtle,
          ),
        ),
      ),
      onPressed: onTap,
      child: Text(
        label,
        style: GoogleFonts.jetBrainsMono(
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ChronoHorizonPainter extends CustomPainter {
  _ChronoHorizonPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final angle = t * 2 * math.pi;

    final outerPaint = Paint()
      ..color = LuxuryTheme.accentCyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: 88),
      angle,
      math.pi * 0.5,
      false,
      outerPaint,
    );

    final innerPaint = Paint()
      ..color = LuxuryTheme.accentCrimson.withValues(alpha: 0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: 74),
      -angle * 1.4,
      math.pi * 0.65,
      false,
      innerPaint,
    );

    final horizonPaint = Paint()
      ..color = LuxuryTheme.accentCyan.withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: 82),
      math.pi * 1.1,
      math.pi * 0.8,
      false,
      horizonPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ChronoHorizonPainter oldDelegate) =>
      oldDelegate.t != t;
}

class _RingingGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2C2C32).withValues(alpha: 0.25)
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
