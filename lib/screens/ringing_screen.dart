import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  int _snitchSeconds = 133;
  Timer? _timer;
  bool _usePhotoProof = true;
  bool _disarmed = false;
  String _mathInput = '';

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_snitchSeconds > 0 && !_disarmed) {
        setState(() => _snitchSeconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _pressKey(String digit) {
    HapticFeedback.selectionClick();
    if (_mathInput.length < 4) {
      setState(() => _mathInput += digit);
    }
  }

  void _clearMath() {
    HapticFeedback.selectionClick();
    setState(() => _mathInput = '');
  }

  void _submitMath() {
    HapticFeedback.heavyImpact();
    if (_mathInput == '357') {
      setState(() => _disarmed = true);
      Navigator.pop(context);
    } else {
      setState(() => _mathInput = 'ERR');
      Future.delayed(const Duration(milliseconds: 600), () {
        if (mounted) setState(() => _mathInput = '');
      });
    }
  }

  void _verifyPhoto() {
    HapticFeedback.heavyImpact();
    setState(() => _disarmed = true);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final mins = (_snitchSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_snitchSeconds % 60).toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: LuxuryTheme.bgVoid,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              // Top Snitch Countdown & Exit
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: LuxuryTheme.bgSurface,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: LuxuryTheme.borderSubtle),
                      ),
                      child: const Icon(Icons.arrow_back,
                          color: LuxuryTheme.textPrimary, size: 20),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: LuxuryTheme.accentCrimson.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: LuxuryTheme.accentCrimson),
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
                        )
                            .animate(onPlay: (c) => c.repeat(reverse: true))
                            .fade(begin: 1.0, end: 0.3, duration: 600.ms),
                        const SizedBox(width: 8),
                        Text(
                          _disarmed
                              ? 'SNITCH DISARMED'
                              : 'SNITCH IN $mins:$secs',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: LuxuryTheme.accentCrimson,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: _snitchSeconds / 180,
                backgroundColor: LuxuryTheme.bgElevated,
                color: LuxuryTheme.accentCrimson,
                minHeight: 3,
              ),
              const SizedBox(height: 18),

              // Clock Hero
              Text(
                '${widget.enemyName.toUpperCase()} IS WAKING YOU UP',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: LuxuryTheme.accentCrimson,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '5:30 AM',
                style: GoogleFonts.chakraPetch(
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                  color: LuxuryTheme.textPrimary,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '100% ALARM STREAM · LOOP ACTIVE',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 10,
                  color: LuxuryTheme.textMuted,
                ),
              ),
              const SizedBox(height: 16),

              // 5S Voice Taunt Card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: LuxuryTheme.bgSurface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: LuxuryTheme.accentCrimson.withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: [
                    Row(
                      children: List.generate(
                        5,
                        (i) => Container(
                          width: 3,
                          height: (10 + (i % 3) * 6).toDouble(),
                          margin: const EdgeInsets.only(right: 3),
                          color: LuxuryTheme.accentCrimson,
                        )
                            .animate(onPlay: (c) => c.repeat(reverse: true))
                            .scaleY(
                              begin: 0.4,
                              end: 1.1,
                              delay: (i * 80).ms,
                              duration: 400.ms,
                            ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '5S VOICE TAUNT',
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: LuxuryTheme.accentCrimson,
                                ),
                              ),
                              Text(
                                '0:03 / 0:05',
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 10,
                                  color: LuxuryTheme.textMuted,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '"Wake up bro, leg day starts in 10 mins!"',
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
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Segmented Control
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
                        label: 'PHOTO PROOF',
                        selected: _usePhotoProof,
                        onTap: () => setState(() => _usePhotoProof = true),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: _ModeTab(
                        label: 'MATH PUZZLE',
                        selected: !_usePhotoProof,
                        onTap: () => setState(() => _usePhotoProof = false),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Mode A or Mode B
              Expanded(
                child: _usePhotoProof
                    ? Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: LuxuryTheme.bgSurface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: LuxuryTheme.borderSubtle),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Target: Toothbrush / Sink',
                                  style: GoogleFonts.chakraPetch(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: LuxuryTheme.textPrimary,
                                  ),
                                ),
                                Text(
                                  'ML KIT READY',
                                  style: GoogleFonts.jetBrainsMono(
                                    fontSize: 10,
                                    color: LuxuryTheme.accentCyan,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: LuxuryTheme.bgVoid,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: LuxuryTheme.accentCyan
                                          .withValues(alpha: 0.6)),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.center_focus_strong_rounded,
                                      size: 48,
                                      color: LuxuryTheme.accentCyan,
                                    )
                                        .animate(
                                            onPlay: (c) =>
                                                c.repeat(reverse: true))
                                        .scale(
                                          begin: const Offset(0.94, 0.94),
                                          end: const Offset(1.06, 1.06),
                                          duration: 700.ms,
                                        ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'TOOTHBRUSH VERIFIED · 96%',
                                      style: GoogleFonts.jetBrainsMono(
                                        fontSize: 11,
                                        color: LuxuryTheme.accentCyan,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: LuxuryTheme.accentCyan,
                                  foregroundColor: LuxuryTheme.bgVoid,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: _verifyPhoto,
                                icon: const Icon(Icons.photo_camera, size: 18),
                                label: Text(
                                  'Verify Toothbrush Photo',
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: LuxuryTheme.bgSurface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: LuxuryTheme.borderSubtle),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                              decoration: BoxDecoration(
                                color: LuxuryTheme.bgVoid,
                                borderRadius: BorderRadius.circular(8),
                                border:
                                    Border.all(color: LuxuryTheme.borderSubtle),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '47 × 8 − 19',
                                    style: GoogleFonts.jetBrainsMono(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: LuxuryTheme.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    _mathInput.isEmpty ? '_' : _mathInput,
                                    style: GoogleFonts.jetBrainsMono(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: LuxuryTheme.accentCyan,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Expanded(
                              child: GridView.count(
                                crossAxisCount: 3,
                                childAspectRatio: 2.1,
                                mainAxisSpacing: 6,
                                crossAxisSpacing: 6,
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  for (final d in [
                                    '1',
                                    '2',
                                    '3',
                                    '4',
                                    '5',
                                    '6',
                                    '7',
                                    '8',
                                    '9'
                                  ])
                                    _KeyBtn(d, () => _pressKey(d)),
                                  _KeyBtn('CLR', _clearMath, muted: true),
                                  _KeyBtn('0', () => _pressKey('0')),
                                  _KeyBtn('OK', _submitMath, primary: true),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
              const SizedBox(height: 10),
              Text(
                'DRAW-OVER-LOCK-SCREEN ACTIVE · CANNOT SNOOZE',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 10,
                  color: LuxuryTheme.textMuted,
                ),
              ),
            ],
          ),
        ),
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
            fontSize: 11,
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
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
