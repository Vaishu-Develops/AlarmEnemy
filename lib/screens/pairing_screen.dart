import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/luxury_theme.dart';

class PairingScreen extends StatefulWidget {
  const PairingScreen({super.key});

  @override
  State<PairingScreen> createState() => _PairingScreenState();
}

class _PairingScreenState extends State<PairingScreen> {
  final _codeController = TextEditingController(text: 'ENEMY-9041');
  final String _myCode = 'ENEMY-7492';
  bool _copied = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _copyCode() {
    HapticFeedback.selectionClick();
    Clipboard.setData(ClipboardData(text: _myCode));
    setState(() => _copied = true);
    Future.delayed(const Duration(milliseconds: 1400), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  void _linkEnemy() {
    HapticFeedback.mediumImpact();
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
                          'Enemy Pairing',
                          style: GoogleFonts.chakraPetch(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: LuxuryTheme.textPrimary,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'PRO SQUAD · UNLIMITED',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 10,
                            color: LuxuryTheme.accentCyan,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: LuxuryTheme.bgSurface,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: LuxuryTheme.borderSubtle),
                  ),
                  child: Text(
                    '3 / ∞ SLOTS',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 10,
                      color: LuxuryTheme.textMuted,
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
                // 1. Invite Code Plate
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: LuxuryTheme.bgSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: LuxuryTheme.borderSubtle),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'YOUR ENEMY INVITE CODE',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 10,
                          color: LuxuryTheme.accentCyan,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _myCode,
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: LuxuryTheme.textPrimary,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                    color: LuxuryTheme.borderSubtle),
                                foregroundColor: LuxuryTheme.textPrimary,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              onPressed: _copyCode,
                              icon: const Icon(Icons.copy,
                                  size: 16, color: LuxuryTheme.accentCyan),
                              label: Text(
                                _copied ? 'COPIED!' : 'COPY CODE',
                                style: GoogleFonts.jetBrainsMono(fontSize: 11),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                backgroundColor:
                                    LuxuryTheme.accentCyan.withValues(alpha: 0.12),
                                side: BorderSide(
                                  color: LuxuryTheme.accentCyan
                                      .withValues(alpha: 0.4),
                                ),
                                foregroundColor: LuxuryTheme.accentCyan,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              onPressed: _copyCode,
                              icon: const Icon(Icons.share, size: 16),
                              label: Text(
                                'WHATSAPP LINK',
                                style: GoogleFonts.jetBrainsMono(fontSize: 11),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 2. Link New Enemy
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Link New Enemy',
                      style: GoogleFonts.chakraPetch(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: LuxuryTheme.textPrimary,
                      ),
                    ),
                    Text(
                      '6-CHAR HANDSHAKE',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 10,
                        color: LuxuryTheme.textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: LuxuryTheme.bgSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: LuxuryTheme.borderSubtle),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _codeController,
                          textCapitalization: TextCapitalization.characters,
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: LuxuryTheme.textPrimary,
                          ),
                          decoration: const InputDecoration(
                            isDense: true,
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 8),
                          ),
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
                        onPressed: _linkEnemy,
                        child: Text(
                          'Link',
                          style: GoogleFonts.inter(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 3. Active Squad Telemetry
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Active Squad Telemetry',
                      style: GoogleFonts.chakraPetch(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: LuxuryTheme.textPrimary,
                      ),
                    ),
                    Text(
                      'LIVE PING',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 10,
                        color: LuxuryTheme.accentCyan,
                      ),
                    ),
                  ],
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
                      _SquadRow(
                        name: 'Rahul Sharma',
                        meta: '18MS · CAN ARM YOU',
                        action: 'SET 5:30',
                        metaColor: LuxuryTheme.accentCyan,
                      ),
                      Divider(color: LuxuryTheme.borderSubtle, height: 1),
                      _SquadRow(
                        name: 'Ananya Nair',
                        meta: '42MS · MUTUAL LOCK',
                        action: 'SET 8:15',
                        metaColor: LuxuryTheme.textMuted,
                      ),
                      Divider(color: LuxuryTheme.borderSubtle, height: 1),
                      _SquadRow(
                        name: 'Kabir Singh',
                        meta: 'SNITCHED 05:48 AM',
                        action: 'ROAST',
                        metaColor: LuxuryTheme.accentCrimson,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // 4. Hardware Lock Permissions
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Draw-Over-Lock-Screen',
                            style: GoogleFonts.chakraPetch(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: LuxuryTheme.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Android Exact Alarm + 100% Stream verified.',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: LuxuryTheme.textMuted,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: LuxuryTheme.accentCyan.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'ACTIVE',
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SquadRow extends StatelessWidget {
  const _SquadRow({
    required this.name,
    required this.meta,
    required this.action,
    required this.metaColor,
  });

  final String name;
  final String meta;
  final String action;
  final Color metaColor;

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
                meta,
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 10,
                  color: metaColor,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: LuxuryTheme.bgElevated,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: LuxuryTheme.borderSubtle),
            ),
            child: Text(
              action,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: LuxuryTheme.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
