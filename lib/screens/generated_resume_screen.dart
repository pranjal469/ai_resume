import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../main.dart';

class GeneratedResumeScreen extends StatelessWidget {
  const GeneratedResumeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AnalysisScope.of(context);
    final result = controller.result;

    if (result == null) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('Digital Dossier')),
        body: Center(
          child: Text('AWAITING INPUT DATA...', 
            style: Theme.of(context).textTheme.labelLarge?.copyWith(color: const Color(0xFF00F2FF), fontWeight: FontWeight.w800, letterSpacing: 2)),
        ),
      );
    }

    final optimized = result.optimizedResume;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Digital Dossier'),
      ),
      body: Stack(
        children: [
          // Cyberpunk grid background
          Positioned.fill(
            child: CustomPaint(
              painter: _GridPainter(),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 120),
            child: Column(
              children: [
                // Holographic Dossier Card
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF12171E).withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xFF00F2FF).withValues(alpha: 0.3)),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00F2FF).withValues(alpha: 0.1),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header Section
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              border: Border(bottom: BorderSide(color: const Color(0xFF00F2FF).withValues(alpha: 0.2))),
                              color: const Color(0xFF00F2FF).withValues(alpha: 0.05),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Avatar Placeholder / Cyber icon
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF00F2FF).withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(color: const Color(0xFF00F2FF).withValues(alpha: 0.5)),
                                  ),
                                  child: const Icon(Icons.person_outline, color: Color(0xFF00F2FF), size: 32),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        optimized.name.toUpperCase(),
                                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                          letterSpacing: 2,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        optimized.title.toUpperCase(),
                                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                          color: const Color(0xFF8A2BE2),
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 2,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        optimized.contact.toUpperCase(),
                                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                          color: Colors.white.withValues(alpha: 0.5),
                                          height: 1.5,
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildResumeSectionTitle(context, 'SUMMARY_PROFILE'),
                                Text(
                                  optimized.summary,
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.6, color: Colors.white.withValues(alpha: 0.8)),
                                ),
                                const SizedBox(height: 32),
                                
                                _buildResumeSectionTitle(context, 'TECH_STACK'),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: optimized.skills.map((s) => _buildTechTag(context, s.toUpperCase())).toList(),
                                ),
                                const SizedBox(height: 32),
                                
                                _buildResumeSectionTitle(context, 'EXPERIENCE_LOG'),
                                ...optimized.experience.map((e) => _buildResumeExperience(
                                  context,
                                  e.role.toUpperCase(),
                                  e.company.toUpperCase(),
                                  e.dates.toUpperCase(),
                                  e.details,
                                )),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),
              ],
            ),
          ),
          
          // Bottom Actions
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A0E14).withValues(alpha: 0.8),
                    border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            foregroundColor: const Color(0xFF00F2FF),
                            side: BorderSide(color: const Color(0xFF00F2FF).withValues(alpha: 0.3), width: 1.5),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.copy_rounded, size: 18),
                              const SizedBox(width: 8),
                              Text('EXTRACT', style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800, letterSpacing: 2)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: const Color(0xFF8A2BE2).withValues(alpha: 0.8),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.terminal_rounded, size: 18),
                              const SizedBox(width: 8),
                              Text('COMPILE PDF', style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800, letterSpacing: 2, color: Colors.white)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ).animate().slideY(begin: 1, end: 0, delay: 400.ms, curve: Curves.easeOutCubic),
          ),
        ],
      ),
    );
  }

  Widget _buildResumeSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Color(0xFF00F2FF),
              shape: BoxShape.rectangle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              letterSpacing: 2,
              color: const Color(0xFF00F2FF),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Divider(color: const Color(0xFF00F2FF).withValues(alpha: 0.2))),
        ],
      ),
    );
  }

  Widget _buildTechTag(BuildContext context, String name) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF12171E),
        border: Border.all(color: const Color(0xFF8A2BE2).withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        name,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: Colors.white,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildResumeExperience(BuildContext context, String title, String company, String date, String details) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.white, letterSpacing: 1),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                color: const Color(0xFF8A2BE2).withValues(alpha: 0.2),
                child: Text(
                  date,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(color: const Color(0xFF00F2FF), fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '// $company',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.white54, letterSpacing: 1),
          ),
          const SizedBox(height: 12),
          Text(
            details,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.6, color: Colors.white.withValues(alpha: 0.7)),
          ),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF8A2BE2).withValues(alpha: 0.05)
      ..strokeWidth = 1;

    const step = 30.0;
    for (var i = 0.0; i < size.width; i += step) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (var i = 0.0; i < size.height; i += step) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
