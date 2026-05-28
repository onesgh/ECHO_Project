import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_colors.dart';
import '../app_state.dart';
import '../profile_data.dart';
import '../widgets/animated_button.dart';
import 'zone_selector_screen.dart';
import 'nudge_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _counterCtrl;
  late Animation<double> _counterAnim;

  @override
  void initState() {
    super.initState();
    _counterCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
    _counterAnim = CurvedAnimation(parent: _counterCtrl, curve: Curves.easeOutCubic);
    _counterCtrl.forward();
  }

  @override
  void dispose() {
    _counterCtrl.dispose();
    super.dispose();
  }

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

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final profile = state.profile ?? 'Analyst';
    final pData = profileDataMap[profile]!;
    final nudge = getNudgeMessage(profile, state.zone);
    final barHeights = [0.38, 0.22, 0.52, 0.42, 0.62, 0.78, 1.0];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Header
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Good day! ${pData.emoji}', style: GoogleFonts.spaceGrotesk(fontSize: 13, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
                    Text('Your Echo', style: GoogleFonts.spaceGrotesk(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                  ],
                ),
                const Spacer(),
                AnimatedButton(
                  onTap: () => Navigator.of(context).push(PageRouteBuilder(
                    pageBuilder: (ctx, a1, a2) => const ZoneSelectorScreen(),
                    transitionsBuilder: (ctx, anim, a2, child) => SlideTransition(
                      position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
                          .animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
                      child: child,
                    ),
                    transitionDuration: const Duration(milliseconds: 300),
                  )),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(100),
                      boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.location_on_rounded, size: 14, color: AppColors.green),
                        const SizedBox(width: 5),
                        Text(state.zone, style: GoogleFonts.spaceGrotesk(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                        const SizedBox(width: 4),
                        const Icon(Icons.keyboard_arrow_down_rounded, size: 15, color: AppColors.textMuted),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Hero CO2 card with animated counter
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(28)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: AppColors.lime.withAlpha(30), borderRadius: BorderRadius.circular(100)),
                        child: Row(
                          children: [
                            Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.lime, shape: BoxShape.circle)),
                            const SizedBox(width: 5),
                            Text('TODAY\'S IMPACT', style: GoogleFonts.spaceGrotesk(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.lime, letterSpacing: 1)),
                          ],
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => _showSnack('Impact details coming soon!', AppColors.green),
                        child: Text('Details →', style: GoogleFonts.spaceGrotesk(fontSize: 12, color: AppColors.lime.withAlpha(180), fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  AnimatedBuilder(
                    animation: _counterAnim,
                    builder: (context, child) {
                      final value = (1.42 * _counterAnim.value);
                      return Text('${value.toStringAsFixed(2)} kg',
                          style: GoogleFonts.spaceGrotesk(fontSize: 52, fontWeight: FontWeight.w800, color: AppColors.lime, height: 1));
                    },
                  ),
                  Text('CO₂ saved today', style: GoogleFonts.spaceGrotesk(fontSize: 15, color: AppColors.white.withAlpha(160))),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 58,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List.generate(7, (i) {
                        final isLast = i == 6;
                        final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(right: i < 6 ? 5 : 0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                AnimatedBuilder(
                                  animation: _counterAnim,
                                  builder: (context, child) => Container(
                                    height: 35 * barHeights[i] * _counterAnim.value,
                                    decoration: BoxDecoration(
                                      color: isLast ? AppColors.lime : AppColors.white.withAlpha(35),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(days[i],
                                    style: GoogleFonts.spaceGrotesk(
                                        fontSize: 10,
                                        color: isLast ? AppColors.lime : AppColors.white.withAlpha(80),
                                        fontWeight: isLast ? FontWeight.w700 : FontWeight.w400)),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Nudge card
            AnimatedButton(
              onTap: () => Navigator.of(context).push(PageRouteBuilder(
                pageBuilder: (ctx, a1, a2) => const NudgeDetailScreen(),
                transitionsBuilder: (ctx, anim, a2, child) => FadeTransition(opacity: anim, child: child),
                transitionDuration: const Duration(milliseconds: 250),
              )),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: AppColors.lightBlue, borderRadius: BorderRadius.circular(20)),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(color: AppColors.blue.withAlpha(25), borderRadius: BorderRadius.circular(6)),
                                child: Text('NEW NUDGE', style: GoogleFonts.spaceGrotesk(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.blue, letterSpacing: 0.8)),
                              ),
                              const SizedBox(width: 6),
                              Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.blue, shape: BoxShape.circle)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(nudge, style: GoogleFonts.spaceGrotesk(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary, height: 1.35)),
                          const SizedBox(height: 6),
                          Text('Tap to view details →', style: GoogleFonts.spaceGrotesk(fontSize: 12, color: AppColors.blue, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(color: AppColors.blue, borderRadius: BorderRadius.circular(14)),
                      child: const Icon(Icons.arrow_forward_rounded, color: AppColors.white, size: 22),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Quick actions
            Text('Quick Actions', style: GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            Row(
              children: [
                _QuickAction(icon: Icons.delete_outline_rounded, label: 'Log Waste', color: AppColors.green, lightColor: AppColors.lightGreen,
                    onTap: () => _showSnack('✓ 340g waste avoided logged!', AppColors.green)),
                const SizedBox(width: 10),
                _QuickAction(icon: Icons.water_drop_outlined, label: 'Log Water', color: AppColors.blue, lightColor: AppColors.lightBlue,
                    onTap: () => _showSnack('✓ Water refill logged!', AppColors.blue)),
                const SizedBox(width: 10),
                _QuickAction(icon: Icons.directions_walk_rounded, label: 'Eco Lane', color: AppColors.purple, lightColor: AppColors.lightPurple,
                    onTap: () => _showSnack('✓ Eco lane choice logged!', AppColors.purple)),
              ],
            ),
            const SizedBox(height: 20),
            // Stats
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.45,
              children: [
                _StatCard(label: 'Waste avoided', value: '340 g', icon: Icons.delete_outline_rounded, color: AppColors.green, lightColor: AppColors.lightGreen, suffix: '↓ less than avg',
                    onTap: () => _showSnack('You avoided 340g of waste today', AppColors.green)),
                _StatCard(label: 'Water saved', value: '2.1 L', icon: Icons.water_drop_outlined, color: AppColors.blue, lightColor: AppColors.lightBlue, suffix: 'refill stations',
                    onTap: () => _showSnack('2.1L saved via refill stations', AppColors.blue)),
                _StatCard(label: 'Streak', value: '7 days', icon: Icons.local_fire_department_rounded, color: AppColors.amber, lightColor: AppColors.lightAmber, suffix: 'keep it up!',
                    onTap: () => _showSnack('7-day streak! Amazing!', AppColors.amber)),
                _StatCard(label: 'Park rank', value: '#12', icon: Icons.emoji_events_rounded, color: AppColors.purple, lightColor: AppColors.lightPurple, suffix: 'top 15%',
                    onTap: () => _showSnack('You\'re ranked #12 in the park today!', AppColors.purple)),
              ],
            ),
            const SizedBox(height: 20),
            // Recent nudges
            Row(
              children: [
                Expanded(child: Text('Recent Nudges', style: GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary))),
                GestureDetector(
                  onTap: () => _showSnack('All nudges history coming soon', AppColors.blue),
                  child: Text('See all', style: GoogleFonts.spaceGrotesk(fontSize: 14, color: AppColors.blue, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _NudgeHistoryCard(title: 'Skip the plastic straw', zone: 'Food Court', time: '2h ago', done: true,
                onTap: () => Navigator.of(context).push(PageRouteBuilder(
                  pageBuilder: (ctx, a1, a2) => const NudgeDetailScreen(),
                  transitionsBuilder: (ctx, anim, a2, child) => FadeTransition(opacity: anim, child: child),
                  transitionDuration: const Duration(milliseconds: 250),
                ))),
            const SizedBox(height: 10),
            _NudgeHistoryCard(title: 'Take the eco-lane exit', zone: 'Ride Queue', time: 'Yesterday', done: false,
                onTap: () => Navigator.of(context).push(PageRouteBuilder(
                  pageBuilder: (ctx, a1, a2) => const NudgeDetailScreen(),
                  transitionsBuilder: (ctx, anim, a2, child) => FadeTransition(opacity: anim, child: child),
                  transitionDuration: const Duration(milliseconds: 250),
                ))),
            const SizedBox(height: 10),
            _NudgeHistoryCard(title: 'Use the compost bin nearby', zone: 'Gift Shops', time: '2 days ago', done: true,
                onTap: () => Navigator.of(context).push(PageRouteBuilder(
                  pageBuilder: (ctx, a1, a2) => const NudgeDetailScreen(),
                  transitionsBuilder: (ctx, anim, a2, child) => FadeTransition(opacity: anim, child: child),
                  transitionDuration: const Duration(milliseconds: 250),
                ))),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color lightColor;
  final VoidCallback onTap;

  const _QuickAction({required this.icon, required this.label, required this.color, required this.lightColor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AnimatedButton(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
          ),
          child: Column(
            children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(color: lightColor, borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: color, size: 18),
              ),
              const SizedBox(height: 8),
              Text(label, style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textPrimary), textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

class _NudgeHistoryCard extends StatelessWidget {
  final String title;
  final String zone;
  final String time;
  final bool done;
  final VoidCallback onTap;

  const _NudgeHistoryCard({required this.title, required this.zone, required this.time, required this.done, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AnimatedButton(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
        ),
        child: Row(
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: done ? AppColors.lightGreen : AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(done ? Icons.check_circle_rounded : Icons.bolt_rounded,
                  color: done ? AppColors.green : AppColors.textMuted, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.spaceGrotesk(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                  Text('$zone · $time', style: GoogleFonts.spaceGrotesk(fontSize: 12, color: AppColors.textMuted)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 20),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color lightColor;
  final String suffix;
  final VoidCallback onTap;

  const _StatCard({required this.label, required this.value, required this.icon, required this.color, required this.lightColor, required this.suffix, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AnimatedButton(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 10, offset: Offset(0, 3))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(width: 30, height: 30, decoration: BoxDecoration(color: lightColor, borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: color, size: 15)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: GoogleFonts.spaceGrotesk(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                Text(label, style: GoogleFonts.spaceGrotesk(fontSize: 10, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
                Text(suffix, style: GoogleFonts.spaceGrotesk(fontSize: 10, color: color, fontWeight: FontWeight.w600)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
