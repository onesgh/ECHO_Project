import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_colors.dart';
import '../app_state.dart';
import '../profile_data.dart';
import '../widgets/animated_button.dart';
import 'quiz_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsOn = true;

  void _showSnack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600, color: AppColors.white)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    ));
  }

  void _showAbout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('About Echo', style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w800)),
        content: Text(
          'Echo is a theme park sustainability companion that sends personalized eco-action nudges based on your personality type and where you are in the park.\n\nBuilt to make green choices feel natural — not forced.',
          style: GoogleFonts.spaceGrotesk(fontSize: 14, height: 1.6, color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Got it', style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w700, color: AppColors.green)),
          ),
        ],
      ),
    );
  }

  void _showBadgeDetail(String title, String desc) {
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
            Text(title, style: GoogleFonts.spaceGrotesk(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            Text(desc, style: GoogleFonts.spaceGrotesk(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(color: AppColors.lightGreen, borderRadius: BorderRadius.circular(14)),
              child: Text('Badge earned!', textAlign: TextAlign.center,
                  style: GoogleFonts.spaceGrotesk(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.green)),
            ),
            const SizedBox(height: 8),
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

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 24),
            // Profile hero
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 56, height: 56,
                        decoration: BoxDecoration(color: pData.lightColor, shape: BoxShape.circle),
                        child: Center(child: Text(pData.emoji, style: const TextStyle(fontSize: 28))),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('The $profile', style: GoogleFonts.spaceGrotesk(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.white, height: 1)),
                            const SizedBox(height: 4),
                            Text(pData.description, style: GoogleFonts.spaceGrotesk(fontSize: 13, color: AppColors.white.withAlpha(160), height: 1.4)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      _HeroStat(value: '7', label: 'Visits'),
                      Container(width: 1, height: 36, color: AppColors.white.withAlpha(30)),
                      _HeroStat(value: '9.4 kg', label: 'CO₂ saved'),
                      Container(width: 1, height: 36, color: AppColors.white.withAlpha(30)),
                      _HeroStat(value: '12', label: 'Challenges'),
                      Container(width: 1, height: 36, color: AppColors.white.withAlpha(30)),
                      _HeroStat(value: '#12', label: 'Park rank'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Badges
            Row(
              children: [
                Expanded(child: Text('Badges', style: GoogleFonts.spaceGrotesk(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textPrimary))),
                Text('4 earned', style: GoogleFonts.spaceGrotesk(fontSize: 13, color: AppColors.green, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.9,
              children: [
                _BadgeCard(icon: Icons.eco_rounded, color: AppColors.green, lightColor: AppColors.lightGreen, title: 'First Echo', subtitle: 'Completed the quiz',
                    onTap: () => _showBadgeDetail('First Echo', 'You completed the 30-second personality quiz and got your first personalized nudge!')),
                _BadgeCard(icon: Icons.local_fire_department_rounded, color: AppColors.amber, lightColor: AppColors.lightAmber, title: '7-Day Streak', subtitle: '7 visits in a row',
                    onTap: () => _showBadgeDetail('7-Day Streak', 'You visited the park and logged eco actions 7 days in a row. Incredible dedication!')),
                _BadgeCard(icon: Icons.recycling_rounded, color: AppColors.green, lightColor: AppColors.lightGreen, title: 'Recycler', subtitle: 'Logged 10 nudges',
                    onTap: () => _showBadgeDetail('Recycler', 'You\'ve logged 10 eco nudges across your visits. Every action echoes!')),
                _BadgeCard(icon: Icons.emoji_events_rounded, color: AppColors.amber, lightColor: AppColors.lightAmber, title: 'Top 20%', subtitle: 'Ranked in top visitors',
                    onTap: () => _showBadgeDetail('Top 20%', 'You\'ve ranked in the top 20% of eco-conscious park visitors. You\'re an inspiration!')),
                _BadgeCard(icon: Icons.water_drop_outlined, color: AppColors.blue, lightColor: AppColors.lightBlue, title: 'Hydrated', subtitle: 'Used 5 refill stations',
                    onTap: () => _showBadgeDetail('Hydrated', 'You used refill stations 5 times, saving 5 plastic bottles from landfill.')),
                _BadgeCard(icon: Icons.group_rounded, color: AppColors.purple, lightColor: AppColors.lightPurple, title: 'Influencer', subtitle: 'Shared 3 nudges',
                    onTap: () => _showBadgeDetail('Influencer', 'You shared eco nudges with others 3 times, spreading the sustainability message!')),
              ],
            ),
            const SizedBox(height: 20),
            // Settings
            Text('Settings', style: GoogleFonts.spaceGrotesk(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
              ),
              child: Column(
                children: [
                  AnimatedButton(
                    onTap: () {
                      state.resetQuiz();
                      Navigator.of(context).pushAndRemoveUntil(
                        PageRouteBuilder(
                          pageBuilder: (ctx, a1, a2) => const QuizScreen(),
                          transitionsBuilder: (ctx, anim, a2, child) => FadeTransition(opacity: anim, child: child),
                          transitionDuration: const Duration(milliseconds: 300),
                        ),
                        (route) => false,
                      );
                    },
                    child: _SettingsRow(icon: Icons.psychology_rounded, label: 'Retake personality quiz', color: AppColors.green, trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 20), showDivider: true),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() => _notificationsOn = !_notificationsOn);
                      _showSnack(_notificationsOn ? 'Nudge notifications turned on' : 'Nudge notifications turned off', _notificationsOn ? AppColors.green : AppColors.textMuted);
                    },
                    child: _SettingsRow(
                      icon: Icons.notifications_rounded,
                      label: 'Nudge notifications',
                      color: AppColors.blue,
                      trailing: Switch(value: _notificationsOn, onChanged: (v) { setState(() => _notificationsOn = v); }, activeThumbColor: AppColors.green, materialTapTargetSize: MaterialTapTargetSize.shrinkWrap),
                      showDivider: true,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _showSnack('Zone reminders: Coming soon!', AppColors.purple),
                    child: _SettingsRow(icon: Icons.location_on_rounded, label: 'Zone reminders', color: AppColors.purple, trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 20), showDivider: true),
                  ),
                  GestureDetector(
                    onTap: () => _showSnack('Share Echo with friends!', AppColors.blue),
                    child: _SettingsRow(icon: Icons.share_rounded, label: 'Share Echo with friends', color: AppColors.blue, trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 20), showDivider: true),
                  ),
                  GestureDetector(
                    onTap: _showAbout,
                    child: _SettingsRow(icon: Icons.info_outline_rounded, label: 'About Echo', color: AppColors.textMuted, trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 20), showDivider: false),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
          ],
        ),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String value;
  final String label;
  const _HeroStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          children: [
            Text(value, style: GoogleFonts.spaceGrotesk(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.lime)),
            Text(label, style: GoogleFonts.spaceGrotesk(fontSize: 10, color: AppColors.white.withAlpha(120))),
          ],
        ),
      ),
    );
  }
}

class _BadgeCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color lightColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _BadgeCard({required this.icon, required this.color, required this.lightColor, required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AnimatedButton(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
        ),
        child: Row(
          children: [
            Container(width: 36, height: 36, decoration: BoxDecoration(color: lightColor, borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: color, size: 18)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(title, style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textPrimary), maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(subtitle, style: GoogleFonts.spaceGrotesk(fontSize: 10, color: AppColors.textMuted), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Widget trailing;
  final bool showDivider;

  const _SettingsRow({required this.icon, required this.label, required this.color, required this.trailing, required this.showDivider});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
          child: Row(
            children: [
              Container(
                width: 36, height: 36,
                decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: color, size: 18),
              ),
              const SizedBox(width: 14),
              Expanded(child: Text(label, style: GoogleFonts.spaceGrotesk(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary))),
              trailing,
            ],
          ),
        ),
        if (showDivider) Divider(height: 1, thickness: 1, color: AppColors.border.withAlpha(150), indent: 18, endIndent: 18),
      ],
    );
  }
}
