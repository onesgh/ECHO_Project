import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../app_colors.dart';

class ImpactScreen extends StatefulWidget {
  const ImpactScreen({super.key});

  @override
  State<ImpactScreen> createState() => _ImpactScreenState();
}

class _ImpactScreenState extends State<ImpactScreen> {
  bool _isWeek = true;

  void _showDetail(BuildContext context, String label, String yours, String avg) {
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
            Text(label, style: GoogleFonts.spaceGrotesk(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
            const SizedBox(height: 16),
            _DetailRow(label: 'You', value: yours, color: AppColors.green),
            const SizedBox(height: 10),
            _DetailRow(label: 'Avg visitor', value: avg, color: AppColors.amber),
            const SizedBox(height: 24),
            Text('You\'re performing above average — keep it up!',
                style: GoogleFonts.spaceGrotesk(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final weekValues = [1.1, 0.8, 1.4, 1.2, 1.6, 2.0, 0.7];
    final monthValues = [3.2, 4.1, 2.8, 5.0, 4.4, 3.8, 6.1];
    final values = _isWeek ? weekValues : monthValues;
    final days = _isWeek ? ['M', 'T', 'W', 'T', 'F', 'S', 'S'] : ['W1', 'W2', 'W3', 'W4', 'W5', 'W6', 'W7'];
    final maxVal = values.reduce((a, b) => a > b ? a : b);
    final totalLabel = _isWeek ? '7.8 kg CO₂' : '29.4 kg CO₂';
    final deltaLabel = _isWeek ? '18% above your average' : '24% above your average';

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(child: Text('Impact', style: GoogleFonts.spaceGrotesk(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimary))),
                // Week / Month toggle
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: AppColors.border.withAlpha(80), borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      _Toggle(label: 'Week', selected: _isWeek, onTap: () => setState(() => _isWeek = true)),
                      _Toggle(label: 'Month', selected: !_isWeek, onTap: () => setState(() => _isWeek = false)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Hero dark card with animated bars
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_isWeek ? 'THIS WEEK' : 'THIS MONTH',
                      style: GoogleFonts.spaceGrotesk(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.white.withAlpha(120), letterSpacing: 1.5)),
                  const SizedBox(height: 4),
                  Text(totalLabel, style: GoogleFonts.spaceGrotesk(fontSize: 36, fontWeight: FontWeight.w800, color: AppColors.lime, height: 1.1)),
                  Text(deltaLabel, style: GoogleFonts.spaceGrotesk(fontSize: 14, color: AppColors.white.withAlpha(160))),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 96,
                    child: TweenAnimationBuilder<double>(
                      key: ValueKey(_isWeek),
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeOutCubic,
                      builder: (context, anim, _) => Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(7, (i) {
                          final isBest = values[i] == maxVal;
                          final h = (values[i] / maxVal) * 68 * anim;
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: i < 6 ? 6 : 0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    height: h,
                                    decoration: BoxDecoration(
                                      color: isBest ? AppColors.lime : AppColors.white.withAlpha(40),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(days[i],
                                      style: GoogleFonts.spaceGrotesk(
                                          fontSize: 11,
                                          color: isBest ? AppColors.lime : AppColors.white.withAlpha(100),
                                          fontWeight: isBest ? FontWeight.w700 : FontWeight.w400)),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _MiniCard(label: 'Waste avoided', value: _isWeek ? '2.19 kg' : '8.7 kg', color: AppColors.green, lightColor: AppColors.lightGreen, icon: Icons.delete_outline_rounded, sparkValues: [0.3, 0.5, 0.4, 0.7, 0.6, 0.8, 1.0])),
                const SizedBox(width: 12),
                Expanded(child: _MiniCard(label: 'Water saved', value: _isWeek ? '13.5 L' : '52 L', color: AppColors.blue, lightColor: AppColors.lightBlue, icon: Icons.water_drop_outlined, sparkValues: [0.4, 0.3, 0.6, 0.5, 0.7, 0.9, 1.0])),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _MiniCard(label: 'Nudges logged', value: _isWeek ? '11' : '43', color: AppColors.purple, lightColor: AppColors.lightPurple, icon: Icons.bolt_rounded, sparkValues: [0.5, 0.6, 0.4, 0.8, 0.7, 0.9, 1.0])),
                const SizedBox(width: 12),
                Expanded(child: _MiniCard(label: 'Eco lanes taken', value: _isWeek ? '5' : '19', color: AppColors.amber, lightColor: AppColors.lightAmber, icon: Icons.directions_walk_rounded, sparkValues: [0.3, 0.4, 0.6, 0.5, 0.8, 0.7, 1.0])),
              ],
            ),
            const SizedBox(height: 20),
            // Comparison
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text('You vs. average visitor', style: GoogleFonts.spaceGrotesk(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textPrimary))),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.lightGreen, borderRadius: BorderRadius.circular(100)),
                        child: Text('Above avg', style: GoogleFonts.spaceGrotesk(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.green)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('Tap any row for details', style: GoogleFonts.spaceGrotesk(fontSize: 12, color: AppColors.textMuted)),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () => _showDetail(context, 'CO₂ Saved', '78%', '50%'),
                    child: _CompBar(label: 'CO₂ saved', yours: 0.78, avg: 0.50),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => _showDetail(context, 'Waste Avoided', '65%', '40%'),
                    child: _CompBar(label: 'Waste avoided', yours: 0.65, avg: 0.40),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => _showDetail(context, 'Water Saved', '72%', '45%'),
                    child: _CompBar(label: 'Water saved', yours: 0.72, avg: 0.45),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => _showDetail(context, 'Eco Choices', '85%', '55%'),
                    child: _CompBar(label: 'Eco choices', yours: 0.85, avg: 0.55),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Achievements strip
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Park Rank', style: GoogleFonts.spaceGrotesk(fontSize: 12, color: AppColors.white.withAlpha(120), fontWeight: FontWeight.w600)),
                        Text('#12', style: GoogleFonts.spaceGrotesk(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.lime)),
                        Text('Top 15% today', style: GoogleFonts.spaceGrotesk(fontSize: 12, color: AppColors.white.withAlpha(160))),
                      ],
                    ),
                  ),
                  Container(width: 1, height: 50, color: AppColors.white.withAlpha(20)),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Total CO₂', style: GoogleFonts.spaceGrotesk(fontSize: 12, color: AppColors.white.withAlpha(120), fontWeight: FontWeight.w600)),
                          Text('9.4 kg', style: GoogleFonts.spaceGrotesk(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.lime)),
                          Text('All visits combined', style: GoogleFonts.spaceGrotesk(fontSize: 12, color: AppColors.white.withAlpha(160))),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _Toggle extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Toggle({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: selected ? [const BoxShadow(color: AppColors.cardShadow, blurRadius: 4, offset: Offset(0, 1))] : [],
        ),
        child: Text(label,
            style: GoogleFonts.spaceGrotesk(
                fontSize: 13,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? AppColors.textPrimary : AppColors.textMuted)),
      ),
    );
  }
}

class _MiniCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color lightColor;
  final IconData icon;
  final List<double> sparkValues;

  const _MiniCard({required this.label, required this.value, required this.color, required this.lightColor, required this.icon, required this.sparkValues});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 32, height: 32, decoration: BoxDecoration(color: lightColor, borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: color, size: 17)),
          const SizedBox(height: 10),
          Text(value, style: GoogleFonts.spaceGrotesk(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
          Text(label, style: GoogleFonts.spaceGrotesk(fontSize: 11, color: AppColors.textMuted)),
          const SizedBox(height: 12),
          SizedBox(
            height: 28,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(sparkValues.length, (i) => Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: i < sparkValues.length - 1 ? 2 : 0),
                  child: Container(
                    height: 28 * sparkValues[i],
                    decoration: BoxDecoration(
                      color: i == sparkValues.length - 1 ? color : color.withAlpha(50),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              )),
            ),
          ),
        ],
      ),
    );
  }
}

class _CompBar extends StatelessWidget {
  final String label;
  final double yours;
  final double avg;

  const _CompBar({required this.label, required this.yours, required this.avg});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: GoogleFonts.spaceGrotesk(fontSize: 13, color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
            Row(
              children: [
                Text('${(yours * 100).toInt()}%', style: GoogleFonts.spaceGrotesk(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.green)),
                Text(' vs ${(avg * 100).toInt()}%', style: GoogleFonts.spaceGrotesk(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textMuted)),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right_rounded, size: 16, color: AppColors.textMuted),
              ],
            ),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            Container(height: 8, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(4))),
            FractionallySizedBox(widthFactor: avg, child: Container(height: 8, decoration: BoxDecoration(color: AppColors.amber.withAlpha(70), borderRadius: BorderRadius.circular(4)))),
            FractionallySizedBox(widthFactor: yours, child: Container(height: 8, decoration: BoxDecoration(color: AppColors.green, borderRadius: BorderRadius.circular(4)))),
          ],
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _DetailRow({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(children: [
          Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(label, style: GoogleFonts.spaceGrotesk(fontSize: 15, color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
        ]),
        Text(value, style: GoogleFonts.spaceGrotesk(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
      ],
    );
  }
}
