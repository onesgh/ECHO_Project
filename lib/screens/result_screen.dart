import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_colors.dart';
import '../app_state.dart';
import '../profile_data.dart';
import '../widgets/animated_button.dart';
import 'main_screen.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> with TickerProviderStateMixin {
  late AnimationController _emojiCtrl;
  late AnimationController _textCtrl;
  late Animation<double> _emojiScale;
  late Animation<double> _emojiFade;
  late Animation<double> _textFade;
  late Animation<Offset> _textSlide;

  @override
  void initState() {
    super.initState();
    _emojiCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _textCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _emojiScale = Tween<double>(begin: 0.4, end: 1.0)
        .animate(CurvedAnimation(parent: _emojiCtrl, curve: Curves.easeOutBack));
    _emojiFade = CurvedAnimation(parent: _emojiCtrl, curve: Curves.easeIn);
    _textFade = CurvedAnimation(parent: _textCtrl, curve: Curves.easeOut);
    _textSlide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(CurvedAnimation(parent: _textCtrl, curve: Curves.easeOutCubic));
    _emojiCtrl.forward().then((_) => _textCtrl.forward());
  }

  @override
  void dispose() {
    _emojiCtrl.dispose();
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final profile = state.profile ?? 'Analyst';
    final data = profileDataMap[profile]!;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F5EF),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 36),
            FadeTransition(
              opacity: _emojiFade,
              child: Text('YOUR PROFILE',
                  style: GoogleFonts.spaceGrotesk(
                      fontSize: 12, fontWeight: FontWeight.w700, color: data.color, letterSpacing: 1.8)),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ScaleTransition(
                      scale: _emojiScale,
                      child: FadeTransition(
                        opacity: _emojiFade,
                        child: Container(
                          width: 140, height: 140,
                          decoration: BoxDecoration(color: data.lightColor, shape: BoxShape.circle),
                          child: Center(child: Text(data.emoji, style: const TextStyle(fontSize: 72))),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    SlideTransition(
                      position: _textSlide,
                      child: FadeTransition(
                        opacity: _textFade,
                        child: Column(
                          children: [
                            Text('The $profile',
                                style: GoogleFonts.spaceGrotesk(
                                    fontSize: 38, fontWeight: FontWeight.w800, color: AppColors.black, height: 1)),
                            const SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 40),
                              child: Text(data.description,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.spaceGrotesk(fontSize: 15, color: data.color, height: 1.45)),
                            ),
                            const SizedBox(height: 24),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(color: data.lightColor, borderRadius: BorderRadius.circular(100)),
                              child: Text('Nudges built for how you think',
                                  style: GoogleFonts.spaceGrotesk(fontSize: 13, fontWeight: FontWeight.w700, color: data.color)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SlideTransition(
              position: _textSlide,
              child: FadeTransition(
                opacity: _textFade,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      AnimatedButton(
                        onTap: () => Navigator.of(context).pushReplacement(
                          PageRouteBuilder(
                            pageBuilder: (ctx, a1, a2) => const MainScreen(),
                            transitionsBuilder: (ctx, anim, a2, child) => FadeTransition(opacity: anim, child: child),
                            transitionDuration: const Duration(milliseconds: 350),
                          ),
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          decoration: BoxDecoration(color: data.color, borderRadius: BorderRadius.circular(100)),
                          child: Text('Continue',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.spaceGrotesk(fontSize: 17, fontWeight: FontWeight.w800, color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text('Your first nudge is ready',
                          style: GoogleFonts.spaceGrotesk(fontSize: 13, color: AppColors.textMuted)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
