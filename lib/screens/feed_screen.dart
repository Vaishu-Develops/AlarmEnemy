import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/luxury_theme.dart';
import 'composer_screen.dart';
import '../widgets/rooster_mascot.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  bool _exported = false;

  void _shareReel() {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: LuxuryTheme.bgSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '9:16 REELS // SNITCH CLIP',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: LuxuryTheme.accentCrimson,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: LuxuryTheme.bgVoid,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: LuxuryTheme.accentCrimson, width: 1.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: LuxuryTheme.accentCrimson,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'SNITCHED 💀',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: LuxuryTheme.bgVoid,
                          ),
                        ),
                      ),
                      const RoosterMascot(mood: RoosterMood.snitched, size: 44),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Rahul\'s 12-day streak DIED at 05:33 AM',
                    style: GoogleFonts.chakraPetch(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: LuxuryTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '"Get up or I\'m eating your Maggi"',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                      color: LuxuryTheme.accentCyan,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'HOSTEL RANK: #3 (5 SNITCHES) • SET BY @ANANYA',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 10,
                      color: LuxuryTheme.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: LuxuryTheme.accentCrimson,
                  foregroundColor: LuxuryTheme.bgVoid,
                ),
                onPressed: () {
                  Navigator.pop(context);
                  setState(() => _exported = true);
                },
                child: Text(
                  'SHARE TO INSTAGRAM / WHATSAPP →',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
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
                          'Proof & Snitch Feed',
                          style: GoogleFonts.chakraPetch(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: LuxuryTheme.textPrimary,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'HOSTEL BLOCK C · LIVE LOG',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 10,
                            color: LuxuryTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: LuxuryTheme.accentCrimson.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                        color: LuxuryTheme.accentCrimson.withValues(alpha: 0.4)),
                  ),
                  child: Text(
                    '2 SNITCHES',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: LuxuryTheme.accentCrimson,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // 1. Verified Photo Proof Event
                Container(
                  decoration: BoxDecoration(
                    color: LuxuryTheme.bgSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: LuxuryTheme.borderSubtle),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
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
                              'RAHUL DISMISSED 5:30 AM',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 11,
                                color: LuxuryTheme.textPrimary,
                              ),
                            ),
                            Text(
                              '05:32:14',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 11,
                                color: LuxuryTheme.accentCyan,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 110,
                        color: LuxuryTheme.bgVoid,
                        alignment: Alignment.bottomLeft,
                        padding: const EdgeInsets.all(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: LuxuryTheme.bgVoid.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                                color: LuxuryTheme.accentCyan
                                    .withValues(alpha: 0.6)),
                          ),
                          child: Text(
                            'TOOTHBRUSH · 96% ML MATCH',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 10,
                              color: LuxuryTheme.accentCyan,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                'Beat the 3-min Snitch timer by 46s.',
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: LuxuryTheme.textMuted,
                                ),
                              ),
                            ),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                    color: LuxuryTheme.borderSubtle),
                                foregroundColor: LuxuryTheme.textPrimary,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              onPressed: _shareReel,
                              icon: const Icon(Icons.movie,
                                  size: 14, color: LuxuryTheme.accentCrimson),
                              label: Text(
                                _exported ? 'EXPORTED!' : '15S REEL',
                                style: GoogleFonts.jetBrainsMono(fontSize: 10),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // 2. Auto-Call Snitch Alert Card
                Container(
                  decoration: BoxDecoration(
                    color: LuxuryTheme.bgSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: LuxuryTheme.accentCrimson.withValues(alpha: 0.6)),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color:
                              LuxuryTheme.accentCrimson.withValues(alpha: 0.15),
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(11)),
                          border: Border(
                            bottom: BorderSide(
                                color: LuxuryTheme.accentCrimson
                                    .withValues(alpha: 0.4)),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'AUTO-CALL SNITCH TRIGGERED',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: LuxuryTheme.accentCrimson,
                              ),
                            ),
                            Text(
                              '05:48:00',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 10,
                                color: LuxuryTheme.accentCrimson,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Kabir slept past 3:00',
                                    style: GoogleFonts.chakraPetch(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: LuxuryTheme.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Roast ping sent to Ananya & Rahul.',
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      color: LuxuryTheme.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: LuxuryTheme.accentCrimson,
                                foregroundColor: LuxuryTheme.bgVoid,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const ComposerScreen()),
                              ),
                              child: Text(
                                'Re-Arm',
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 3. Squad Shame & Streak Ledger
                Text(
                  'Squad Shame & Streak Ledger',
                  style: GoogleFonts.chakraPetch(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: LuxuryTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: LuxuryTheme.bgSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: LuxuryTheme.borderSubtle),
                  ),
                  child: Column(
                    children: const [
                      _LedgerRow('01', 'Ananya Nair', '18D STREAK · 0 SNITCH',
                          LuxuryTheme.accentCyan),
                      Divider(color: LuxuryTheme.borderSubtle, height: 1),
                      _LedgerRow('02', 'Rahul Sharma', '12D STREAK · 2 SNITCH',
                          LuxuryTheme.textMuted),
                      Divider(color: LuxuryTheme.borderSubtle, height: 1),
                      _LedgerRow('03', 'Kabir Singh', '01D STREAK · 5 SNITCH',
                          LuxuryTheme.accentCrimson),
                    ],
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

class _LedgerRow extends StatelessWidget {
  const _LedgerRow(this.rank, this.name, this.stats, this.color);

  final String rank;
  final String name;
  final String stats;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                rank,
                style: GoogleFonts.jetBrainsMono(fontSize: 11, color: color),
              ),
              const SizedBox(width: 12),
              Text(
                name,
                style: GoogleFonts.chakraPetch(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: LuxuryTheme.textPrimary,
                ),
              ),
            ],
          ),
          Text(
            stats,
            style: GoogleFonts.jetBrainsMono(fontSize: 11, color: color),
          ),
        ],
      ),
    );
  }
}
