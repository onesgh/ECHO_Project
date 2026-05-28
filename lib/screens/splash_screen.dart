import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../app_colors.dart';
import '../widgets/animated_button.dart';
import 'quiz_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fade = CurvedAnimation(parent: _ctrl, curve: const Interval(0.2, 1.0, curve: Curves.easeOut));
    _slide = Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic)));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomPaint(painter: _WavePainter(), child: const SizedBox.expand()),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      const Icon(Icons.eco_rounded, color: Colors.white, size: 22),
                      const SizedBox(width: 8),
                      Text('Echo', style: GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                    ],
                  ),
                  const Spacer(),
                  SlideTransition(
                    position: _slide,
                    child: FadeTransition(
                      opacity: _fade,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Every action\nechoes.',
                              style: GoogleFonts.spaceGrotesk(fontSize: 54, fontWeight: FontWeight.w800, color: Colors.white, height: 1.05)),
                          const SizedBox(height: 14),
                          Text(
                            'Personalized sustainability nudges, tuned to who you are and where you are in the park.',
                            style: GoogleFonts.spaceGrotesk(fontSize: 15, color: Colors.white.withAlpha(180), height: 1.55),
                          ),
                          const SizedBox(height: 32),
                          AnimatedButton(
                            onTap: () => Navigator.of(context).pushReplacement(
                              PageRouteBuilder(
                                pageBuilder: (ctx, a1, a2) => const QuizScreen(),
                                transitionsBuilder: (ctx, anim, a2, child) => FadeTransition(opacity: anim, child: child),
                                transitionDuration: const Duration(milliseconds: 350),
                              ),
                            ),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                              decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(100)),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text('Begin the 3-question quiz',
                                        style: GoogleFonts.spaceGrotesk(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                                  ),
                                  Container(
                                    width: 38, height: 38,
                                    decoration: const BoxDecoration(color: AppColors.lime, shape: BoxShape.circle),
                                    child: const Icon(Icons.arrow_forward_rounded, color: AppColors.black, size: 20),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), Paint()..color = const Color(0xFF384D30));
    _wave(canvas, size, const Color(0xFF42572C), 0.20, 0.08, 0.72, 0.30, 0.15);
    _wave(canvas, size, const Color(0xFF4E6636), 0.38, 0.28, 0.68, 0.48, 0.32);
    _wave(canvas, size, const Color(0xFF5C7840), 0.54, 0.44, 0.72, 0.62, 0.48);
    _wave(canvas, size, const Color(0xFF6E8C4E), 0.70, 0.60, 0.75, 0.78, 0.65);
  }

  void _wave(Canvas canvas, Size s, Color color, double y0, double cp1y, double cp2y, double y1, double startY) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(0, s.height * startY)
      ..cubicTo(s.width * 0.28, s.height * cp1y, s.width * 0.72, s.height * cp2y, s.width, s.height * y1)
      ..lineTo(s.width, s.height)
      ..lineTo(0, s.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_WavePainter old) => false;
}

class _Pill extends StatelessWidget {
  final String label;
  const _Pill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(18),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.white.withAlpha(35)),
      ),
      child: Text(label, style: GoogleFonts.spaceGrotesk(fontSize: 11, color: Colors.white.withAlpha(160), fontWeight: FontWeight.w600)),
    );
  }
}
