import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../app_colors.dart';
import '../app_state.dart';

const _zones = [
  {'name': 'Entrance', 'sub': 'Just arrived', 'dot': false},
  {'name': 'Food Court', 'sub': 'Eating area', 'dot': false},
  {'name': 'Ride Queue', 'sub': 'Waiting in line', 'dot': true},
  {'name': 'Gift Shops', 'sub': 'Souvenir area', 'dot': false},
  {'name': 'Exit Plaza', 'sub': 'Heading out', 'dot': false},
];

class ZoneSelectorScreen extends StatelessWidget {
  const ZoneSelectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36, height: 4,
                margin: const EdgeInsets.only(top: 12, bottom: 24),
                decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Where are you?', style: GoogleFonts.spaceGrotesk(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                  const SizedBox(height: 6),
                  Text('Echo tunes your nudge to this zone.', style: GoogleFonts.spaceGrotesk(fontSize: 15, color: AppColors.textSecondary)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ..._zones.map((z) {
              final name = z['name'] as String;
              final sub = z['sub'] as String;
              final hasDot = z['dot'] as bool;
              final selected = state.zone == name;

              return GestureDetector(
                onTap: () {
                  context.read<AppState>().setZone(name);
                  Navigator.of(context).pop();
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.black : AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(
                          color: selected ? AppColors.lime : AppColors.background,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.location_on_rounded, color: selected ? AppColors.black : AppColors.textMuted, size: 20),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(name, style: GoogleFonts.spaceGrotesk(fontSize: 15, fontWeight: FontWeight.w700, color: selected ? AppColors.white : AppColors.textPrimary)),
                                if (hasDot) ...[
                                  const SizedBox(width: 8),
                                  Container(width: 7, height: 7, decoration: BoxDecoration(color: AppColors.lime, shape: BoxShape.circle)),
                                ],
                              ],
                            ),
                            Text(sub, style: GoogleFonts.spaceGrotesk(fontSize: 13, color: selected ? AppColors.white.withAlpha(160) : AppColors.textMuted)),
                          ],
                        ),
                      ),
                      if (selected)
                        Container(
                          width: 28, height: 28,
                          decoration: BoxDecoration(color: AppColors.lime, shape: BoxShape.circle),
                          child: const Icon(Icons.check, color: AppColors.black, size: 16),
                        ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
