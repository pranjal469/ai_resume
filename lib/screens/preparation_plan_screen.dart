import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../main.dart';

class PreparationPlanScreen extends StatelessWidget {
  const PreparationPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AnalysisScope.of(context);
    final result = controller.result;

    if (result == null) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('Training Protocol')),
        body: Center(
          child: Text('AWAITING INPUT DATA...', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: const Color(0xFF00F2FF), fontWeight: FontWeight.w800, letterSpacing: 2)),
        ),
      );
    }

    final plan = result.preparationPlan;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Training Protocol'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProgressCard(context).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 40),
            Text(
              'ACTIVE TIMELINE',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: const Color(0xFF00F2FF),
                letterSpacing: 2,
              ),
            ).animate().fadeIn(delay: 200.ms),
            const SizedBox(height: 24),
            ...plan.asMap().entries.map((entry) {
              final idx = entry.key;
              final week = entry.value;
              return _buildWeekTimeline(
                context,
                week.weekTitle.toUpperCase(),
                week.subtitle,
                "",
                week.tasks,
                isFirst: idx == 0,
                isLast: idx == plan.length - 1,
                isExpanded: idx == 0,
              ).animate().fadeIn(delay: (300 + idx * 100).ms).slideX(begin: 0.05, end: 0);
            }),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF12171E).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00F2FF).withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'SYSTEM UPLOAD',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Colors.white54,
                      letterSpacing: 2,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00F2FF).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: const Color(0xFF00F2FF).withValues(alpha: 0.3)),
                    ),
                    child: Text(
                      'PHASE 1/4',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: const Color(0xFF00F2FF),
                        letterSpacing: 1,
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '25',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6, left: 4),
                    child: Text(
                      '%',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFF00F2FF),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Stack(
                children: [
                  Container(
                    height: 6,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: 0.25,
                    child: Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: const Color(0xFF00F2FF),
                        borderRadius: BorderRadius.circular(3),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF00F2FF).withValues(alpha: 0.8),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeekTimeline(
    BuildContext context,
    String weekNum,
    String title,
    String subtitle,
    List<String> tasks, {
    bool isFirst = false,
    bool isLast = false,
    bool isExpanded = false,
  }) {
    final activeColor = isExpanded ? const Color(0xFF00F2FF) : Colors.white.withValues(alpha: 0.2);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline indicator
          SizedBox(
            width: 40,
            child: Column(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  margin: const EdgeInsets.only(top: 24),
                  decoration: BoxDecoration(
                    color: isExpanded ? const Color(0xFF00F2FF) : Colors.transparent,
                    border: Border.all(
                      color: activeColor,
                      width: 2,
                    ),
                    shape: BoxShape.circle,
                    boxShadow: isExpanded
                        ? [
                            BoxShadow(
                              color: const Color(0xFF00F2FF).withValues(alpha: 0.5),
                              blurRadius: 10,
                            )
                          ]
                        : [],
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            activeColor,
                            Colors.white.withValues(alpha: 0.05),
                          ],
                        ),
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 4),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Content Card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF12171E).withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: activeColor.withValues(alpha: isExpanded ? 0.3 : 0.1)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        initiallyExpanded: isExpanded,
                        tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                        iconColor: const Color(0xFF00F2FF),
                        collapsedIconColor: Colors.white54,
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              weekNum,
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: isExpanded ? const Color(0xFF00F2FF) : Colors.white54,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              title,
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.white),
                            ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            subtitle,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white54, fontSize: 12),
                          ),
                        ),
                        children: tasks.map((task) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 16.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(top: 2),
                                  width: 14,
                                  height: 14,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: const Color(0xFF8A2BE2), width: 1.5),
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    task,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4, color: Colors.white.withValues(alpha: 0.8)),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
