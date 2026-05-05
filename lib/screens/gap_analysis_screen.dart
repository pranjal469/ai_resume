import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../main.dart';

class GapAnalysisScreen extends StatelessWidget {
  const GapAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AnalysisScope.of(context);
    final result = controller.result;

    if (result == null) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('System Analysis')),
        body: Center(
          child: Text('AWAITING INPUT DATA...', 
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: const Color(0xFF00F2FF),
              fontWeight: FontWeight.w800, 
              letterSpacing: 2
            )
          ),
        ),
      );
    }

    final score = result.matchScore;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('System Analysis')),
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _GridPainter())),
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildScoreHud(context, score).animate().fadeIn(duration: 600.ms).scale(begin: const Offset(0.9, 0.9)),
                const SizedBox(height: 40),
                if (result.gaps.isNotEmpty) ...[
                  Text('CRITICAL GAPS DETECTED', 
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: const Color(0xFFFFB4AB), 
                      letterSpacing: 2
                    )
                  ).animate().fadeIn(delay: 200.ms),
                  const SizedBox(height: 16),
                  ...result.gaps.asMap().entries.map((e) => _buildGapCard(context, e.value.title, e.value.description, true).animate().fadeIn(delay: (300 + e.key * 100).ms).slideX(begin: 0.1, end: 0)),
                  const SizedBox(height: 32),
                ],
                if (result.strengths.isNotEmpty) ...[
                  Text('VERIFIED STRENGTHS', 
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: const Color(0xFF00F2FF), 
                      letterSpacing: 2
                    )
                  ).animate().fadeIn(delay: 500.ms),
                  const SizedBox(height: 16),
                  ...result.strengths.asMap().entries.map((e) => _buildGapCard(context, e.value.title, e.value.description, false).animate().fadeIn(delay: (600 + e.key * 100).ms).slideX(begin: 0.1, end: 0)),
                ],
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreHud(BuildContext context, int score) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(width: 200, height: 200, child: CircularProgressIndicator(value: score / 100.0, strokeWidth: 4, backgroundColor: const Color(0xFF12171E), valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00F2FF)))),
          SizedBox(width: 230, height: 230, child: CircularProgressIndicator(value: (score / 100.0) * 0.6, strokeWidth: 2, backgroundColor: Colors.transparent, valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF8A2BE2))).animate(onPlay: (c) => c.repeat()).rotate(duration: 4.seconds)),
          Container(
            width: 160, height: 160,
            decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF00F2FF).withValues(alpha: 0.05), boxShadow: [BoxShadow(color: const Color(0xFF00F2FF).withValues(alpha: 0.2), blurRadius: 40)]),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text('$score', style: Theme.of(context).textTheme.displayLarge?.copyWith(color: Colors.white, height: 1)),
              Text('MATCH', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: const Color(0xFF00F2FF), letterSpacing: 4)),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildGapCard(BuildContext context, String title, String description, bool isGap) {
    final color = isGap ? const Color(0xFFFFB4AB) : const Color(0xFF00F2FF);
    final icon = isGap ? Icons.warning_amber_rounded : Icons.check_circle_outline_rounded;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(color: const Color(0xFF12171E).withValues(alpha: 0.8), borderRadius: BorderRadius.circular(4), border: Border.all(color: color.withValues(alpha: 0.3)), boxShadow: [BoxShadow(color: color.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))]),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)), child: Icon(icon, color: color, size: 24)),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title.toUpperCase(), style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.white, letterSpacing: 1)),
                const SizedBox(height: 4),
                Text(description, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.6), height: 1.5)),
              ])),
            ]),
          ),
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF00F2FF).withValues(alpha: 0.03)..strokeWidth = 1;
    const step = 40.0;
    for (var i = 0.0; i < size.width; i += step) { canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint); }
    for (var i = 0.0; i < size.height; i += step) { canvas.drawLine(Offset(0, i), Offset(size.width, i), paint); }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
