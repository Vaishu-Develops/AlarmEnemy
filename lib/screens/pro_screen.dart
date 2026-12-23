import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/luxury_theme.dart';

class ProScreen extends StatefulWidget {
  const ProScreen({super.key});

  @override
  State<ProScreen> createState() => _ProScreenState();
}

class _ProScreenState extends State<ProScreen> {
  bool _yearly = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'ALARMENEMY // PRO',
          style: GoogleFonts.jetBrainsMono(
            fontSize: 14,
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
            Text(
              'NEVER SLEEP THROUGH AGAIN',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: LuxuryTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            _ProFeatureRow(
              title: 'PHOTO PROOF DISMISS',
              subtitle: 'Live toothbrush/sink verification — impossible to cheat in bed.',
            ),
            _ProFeatureRow(
              title: '5S VOICE TAUNT ALARMS',
              subtitle: 'Friend voice roast blasts at 100% alarm volume.',
            ),
            _ProFeatureRow(
              title: 'AUTO-CALL SNITCH',
              subtitle: 'Pings your Enemy if you fail to dismiss in 3 minutes.',
            ),
            _ProFeatureRow(
              title: 'UNLIMITED ENEMIES',
              subtitle: 'Pair with roommates, gym buddies, and partners.',
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: _PlanTile(
                    label: 'YEARLY (SAVE 68%)',
                    price: '₹299/yr',
                    selected: _yearly,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() => _yearly = true);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _PlanTile(
                    label: 'MONTHLY',
                    price: '₹79/mo',
                    selected: !_yearly,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() => _yearly = false);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: LuxuryTheme.accentGold,
                  foregroundColor: LuxuryTheme.bgVoid,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: LuxuryTheme.bgElevated,
                      content: Text(
                        'Google Play Billing (${_yearly ? "₹299/yr" : "₹79/mo"} UPI) ready',
                        style: const TextStyle(color: LuxuryTheme.accentCyan),
                      ),
                    ),
                  );
                },
                child: Text(
                  'UPGRADE VIA GOOGLE PLAY (UPI) →',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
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

class _ProFeatureRow extends StatelessWidget {
  const _ProFeatureRow({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: LuxuryTheme.bgSurface,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: LuxuryTheme.borderSubtle),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.bolt_rounded, color: LuxuryTheme.accentCyan, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: LuxuryTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: LuxuryTheme.textMuted,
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

class _PlanTile extends StatelessWidget {
  const _PlanTile({
    required this.label,
    required this.price,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String price;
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
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: selected ? LuxuryTheme.accentCyan : LuxuryTheme.borderSubtle,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 10,
                color: selected ? LuxuryTheme.accentCyan : LuxuryTheme.textMuted,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              price,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: LuxuryTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
