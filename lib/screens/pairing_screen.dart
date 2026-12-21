import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/luxury_theme.dart';

class PairingScreen extends StatefulWidget {
  const PairingScreen({super.key});

  @override
  State<PairingScreen> createState() => _PairingScreenState();
}

class _PairingScreenState extends State<PairingScreen> {
  final _codeController = TextEditingController();
  final String _myCode = 'ENEMY-8492';

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _pairEnemy() {
    final code = _codeController.text.trim();
    if (code.isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: LuxuryTheme.bgElevated,
        content: Text(
          'Paired with $code',
          style: const TextStyle(color: LuxuryTheme.accentCyan),
        ),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'PAIR ENEMY',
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
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: LuxuryTheme.bgSurface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: LuxuryTheme.borderSubtle),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'YOUR INVITE CODE',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 1.2,
                      color: LuxuryTheme.textMuted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _myCode,
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: LuxuryTheme.accentCyan,
                      letterSpacing: 2.0,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'ENTER FRIEND CODE',
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 1.2,
                color: LuxuryTheme.textMuted,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _codeController,
              textCapitalization: TextCapitalization.characters,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 18,
                color: LuxuryTheme.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: 'ENEMY-XXXX',
                hintStyle: const TextStyle(color: LuxuryTheme.textMuted),
                filled: true,
                fillColor: LuxuryTheme.bgSurface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: LuxuryTheme.borderSubtle),
                ),
                enabledBorder: OutlineInputBorder(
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
                  backgroundColor: LuxuryTheme.accentGold,
                  foregroundColor: LuxuryTheme.bgVoid,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _pairEnemy,
                child: Text(
                  'LINK ENEMY',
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
