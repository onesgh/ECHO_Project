import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_colors.dart';
import '../app_state.dart';
import '../widgets/notification_banner.dart';
import 'home_screen.dart';
import 'impact_screen.dart';
import 'challenges_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin {
  int _index = 0;
  late AnimationController _ctrl;
  late Animation<double> _fade;
  Timer? _notifTimer;

  final _screens = const [HomeScreen(), ImpactScreen(), ChallengesScreen(), ProfileScreen()];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _ctrl.forward();
    _notifTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) context.read<AppState>().triggerNotification();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _notifTimer?.cancel();
    super.dispose();
  }

  void _onTab(int i) {
    if (i == _index) return;
    _ctrl.reverse().then((_) {
      setState(() => _index = i);
      _ctrl.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          FadeTransition(opacity: _fade, child: _screens[_index]),
          if (state.showNotification)
            Positioned(
              top: 0, left: 0, right: 0,
              child: SafeArea(child: const NotificationBanner()),
            ),
        ],
      ),
      bottomNavigationBar: _BottomNav(index: _index, onTap: _onTab, hasBadge: state.challengeBadge),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  final bool hasBadge;

  const _BottomNav({required this.index, required this.onTap, required this.hasBadge});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              _NavItem(icon: Icons.home_rounded, label: 'Home', selected: index == 0, onTap: () => onTap(0)),
              _NavItem(icon: Icons.bar_chart_rounded, label: 'Impact', selected: index == 1, onTap: () => onTap(1)),
              _NavItem(icon: Icons.bolt_rounded, label: 'Challenges', selected: index == 2, onTap: () => onTap(2), badge: hasBadge),
              _NavItem(icon: Icons.person_rounded, label: 'Profile', selected: index == 3, onTap: () => onTap(3)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool badge;

  const _NavItem({required this.icon, required this.label, required this.selected, required this.onTap, this.badge = false});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 44, height: 32,
                  decoration: BoxDecoration(
                    color: selected ? AppColors.lime : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: selected ? AppColors.black : AppColors.textMuted, size: 22),
                ),
                if (badge)
                  Positioned(
                    top: -2, right: -2,
                    child: Container(
                      width: 10, height: 10,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 2),
            Text(label,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 10,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? AppColors.black : AppColors.textMuted,
                )),
          ],
        ),
      ),
    );
  }
}
