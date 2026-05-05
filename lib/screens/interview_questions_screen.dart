import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../main.dart';
import '../models/analysis_result.dart';

class InterviewQuestionsScreen extends StatefulWidget {
  const InterviewQuestionsScreen({super.key});

  @override
  State<InterviewQuestionsScreen> createState() => _InterviewQuestionsScreenState();
}

class _InterviewQuestionsScreenState extends State<InterviewQuestionsScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final controller = AnalysisScope.of(context);
    final result = controller.result;

    if (result == null) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('Simulated Interview')),
        body: Center(
          child: Text('AWAITING INPUT DATA...', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: const Color(0xFF00F2FF), fontWeight: FontWeight.w800, letterSpacing: 2)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Simulated Interview'),
      ),
      body: Stack(
        children: [
          Positioned(
            top: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF8A2BE2).withValues(alpha: 0.1),
                ),
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
            child: Container(color: Colors.transparent),
          ),
          Column(
            children: [
              _buildSegmentedControl().animate().fadeIn(duration: 400.ms).slideY(begin: -0.1, end: 0),
              Expanded(
                child: IndexedStack(
                  index: _selectedTab,
                  children: [
                    _buildTechnicalTab(result.technicalQuestions),
                    _buildBehavioralTab(result.behavioralQuestions),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentedControl() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFF12171E).withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        ),
        child: Row(
          children: [
            Expanded(child: _buildTabButton('TECHNICAL', 0)),
            Expanded(child: _buildTabButton('BEHAVIORAL', 1)),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(String title, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF00F2FF).withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: isSelected ? const Color(0xFF00F2FF).withValues(alpha: 0.5) : Colors.transparent,
            width: 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF00F2FF).withValues(alpha: 0.2),
                    blurRadius: 10,
                  )
                ]
              : [],
        ),
        child: Center(
          child: Text(
            title,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
              color: isSelected ? const Color(0xFF00F2FF) : Colors.white.withValues(alpha: 0.4),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTechnicalTab(List<InterviewQuestion> questions) {
    if (questions.isEmpty) {
       return Center(child: Text("NO DATA", style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.white54)));
    }

    return ListView.builder(
      padding: const EdgeInsets.only(left: 24, right: 24, bottom: 100),
      itemCount: questions.length,
      itemBuilder: (context, index) {
        final q = questions[index];
        return _buildQuestionCard(
          index: index + 1,
          question: q.question,
          content: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF00F2FF).withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: const Color(0xFF00F2FF).withValues(alpha: 0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "OPTIMAL RESPONSE",
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF00F2FF),
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  q.answer,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.8), height: 1.6),
                ),
              ],
            ),
          ),
        ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.05, end: 0);
      },
    );
  }

  Widget _buildBehavioralTab(List<InterviewQuestion> questions) {
    if (questions.isEmpty) {
       return Center(child: Text("NO DATA", style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.white54)));
    }
    
    return ListView.builder(
      padding: const EdgeInsets.only(left: 24, right: 24, bottom: 100),
      itemCount: questions.length,
      itemBuilder: (context, index) {
        final q = questions[index];
        final isStar = q.hasStar;

        return _buildQuestionCard(
          index: index + 1,
          isStar: isStar,
          question: q.question,
          content: isStar ? Column(
            children: [
              _buildStarSection("S", "SITUATION", q.situation ?? "", const Color(0xFF00F2FF)),
              _buildStarSection("T", "TASK", q.task ?? "", const Color(0xFF8A2BE2)),
              _buildStarSection("A", "ACTION", q.action ?? "", const Color(0xFFFFB4AB)),
              _buildStarSection("R", "RESULT", q.result ?? "", const Color(0xFF74F5FF)),
            ],
          ) : Container(
             padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF00F2FF).withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: const Color(0xFF00F2FF).withValues(alpha: 0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "OPTIMAL RESPONSE",
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF00F2FF),
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  q.answer,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.8), height: 1.6),
                ),
              ],
            ),
          ),
        ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.05, end: 0);
      },
    );
  }

  Widget _buildQuestionCard({
    required int index,
    required String question,
    required Widget content,
    bool isStar = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF12171E).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "QUERY 0$index",
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.4),
                          letterSpacing: 2,
                        ),
                      ),
                      if (isStar) ...[
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF8A2BE2).withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: const Color(0xFF8A2BE2).withValues(alpha: 0.5)),
                          ),
                          child: Text(
                            "STAR PROTOCOL",
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: const Color(0xFF8A2BE2), letterSpacing: 1, fontSize: 10),
                          ),
                        ),
                      ]
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    question,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Colors.white,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
              iconColor: const Color(0xFF00F2FF),
              collapsedIconColor: Colors.white.withValues(alpha: 0.4),
              children: [content],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStarSection(String letter, String title, String desc, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: color.withValues(alpha: 0.3)),
              boxShadow: [
                BoxShadow(color: color.withValues(alpha: 0.2), blurRadius: 10),
              ],
            ),
            child: Center(
              child: Text(
                letter,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: color),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(color: color, letterSpacing: 1),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.7), height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
