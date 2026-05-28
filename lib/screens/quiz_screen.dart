import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_colors.dart';
import '../app_state.dart';
import 'result_screen.dart';
import 'splash_screen.dart';

const _questions = [
  {
    'q': 'What motivates you most to go green?',
    'answers': [
      {'text': 'Beating others and ranking first', 'type': 'Competitor'},
      {'text': 'Protecting animals and nature', 'type': 'Empath'},
      {'text': 'Knowing exact numbers and data', 'type': 'Analyst'},
      {'text': 'Doing what the crowd does', 'type': 'Follower'},
    ],
  },
  {
    'q': 'Best reward after recycling a bottle?',
    'answers': [
      {'text': 'A top 10% recycler badge today', 'type': 'Competitor'},
      {'text': 'A sea turtle was protected', 'type': 'Empath'},
      {'text': 'Saved exactly 0.31 kg CO₂', 'type': 'Analyst'},
      {'text': 'You joined 200 others doing it', 'type': 'Follower'},
    ],
  },
  {
    'q': 'Which sign makes you pick the eco-lane?',
    'answers': [
      {'text': 'Only top visitors use the eco-lane', 'type': 'Competitor'},
      {'text': 'Wildlife thrives when you choose green', 'type': 'Empath'},
      {'text': 'Eco-lane saves 0.8 kg CO₂ per trip', 'type': 'Analyst'},
      {'text': '87% of visitors chose eco today', 'type': 'Follower'},
    ],
  },
];

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _slide;
  String? _selected;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
    _slide = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _answer(BuildContext context, String type) async {
    if (_selected != null) return;
    setState(() => _selected = type);
    final state = context.read<AppState>();
    final nav = Navigator.of(context);
    await Future.delayed(const Duration(milliseconds: 400));
    await _ctrl.reverse();
    state.addQuizAnswer(type);
    if (!mounted) return;
    setState(() => _selected = null);
    if (state.quizStep >= 3) {
      state.computeProfile();
      nav.pushReplacement(
        PageRouteBuilder(
          pageBuilder: (ctx, a1, a2) => const ResultScreen(),
          transitionsBuilder: (ctx, anim, a2, child) => FadeTransition(opacity: anim, child: child),
          transitionDuration: const Duration(milliseconds: 350),
        ),
      );
    } else {
      _ctrl.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final step = state.quizStep.clamp(0, 2);
    final q = _questions[step];
    final answers = q['answers'] as List;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: AnimatedBuilder(
        animation: _slide,
        builder: (context, child) => Opacity(
          opacity: _slide.value,
          child: Transform.translate(offset: Offset(0, 20 * (1 - _slide.value)), child: child),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pushReplacement(
                        PageRouteBuilder(
                          pageBuilder: (ctx, a1, a2) => const SplashScreen(),
                          transitionsBuilder: (ctx, anim, a2, child) => FadeTransition(opacity: anim, child: child),
                          transitionDuration: const Duration(milliseconds: 250),
                        ),
                      ),
                      child: Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12),
                            boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 6, offset: Offset(0, 2))]),
                        child: const Icon(Icons.close_rounded, color: AppColors.textMuted, size: 18),
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(Icons.eco_rounded, color: AppColors.green, size: 16),
                        const SizedBox(width: 6),
                        Text('Echo', style: GoogleFonts.spaceGrotesk(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                      ],
                    ),
                    const Spacer(),
                    Text('${step + 1} / 3', style: GoogleFonts.spaceGrotesk(fontSize: 14, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              // Progress bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: (step + 1) / 3,
                    backgroundColor: AppColors.border,
                    color: AppColors.green,
                    minHeight: 5,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: AppColors.lightGreen, borderRadius: BorderRadius.circular(8)),
                        child: Text('Question ${step + 1}', style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.green)),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        q['q'] as String,
                        style: GoogleFonts.spaceGrotesk(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textPrimary, height: 1.2),
                      ),
                      const SizedBox(height: 32),
                      ...answers.map((a) {
                        final type = a['type'] as String;
                        final isSelected = _selected == type;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GestureDetector(
                            onTap: () => _answer(context, type),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                              decoration: BoxDecoration(
                                color: isSelected ? AppColors.black : AppColors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: isSelected ? AppColors.lime : AppColors.border,
                                  width: isSelected ? 2 : 1,
                                ),
                                boxShadow: isSelected ? [] : [
                                  const BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2)),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(a['text'] as String,
                                        style: GoogleFonts.spaceGrotesk(
                                            fontSize: 16, fontWeight: FontWeight.w600,
                                            color: isSelected ? AppColors.lime : AppColors.textPrimary)),
                                  ),
                                  if (isSelected)
                                    Container(
                                      width: 24, height: 24,
                                      decoration: const BoxDecoration(color: AppColors.lime, shape: BoxShape.circle),
                                      child: const Icon(Icons.check, color: AppColors.black, size: 14),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
