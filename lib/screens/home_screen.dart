import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../main.dart';
import '../widgets/shimmer_loading.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onAnalyzeComplete;
  const HomeScreen({super.key, required this.onAnalyzeComplete});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _resumeController = TextEditingController();
  final _jobDescController = TextEditingController();

  void _startAnalysis() async {
    final resume = _resumeController.text.trim();
    final jobDesc = _jobDescController.text.trim();

    if (resume.isEmpty || jobDesc.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'BOTH FIELDS REQUIRED',
            style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 2, fontSize: 12),
          ),
          backgroundColor: const Color(0xFFFF0055),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          margin: const EdgeInsets.only(bottom: 100, left: 24, right: 24),
        ),
      );
      return;
    }

    final controller = AnalysisScope.of(context);
    // Start loading — the controller will notify and rebuild
    await controller.analyze(resumeText: resume, jobDescription: jobDesc);

    if (!mounted) return;

    if (controller.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'ERROR: ${controller.error}',
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 11),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          backgroundColor: const Color(0xFFFF0055),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          margin: const EdgeInsets.only(bottom: 100, left: 24, right: 24),
        ),
      );
    } else {
      widget.onAnalyzeComplete();
    }
  }

  @override
  void dispose() {
    _resumeController.dispose();
    _jobDescController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = AnalysisScope.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Background ambient glows
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF8A2BE2).withValues(alpha: 0.15),
              ),
            ),
          ),
          Positioned(
            bottom: 100,
            right: -150,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF00F2FF).withValues(alpha: 0.1),
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
            child: Container(color: Colors.transparent),
          ),

          SafeArea(
            child: controller.isLoading
                ? const Center(child: ShimmerLoading())
                : SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(context).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),
                        const SizedBox(height: 48),
                        _buildInputField(
                          controller: _resumeController,
                          label: "RESUME CONTENT",
                          hint: "Paste your raw resume text here...",
                          maxLines: 6,
                        ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1, end: 0),
                        const SizedBox(height: 32),
                        _buildInputField(
                          controller: _jobDescController,
                          label: "TARGET JOB DESCRIPTION",
                          hint: "Paste the role you are targeting...",
                          maxLines: 4,
                        ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1, end: 0),
                        const SizedBox(height: 48),
                        _buildAnalyzeButton().animate().fadeIn(delay: 500.ms).scale(begin: const Offset(0.9, 0.9)),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF00F2FF).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF00F2FF).withValues(alpha: 0.3)),
              ),
              child: const Icon(Icons.analytics_outlined, color: Color(0xFF00F2FF)),
            ),
            const SizedBox(width: 16),
            Text(
              "ANALYZER_PRO",
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: const Color(0xFF00F2FF),
                letterSpacing: 4,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          "Precision Engine",
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
            color: Colors.white,
            height: 1.1,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "Upload your credentials and the target role. Our AI analyzes gaps, predicts interview questions, and optimizes your professional narrative.",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: const Color(0xFFDFE2EB),
          ),
        ),
      ],
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required int maxLines,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: const Color(0xFF00F2FF),
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF12171E).withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(4), // Stitch: rounded DEFAULT is 0.25rem (4px)
            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: TextField(
                controller: controller,
                maxLines: maxLines,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.3)),
                  contentPadding: const EdgeInsets.all(20),
                  border: InputBorder.none,
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: const BorderSide(color: Color(0xFF00F2FF), width: 1.5),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnalyzeButton() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00F2FF).withValues(alpha: 0.4),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _startAnalysis,
          borderRadius: BorderRadius.circular(4),
          child: Ink(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00F2FF), Color(0xFF8A2BE2)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Center(
              child: Text(
                "COMMENCE ANALYSIS",
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.black, // High contrast
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
