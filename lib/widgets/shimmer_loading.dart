import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Cyber Scanner Animation
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer glowing ring
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF00E5FF).withValues(alpha: 0.2), width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00E5FF).withValues(alpha: 0.2),
                        blurRadius: 20,
                      )
                    ],
                  ),
                ),
                // Inner rotating dashed ring
                const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xFFB000FF),
                ).animate(onPlay: (controller) => controller.repeat()).rotate(duration: 2.seconds),
                // Center icon
                const Icon(
                  Icons.memory_rounded,
                  size: 40,
                  color: Color(0xFF00E5FF),
                ).animate(onPlay: (controller) => controller.repeat(reverse: true)).fadeOut(duration: 1.seconds).fadeIn(duration: 1.seconds),
              ],
            ),
          ),
          const SizedBox(height: 32),
          // Loading Text
          const Text(
            "EXTRACTING DATA...",
            style: TextStyle(
              color: Color(0xFF00E5FF),
              fontWeight: FontWeight.w800,
              fontSize: 16,
              letterSpacing: 4,
            ),
          ).animate(onPlay: (controller) => controller.repeat(reverse: true)).shimmer(duration: 1500.ms, color: Colors.white),
          const SizedBox(height: 16),
          // Progress Bars
          _buildDataStreamLine(0.8, 0),
          _buildDataStreamLine(0.6, 200),
          _buildDataStreamLine(0.9, 400),
          _buildDataStreamLine(0.4, 600),
        ],
      ),
    );
  }

  Widget _buildDataStreamLine(double widthFactor, int delayMs) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: widthFactor,
        child: Container(
          height: 4,
          decoration: BoxDecoration(
            color: const Color(0xFF18181B),
            borderRadius: BorderRadius.circular(2),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: 1.0,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFB000FF),
                borderRadius: BorderRadius.circular(2),
                boxShadow: [
                  BoxShadow(color: const Color(0xFFB000FF).withValues(alpha: 0.5), blurRadius: 4),
                ],
              ),
            ).animate(onPlay: (controller) => controller.repeat()).slideX(begin: -1, end: 1, duration: 1500.ms, curve: Curves.linear),
          ),
        ),
      ),
    ).animate().fadeIn(delay: delayMs.ms);
  }
}
