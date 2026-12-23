import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import '../theme/luxury_theme.dart';
import '../services/alarm_service.dart';

class ComposerScreen extends StatefulWidget {
  const ComposerScreen({super.key});

  @override
  State<ComposerScreen> createState() => _ComposerScreenState();
}

class _ComposerScreenState extends State<ComposerScreen> {
  String _enemy = 'Rahul';
  int _minutes = 330; // 5:30 AM
  String _challenge = 'photo';
  String _sound = 'SIREN';
  bool _snitchEnabled = true;
  bool _showDrawer = false;
  String _search = '';
  final _recorder = AudioRecorder();
  bool _isRecording = false;
  String? _tauntPath;

  static const _enemies = ['Rahul', 'Ananya', 'Kabir', 'Vikram', 'Meera', 'Dev'];

  String get _timeLabel {
    final mTotal = ((_minutes % 1440) + 1440) % 1440;
    final h24 = mTotal ~/ 60;
    final m = (mTotal % 60).toString().padLeft(2, '0');
    final period = h24 >= 12 ? 'PM' : 'AM';
    final h12 = h24 % 12 == 0 ? 12 : h24 % 12;
    return '$h12:$m $period';
  }

  @override
  void dispose() {
    _recorder.dispose();
    super.dispose();
  }

  Future<void> _toggleRecord() async {
    HapticFeedback.mediumImpact();
    if (_isRecording) {
      final path = await _recorder.stop();
      setState(() {
        _isRecording = false;
        _tauntPath = path;
        _sound = 'CUSTOM';
      });
      return;
    }
    final status = await Permission.microphone.request();
    if (!status.isGranted) return;
    final dir = await getTemporaryDirectory();
    final outPath = '${dir.path}/voice_taunt.m4a';
    await _recorder.start(const RecordConfig(), path: outPath);
    setState(() => _isRecording = true);
    Future.delayed(const Duration(seconds: 5), () async {
      if (_isRecording && mounted) {
        final path = await _recorder.stop();
        setState(() {
          _isRecording = false;
          _tauntPath = path;
          _sound = 'CUSTOM';
        });
      }
    });
  }

  Future<void> _pickCustomTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _minutes ~/ 60, minute: _minutes % 60),
    );
    if (picked != null) {
      setState(() => _minutes = picked.hour * 60 + picked.minute);
    }
  }

  Future<void> _lockAlarm() async {
    HapticFeedback.heavyImpact();
    final now = DateTime.now();
    var trigger = DateTime(
        now.year, now.month, now.day, _minutes ~/ 60, _minutes % 60);
    if (trigger.isBefore(now)) {
      trigger = trigger.add(const Duration(days: 1));
    }
    await AlarmService.scheduleEnemyAlarm(alarmId: 101, triggerAt: trigger);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: LuxuryTheme.bgElevated,
        content: Text(
          'Armed for $_enemy ($_timeLabel)',
          style: const TextStyle(color: LuxuryTheme.accentCyan),
        ),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LuxuryTheme.bgVoid,
      body: SafeArea(
        child: Column(
          children: [
            // Header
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
                  Text(
                    'Arm Enemy Alarm',
                    style: GoogleFonts.chakraPetch(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: LuxuryTheme.textPrimary,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: LuxuryTheme.accentCyan,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'SYNC',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 11,
                          color: LuxuryTheme.accentCyan,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // 01 · Target Enemy (Scalable Rail + Searchable Drawer)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '01 · Target Enemy (6)',
                        style: GoogleFonts.chakraPetch(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: LuxuryTheme.textPrimary,
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            setState(() => _showDrawer = !_showDrawer),
                        child: Text(
                          _showDrawer ? 'HIDE ▲' : 'ALL (6) ▼',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 11,
                            color: LuxuryTheme.accentCyan,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 62,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _enemies.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, i) {
                        final name = _enemies[i];
                        final selected = _enemy == name;
                        return GestureDetector(
                          onTap: () {
                            HapticFeedback.selectionClick();
                            setState(() => _enemy = name);
                          },
                          child: Container(
                            width: 92,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: LuxuryTheme.bgSurface,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: selected
                                    ? LuxuryTheme.accentCyan
                                    : LuxuryTheme.borderSubtle,
                                width: selected ? 2 : 1,
                              ),
                            ),
                            child: Text(
                              name.toUpperCase(),
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: selected
                                    ? LuxuryTheme.accentCyan
                                    : LuxuryTheme.textPrimary,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  if (_showDrawer) ...[
                    const SizedBox(height: 10),
                    TextField(
                      onChanged: (v) => setState(() => _search = v.trim().toLowerCase()),
                      style: GoogleFonts.inter(
                          fontSize: 13, color: LuxuryTheme.textPrimary),
                      decoration: InputDecoration(
                        hintText: 'Filter paired enemies...',
                        hintStyle:
                            const TextStyle(color: LuxuryTheme.textMuted),
                        prefixIcon: const Icon(Icons.search,
                            size: 18, color: LuxuryTheme.textMuted),
                        filled: true,
                        fillColor: LuxuryTheme.bgSurface,
                        isDense: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(color: LuxuryTheme.borderSubtle),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final name in _enemies.where(
                            (e) => _search.isEmpty || e.toLowerCase().contains(_search)))
                          ChoiceChip(
                            label: Text(name),
                            selected: _enemy == name,
                            selectedColor:
                                LuxuryTheme.accentCyan.withValues(alpha: 0.2),
                            onSelected: (_) => setState(() => _enemy = name),
                          ),
                      ],
                    ),
                  ],

                  const SizedBox(height: 20),

                  // 02 · Full-Range 24H Precision Time Control
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '02 · Wake-Up Time',
                        style: GoogleFonts.chakraPetch(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: LuxuryTheme.textPrimary,
                        ),
                      ),
                      Text(
                        '24H · ANY TIME',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 10,
                          color: LuxuryTheme.accentCyan,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(16),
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
                              _timeLabel,
                              style: GoogleFonts.chakraPetch(
                                fontSize: 32,
                                fontWeight: FontWeight.w700,
                                color: LuxuryTheme.textPrimary,
                              ),
                            ),
                            Row(
                              children: [
                                _SnapChip('-1m', 0, false, () {
                                  setState(() => _minutes = (_minutes - 1 + 1440) % 1440);
                                }),
                                const SizedBox(width: 4),
                                _SnapChip('+1m', 0, false, () {
                                  setState(() => _minutes = (_minutes + 1) % 1440);
                                }),
                                const SizedBox(width: 6),
                                _SnapChip('PICK', 0, true, _pickCustomTime),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            for (final p in [
                              ('5:30 AM', 330),
                              ('6:00 AM', 360),
                              ('8:15 AM', 495),
                              ('2:30 PM', 870),
                            ])
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(
                                      right: p.$1 == '2:30 PM' ? 0 : 4),
                                  child: _SnapChip(
                                    p.$1,
                                    p.$2.toDouble(),
                                    _minutes == p.$2,
                                    () => setState(() => _minutes = p.$2),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        Slider(
                          value: (_minutes ~/ 5 * 5).toDouble().clamp(0, 1435),
                          min: 0,
                          max: 1435,
                          divisions: 287,
                          activeColor: LuxuryTheme.accentCrimson,
                          inactiveColor: LuxuryTheme.bgElevated,
                          onChanged: (v) => setState(() => _minutes = v.round()),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('12:00 AM',
                                style: GoogleFonts.jetBrainsMono(
                                    fontSize: 10, color: LuxuryTheme.textMuted)),
                            Text('12:00 PM',
                                style: GoogleFonts.jetBrainsMono(
                                    fontSize: 10, color: LuxuryTheme.textMuted)),
                            Text('11:55 PM',
                                style: GoogleFonts.jetBrainsMono(
                                    fontSize: 10, color: LuxuryTheme.textMuted)),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 03 · Dismiss Challenge
                  Text(
                    '03 · Dismiss Challenge',
                    style: GoogleFonts.chakraPetch(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: LuxuryTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _ChallengeCard(
                    title: 'Photo Proof: Toothbrush / Sink',
                    subtitle: 'Pro · On-device ML check',
                    icon: Icons.photo_camera,
                    selected: _challenge == 'photo',
                    onTap: () => setState(() => _challenge = 'photo'),
                  ),
                  const SizedBox(height: 8),
                  _ChallengeCard(
                    title: 'Math Puzzle (3 Problems)',
                    subtitle: 'Free · e.g. 47 × 8 − 19',
                    icon: Icons.calculate,
                    selected: _challenge == 'math',
                    onTap: () => setState(() => _challenge = 'math'),
                  ),

                  const SizedBox(height: 20),

                  // 04 · Alarm Sound & 5s Voice Taunt
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '04 · Alarm Sound & Voice Taunt',
                        style: GoogleFonts.chakraPetch(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: LuxuryTheme.textPrimary,
                        ),
                      ),
                      Text(
                        '100% VOL',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 10,
                          color: LuxuryTheme.accentCrimson,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      for (final s in ['SIREN', 'AIRHORN', 'BELL', 'CUSTOM'])
                        Expanded(
                          child: Padding(
                            padding:
                                EdgeInsets.only(right: s == 'CUSTOM' ? 0 : 4),
                            child: _SnapChip(
                              s,
                              0,
                              _sound == s,
                              () {
                                HapticFeedback.selectionClick();
                                setState(() => _sound = s);
                              },
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: LuxuryTheme.bgSurface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: LuxuryTheme.borderSubtle),
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: _toggleRecord,
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: _isRecording
                                  ? LuxuryTheme.accentCyan
                                  : LuxuryTheme.accentCrimson,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              _isRecording ? Icons.stop : Icons.mic,
                              color: LuxuryTheme.bgVoid,
                              size: 22,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '"Get up or I\'m eating your Maggi"',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.chakraPetch(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: LuxuryTheme.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  ...List.generate(
                                    5,
                                    (i) => Container(
                                      width: 3,
                                      height: (8 + (i % 3) * 4).toDouble(),
                                      margin: const EdgeInsets.only(right: 3),
                                      color: LuxuryTheme.accentCrimson,
                                    )
                                        .animate(
                                            onPlay: (c) =>
                                                c.repeat(reverse: true))
                                        .scaleY(
                                          begin: 0.4,
                                          end: 1.1,
                                          delay: (i * 70).ms,
                                          duration: 400.ms,
                                        ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    _isRecording
                                        ? 'RECORDING 5S...'
                                        : (_tauntPath != null
                                            ? 'SAVED · 5S TAUNT READY'
                                            : 'TAP MIC TO RECORD 5S'),
                                    style: GoogleFonts.jetBrainsMono(
                                      fontSize: 10,
                                      color: _isRecording
                                          ? LuxuryTheme.accentCyan
                                          : LuxuryTheme.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Auto-Call Snitch Toggle
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: LuxuryTheme.bgSurface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: LuxuryTheme.borderSubtle),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Auto-Call Snitch (3 mins)',
                                style: GoogleFonts.chakraPetch(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: LuxuryTheme.textPrimary,
                                ),
                              ),
                              Text(
                                'Pings you if $_enemy doesn\'t dismiss in 3 mins.',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: LuxuryTheme.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: _snitchEnabled,
                          activeThumbColor: LuxuryTheme.bgVoid,
                          activeTrackColor: LuxuryTheme.accentCrimson,
                          onChanged: (v) => setState(() => _snitchEnabled = v),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Lock Pill
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: LuxuryTheme.bgVoid,
                border: Border(
                  top: BorderSide(color: LuxuryTheme.borderSubtle, width: 1),
                ),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: LuxuryTheme.bgElevated,
                    foregroundColor: LuxuryTheme.textPrimary,
                    shape: const StadiumBorder(
                      side: BorderSide(color: LuxuryTheme.borderSubtle),
                    ),
                  ),
                  onPressed: _lockAlarm,
                  icon: const Icon(Icons.lock,
                      color: LuxuryTheme.accentCrimson, size: 18),
                  label: Text(
                    'Lock Alarm · $_enemy ($_timeLabel)',
                    style: GoogleFonts.inter(fontWeight: FontWeight.w700),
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

class _SnapChip extends StatelessWidget {
  const _SnapChip(this.label, this.val, this.selected, this.onTap);

  final String label;
  final double val;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: selected ? LuxuryTheme.accentCrimson : LuxuryTheme.bgElevated,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: selected
                ? LuxuryTheme.accentCrimson
                : LuxuryTheme.borderSubtle,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.jetBrainsMono(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: selected ? LuxuryTheme.bgVoid : LuxuryTheme.textPrimary,
          ),
        ),
      ),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  const _ChallengeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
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
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: LuxuryTheme.bgSurface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? LuxuryTheme.accentCyan : LuxuryTheme.borderSubtle,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon,
                color: selected ? LuxuryTheme.accentCyan : LuxuryTheme.textMuted),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.chakraPetch(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: LuxuryTheme.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: selected
                          ? LuxuryTheme.accentCyan
                          : LuxuryTheme.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected ? Icons.check_circle : Icons.radio_button_unchecked,
              color: selected ? LuxuryTheme.accentCyan : LuxuryTheme.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
