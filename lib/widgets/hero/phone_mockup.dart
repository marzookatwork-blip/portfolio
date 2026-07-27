import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';

/// A code-editor-styled phone mockup with a handful of floating tech
/// chips orbiting it. Placeholder content — swap the inner code lines
/// or drop a real app screenshot into the frame via an Image widget.
class PhoneMockup extends StatelessWidget {
  final double scale;
  const PhoneMockup({this.scale = 1.0, super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: SizedBox(
        width: 340,
        height: 460,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            _phoneFrame(context)
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .moveY(begin: -6, end: 6, duration: 3000.ms, curve: Curves.easeInOut),
            Positioned(top: 10, left: -20, child: _floatingChip('Flutter', AppColors.primary)),
            Positioned(top: 90, right: -30, child: _floatingChip('Dart', AppColors.secondary)),
            Positioned(bottom: 110, left: -36, child: _floatingChip('iOS', AppColors.tertiary)),
            Positioned(bottom: 20, right: -20, child: _floatingChip('Firebase', AppColors.primary)),
          ],
        ),
      ),
    );
  }

  Widget _phoneFrame(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Container(
      width: 260,
      height: 460,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF14141C),
        borderRadius: BorderRadius.circular(38),
        border: Border.all(color: Colors.white.withOpacity(0.12), width: 6),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withOpacity(0.35), blurRadius: 60, spreadRadius: -10),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Container(
          color: const Color(0xFF0D0D14),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  _Dot(color: Color(0xFFFF5F57)),
                  SizedBox(width: 6),
                  _Dot(color: Color(0xFFFEBC2E)),
                  SizedBox(width: 6),
                  _Dot(color: Color(0xFF28C840)),
                ],
              ),
              const SizedBox(height: 18),
              _codeLine('class HomeScreen', AppColors.secondary, widthFactor: 0.6),
              _codeLine('  extends StatelessWidget {', Colors.white38, widthFactor: 0.85),
              const SizedBox(height: 10),
              _codeLine('Widget build(context) {', AppColors.primary, widthFactor: 0.7),
              _codeLine('  return Scaffold(', Colors.white38, widthFactor: 0.55),
              _codeLine('    body: AppView(),', Colors.white38, widthFactor: 0.65),
              _codeLine('  );', Colors.white38, widthFactor: 0.2),
              _codeLine('}', Colors.white38, widthFactor: 0.1),
              const Spacer(),
              Container(
                height: 90,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.phone_iphone_rounded, color: Colors.white, size: 36),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _codeLine(String text, Color color, {double widthFactor = 0.5}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: widthFactor,
        child: Container(
          height: 10,
          decoration: BoxDecoration(color: color.withOpacity(0.7), borderRadius: BorderRadius.circular(4)),
        ),
      ),
    );
  }

  Widget _floatingChip(String label, Color color) {
    return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF14141C),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withOpacity(0.5)),
            boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 16)],
          ),
          child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 12)),
        )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .moveY(begin: -8, end: 8, duration: (2200 + label.length * 200).ms, curve: Curves.easeInOut);
  }
}

class _Dot extends StatelessWidget {
  final Color color;
  const _Dot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
  }
}
