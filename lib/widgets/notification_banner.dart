import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_colors.dart';
import '../app_state.dart';
import '../profile_data.dart';
import '../screens/nudge_detail_screen.dart';

class NotificationBanner extends StatefulWidget {
  const NotificationBanner({super.key});

  @override
  State<NotificationBanner> createState() => _NotificationBannerState();
}

class _NotificationBannerState extends State<NotificationBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<Offset> _slide;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _slide = Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _ctrl.forward();
    Future.delayed(const Duration(seconds: 6), _dismiss);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _dismiss() async {
    if (!mounted) return;
    await _ctrl.reverse();
    if (mounted) context.read<AppState>().dismissNotification();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final profile = state.profile ?? 'Analyst';
    final pData = profileDataMap[profile]!;
    final nudge = getNudgeMessage(profile, state.zone);

    return SlideTransition(
      position: _slide,
      child: FadeTransition(
        opacity: _fade,
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          decoration: BoxDecoration(
            color: AppColors.black,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black.withAlpha(80), blurRadius: 24, offset: const Offset(0, 8)),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                _dismiss();
                Navigator.of(context).push(PageRouteBuilder(
                  pageBuilder: (ctx, a1, a2) => const NudgeDetailScreen(),
                  transitionsBuilder: (ctx, anim, a2, child) => FadeTransition(opacity: anim, child: child),
                  transitionDuration: const Duration(milliseconds: 250),
                ));
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(color: AppColors.lime, borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.eco_rounded, color: AppColors.black, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text('Echo · ${state.zone}',
                                  style: GoogleFonts.spaceGrotesk(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.lime, letterSpacing: 0.5)),
                              const Spacer(),
                              Text('now', style: GoogleFonts.spaceGrotesk(fontSize: 11, color: AppColors.white.withAlpha(100))),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(nudge,
                              style: GoogleFonts.spaceGrotesk(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.white, height: 1.3),
                              maxLines: 2),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Text(pData.emoji, style: const TextStyle(fontSize: 12)),
                              const SizedBox(width: 4),
                              Text('For your $profile profile',
                                  style: GoogleFonts.spaceGrotesk(fontSize: 11, color: AppColors.white.withAlpha(140))),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: _dismiss,
                      child: Container(
                        width: 28, height: 28,
                        decoration: BoxDecoration(color: AppColors.white.withAlpha(20), shape: BoxShape.circle),
                        child: Icon(Icons.close, color: AppColors.white.withAlpha(180), size: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
