import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_colors.dart';
import '../app_state.dart';
import '../profile_data.dart';
import '../widgets/animated_button.dart';

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _ctrl.forward();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppState>().challengeBadge = false;
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final profile = state.profile ?? 'Analyst';
    final pData = profileDataMap[profile]!;
    final data = getChallenges(profile);
    final challenges = data['challenges'] as List;
    final color = data['color'] as Color;
    final lightColor = data['lightColor'] as Color;
    final xpPct = (state.earnedXP / 60).clamp(0.0, 1.0);

    return SafeArea(
      child: FadeTransition(
        opacity: _fade,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(child: Text('Challenges', style: GoogleFonts.spaceGrotesk(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimary))),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: pData.lightColor, borderRadius: BorderRadius.circular(100)),
                    child: Text('${pData.emoji} $profile', style: GoogleFonts.spaceGrotesk(fontSize: 13, fontWeight: FontWeight.w700, color: pData.color)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (state.allChallengesDone)
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 500),
                  builder: (context, v, child) => Transform.scale(scale: 0.9 + 0.1 * v, child: Opacity(opacity: v, child: child)),
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(color: AppColors.lime, borderRadius: BorderRadius.circular(18)),
                    child: Row(
                      children: [
                        const Icon(Icons.celebration_rounded, color: AppColors.black, size: 24),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('All done!', style: GoogleFonts.spaceGrotesk(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.black)),
                              Text('Come back tomorrow for new challenges.', style: GoogleFonts.spaceGrotesk(fontSize: 12, color: AppColors.black.withAlpha(180))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              // XP card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(22)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(color: AppColors.amber.withAlpha(25), borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.local_fire_department_rounded, color: AppColors.amber, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('7 day streak', style: GoogleFonts.spaceGrotesk(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.white)),
                            Text('Keep it going!', style: GoogleFonts.spaceGrotesk(fontSize: 12, color: AppColors.white.withAlpha(120))),
                          ],
                        ),
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('${state.earnedXP}', style: GoogleFonts.spaceGrotesk(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.lime)),
                            Text('/ 60 XP', style: GoogleFonts.spaceGrotesk(fontSize: 11, color: AppColors.white.withAlpha(120))),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Stack(
                      children: [
                        Container(height: 10, decoration: BoxDecoration(color: AppColors.white.withAlpha(20), borderRadius: BorderRadius.circular(5))),
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: xpPct),
                          duration: const Duration(milliseconds: 1000),
                          curve: Curves.easeOutCubic,
                          builder: (context, v, child) => FractionallySizedBox(
                            widthFactor: v,
                            child: Container(height: 10, decoration: BoxDecoration(color: AppColors.lime, borderRadius: BorderRadius.circular(5))),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ...List.generate(challenges.length, (i) {
                final c = challenges[i] as Map<String, dynamic>;
                final total = c['total'] as int;
                final progress = state.challengeProgress[i];
                final done = progress >= total;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _ChallengeCard(index: i, title: c['title'] as String, desc: c['desc'] as String, total: total, xp: c['xp'] as int, color: color, lightColor: lightColor, progress: progress, done: done),
                );
              }),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final int index;
  final String title;
  final String desc;
  final int total;
  final int xp;
  final Color color;
  final Color lightColor;
  final int progress;
  final bool done;

  const _ChallengeCard({required this.index, required this.title, required this.desc, required this.total, required this.xp, required this.color, required this.lightColor, required this.progress, required this.done});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: done ? AppColors.black : AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: done ? AppColors.lime.withAlpha(30) : AppColors.cardShadow, blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 42, height: 42,
                decoration: BoxDecoration(color: done ? AppColors.lime : lightColor, borderRadius: BorderRadius.circular(13)),
                child: Icon(done ? Icons.check_rounded : Icons.bolt_rounded, color: done ? AppColors.black : color, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(title, style: GoogleFonts.spaceGrotesk(fontSize: 15, fontWeight: FontWeight.w700, color: done ? AppColors.white : AppColors.textPrimary))),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: done ? AppColors.lime : AppColors.black, borderRadius: BorderRadius.circular(100)),
                child: Text('+$xp XP', style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: done ? AppColors.black : AppColors.lime)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(desc, style: GoogleFonts.spaceGrotesk(fontSize: 13, color: done ? AppColors.white.withAlpha(160) : AppColors.textSecondary)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(height: 7, decoration: BoxDecoration(color: done ? AppColors.white.withAlpha(20) : AppColors.border, borderRadius: BorderRadius.circular(4))),
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: (progress / total).clamp(0.0, 1.0)),
                          duration: const Duration(milliseconds: 800),
                          curve: Curves.easeOutCubic,
                          builder: (context, v, child) => FractionallySizedBox(
                            widthFactor: v,
                            child: Container(height: 7, decoration: BoxDecoration(color: done ? AppColors.lime : color, borderRadius: BorderRadius.circular(4))),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text('$progress / $total completed', style: GoogleFonts.spaceGrotesk(fontSize: 11, color: done ? AppColors.white.withAlpha(120) : AppColors.textMuted, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              if (!done) ...[
                const SizedBox(width: 14),
                AnimatedButton(
                  onTap: () => context.read<AppState>().incrementChallenge(index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                    decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(12)),
                    child: Text('+ Log', style: GoogleFonts.spaceGrotesk(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.lime)),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
