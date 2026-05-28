import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_colors.dart';
import '../app_state.dart';
import '../profile_data.dart';
import '../widgets/animated_button.dart';

class NudgeDetailScreen extends StatelessWidget {
  const NudgeDetailScreen({super.key});

  String _whyText(String profile) {
    switch (profile) {
      case 'Competitor': return 'You ranked above 78% of visitors today. Logging this nudge keeps your streak and pushes your eco-score higher.';
      case 'Empath': return 'Every gram of waste avoided protects a small piece of ocean ecosystem. Your 340g = 1.7 cups less plastic in landfill.';
      case 'Analyst': return 'Your waste is 340g below the visitor average of 1.2kg. Cumulative: 0.34kg avoided. You\'re at the 78th percentile.';
      case 'Follower': return '78% of eco-aware visitors at this zone took the same action. Logging this puts you solidly with the majority.';
      default: return 'Every action you take echoes beyond this moment.';
    }
  }

  void _showSnack(BuildContext context, String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600, color: AppColors.white)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    ));
  }

  void _showShare(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.all(28),
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Share your impact', style: GoogleFonts.spaceGrotesk(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            Text('Let others know about your eco action today', style: GoogleFonts.spaceGrotesk(fontSize: 14, color: AppColors.textSecondary)),
            const SizedBox(height: 24),
            Row(
              children: [
                _ShareOption(icon: Icons.message_rounded, label: 'Messages', color: AppColors.green),
                const SizedBox(width: 12),
                _ShareOption(icon: Icons.camera_alt_rounded, label: 'Instagram', color: AppColors.purple),
                const SizedBox(width: 12),
                _ShareOption(icon: Icons.copy_rounded, label: 'Copy link', color: AppColors.blue),
                const SizedBox(width: 12),
                _ShareOption(icon: Icons.more_horiz_rounded, label: 'More', color: AppColors.textMuted),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final profile = state.profile ?? 'Analyst';
    final pData = profileDataMap[profile]!;
    final logged = state.nudgeLogged;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12),
                          boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))]),
                      child: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary, size: 20),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(color: pData.lightColor, borderRadius: BorderRadius.circular(100)),
                    child: Text('${pData.emoji} ${state.zone}', style: GoogleFonts.spaceGrotesk(fontSize: 13, fontWeight: FontWeight.w700, color: pData.color)),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: AppColors.lime, borderRadius: BorderRadius.circular(100)),
                child: Text('Live · For your $profile profile', style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.black)),
              ),
              const SizedBox(height: 16),
              Text(
                'You generated 340g less waste than average.',
                style: GoogleFonts.spaceGrotesk(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimary, height: 1.2),
              ),
              const SizedBox(height: 10),
              Text(
                '−340g vs. visitor avg. = 1.7 disposable cups. Cumulative: 0.34 kg avoided today.',
                style: GoogleFonts.spaceGrotesk(fontSize: 15, color: AppColors.textSecondary, height: 1.5),
              ),
              const SizedBox(height: 24),
              // Impact card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(20)),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('IF YOU ACT NOW', style: GoogleFonts.spaceGrotesk(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.white.withAlpha(120), letterSpacing: 1.2)),
                          const SizedBox(height: 6),
                          Text('-340g', style: GoogleFonts.spaceGrotesk(fontSize: 36, fontWeight: FontWeight.w800, color: AppColors.lime, height: 1)),
                          Text('waste avoided', style: GoogleFonts.spaceGrotesk(fontSize: 13, color: AppColors.white.withAlpha(160))),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(color: AppColors.lime.withAlpha(25), borderRadius: BorderRadius.circular(8)),
                                child: Text('+10 XP', style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.lime)),
                              ),
                              const SizedBox(width: 8),
                              Text('on log', style: GoogleFonts.spaceGrotesk(fontSize: 12, color: AppColors.white.withAlpha(100))),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 72, height: 72,
                      child: CustomPaint(
                        painter: _RingPainter(progress: 0.78),
                        child: Center(child: Text('78%', style: GoogleFonts.spaceGrotesk(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.lime))),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Why card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: AppColors.lightAmber, borderRadius: BorderRadius.circular(6)),
                      child: Text('WHY WE SENT THIS', style: GoogleFonts.spaceGrotesk(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.amber, letterSpacing: 1)),
                    ),
                    const SizedBox(height: 10),
                    Text(_whyText(profile), style: GoogleFonts.spaceGrotesk(fontSize: 14, color: AppColors.textPrimary, height: 1.6)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Related actions
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Related eco actions', style: GoogleFonts.spaceGrotesk(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                    const SizedBox(height: 12),
                    _RelatedAction(icon: Icons.water_drop_outlined, text: 'Refill your bottle at the station nearby', color: AppColors.blue),
                    const SizedBox(height: 8),
                    _RelatedAction(icon: Icons.recycling_rounded, text: 'Sort your waste at the eco-station', color: AppColors.green),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              AnimatedButton(
                onTap: logged ? null : () {
                  state.setNudgeLogged(true);
                  Future.delayed(const Duration(milliseconds: 600), () {
                    if (context.mounted) Navigator.of(context).pop();
                  });
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: logged ? AppColors.border : AppColors.lime,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (logged) const Icon(Icons.check_circle_rounded, color: AppColors.textMuted, size: 20),
                      if (logged) const SizedBox(width: 8),
                      Text(
                        logged ? 'Already logged ✓' : 'Nice. Logged. +10 XP',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.spaceGrotesk(fontSize: 17, fontWeight: FontWeight.w700, color: logged ? AppColors.textMuted : AppColors.black),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      _showSnack(context, 'Snoozed for 10 minutes', AppColors.textMuted);
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12),
                          boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 6, offset: Offset(0, 2))]),
                      child: Text('Snooze 10 min', style: GoogleFonts.spaceGrotesk(fontSize: 14, color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () => _showShare(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12),
                          boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 6, offset: Offset(0, 2))]),
                      child: Row(
                        children: [
                          const Icon(Icons.share_rounded, size: 16, color: AppColors.textSecondary),
                          const SizedBox(width: 6),
                          Text('Share', style: GoogleFonts.spaceGrotesk(fontSize: 14, color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}

class _RelatedAction extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _RelatedAction({required this.icon, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32, height: 32,
          decoration: BoxDecoration(color: color.withAlpha(20), borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: GoogleFonts.spaceGrotesk(fontSize: 13, color: AppColors.textSecondary))),
      ],
    );
  }
}

class _ShareOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _ShareOption({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Column(
          children: [
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(color: color.withAlpha(15), borderRadius: BorderRadius.circular(16)),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 6),
            Text(label, style: GoogleFonts.spaceGrotesk(fontSize: 11, color: AppColors.textMuted, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  const _RingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radius = (size.width - 12) / 2;
    final rect = Rect.fromCircle(center: Offset(cx, cy), radius: radius);
    final bgPaint = Paint()..color = AppColors.white.withAlpha(30)..style = PaintingStyle.stroke..strokeWidth = 7..strokeCap = StrokeCap.round;
    final fgPaint = Paint()..color = AppColors.lime..style = PaintingStyle.stroke..strokeWidth = 7..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, -1.5708, 6.2832, false, bgPaint);
    canvas.drawArc(rect, -1.5708, 6.2832 * progress, false, fgPaint);
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}
