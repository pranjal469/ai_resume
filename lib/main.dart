import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'config/api_keys.dart';
import 'controllers/analysis_controller.dart';
import 'services/groq_service.dart';
import 'screens/home_screen.dart';
import 'screens/gap_analysis_screen.dart';
import 'screens/interview_questions_screen.dart';
import 'screens/preparation_plan_screen.dart';
import 'screens/generated_resume_screen.dart';

void main() {
  runApp(const MyApp());
}

/// InheritedWidget to propagate the AnalysisController down the tree.
class AnalysisScope extends InheritedNotifier<AnalysisController> {
  const AnalysisScope({
    super.key,
    required AnalysisController controller,
    required super.child,
  }) : super(notifier: controller);

  static AnalysisController of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<AnalysisScope>()!
        .notifier!;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Create the Groq service with the API key from config (gitignored)
    final groqService = GroqService(
      apiKey: ApiKeys.groqApiKey,
    );
    final controller = AnalysisController(groqService: groqService);

    return AnalysisScope(
      controller: controller,
      child: MaterialApp(
        title: 'AI Resume Analyzer',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            brightness: Brightness.dark,
            seedColor: const Color(0xFF00F2FF),
            primary: const Color(0xFF00F2FF),
            secondary: const Color(0xFF8A2BE2),
            surface: const Color(0xFF12171E),
            onSurface: const Color(0xFFDFE2EB),
          ),
          textTheme: GoogleFonts.interTextTheme(
            ThemeData(brightness: Brightness.dark).textTheme,
          ).copyWith(
            displayLarge: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.bold),
            displayMedium: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.bold),
            displaySmall: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.bold),
            headlineLarge: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.w700),
            headlineMedium: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.w600),
            headlineSmall: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.w500),
            titleLarge: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.w600),
            titleMedium: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.w500),
            titleSmall: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.w500),
            labelLarge: GoogleFonts.spaceGrotesk(color: const Color(0xFF00F2FF), fontWeight: FontWeight.w500, letterSpacing: 1.2),
          ),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFF0A0E14),
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            scrolledUnderElevation: 0,
            iconTheme: const IconThemeData(color: Colors.white),
            titleTextStyle: GoogleFonts.spaceGrotesk(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ),
        home: const MainContainer(),
      ),
    );
  }
}

class MainContainer extends StatefulWidget {
  const MainContainer({super.key});

  @override
  State<MainContainer> createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer> {
  int _currentIndex = 0;

  void _navigateToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = AnalysisScope.of(context);

    final screens = [
      HomeScreen(onAnalyzeComplete: () => _navigateToTab(1)),
      const GapAnalysisScreen(),
      const InterviewQuestionsScreen(),
      const PreparationPlanScreen(),
      const GeneratedResumeScreen(),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.only(bottom: 24, left: 24, right: 24),
          height: 70,
          decoration: BoxDecoration(
            color: const Color(0xFF12171E).withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(35),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00F2FF).withValues(alpha: 0.15),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(35),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: NavigationBar(
                selectedIndex: _currentIndex,
                elevation: 0,
                onDestinationSelected: (index) {
                  // Only allow navigation to result tabs if analysis is done
                  if (index > 0 && !controller.hasResult) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text(
                          'RUN ANALYSIS FIRST',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2,
                            fontSize: 12,
                          ),
                        ),
                        backgroundColor: const Color(0xFFFF0055),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        margin: const EdgeInsets.only(
                            bottom: 100, left: 24, right: 24),
                      ),
                    );
                    return;
                  }
                  _navigateToTab(index);
                },
                backgroundColor: Colors.transparent,
                indicatorColor: Colors.transparent,
                labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
                destinations: [
                  _buildFuturisticDestination(Icons.home_outlined, Icons.home, 0),
                  _buildFuturisticDestination(Icons.analytics_outlined, Icons.analytics, 1),
                  _buildFuturisticDestination(Icons.question_answer_outlined, Icons.question_answer, 2),
                  _buildFuturisticDestination(Icons.calendar_month_outlined, Icons.calendar_month, 3),
                  _buildFuturisticDestination(Icons.description_outlined, Icons.description, 4),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  NavigationDestination _buildFuturisticDestination(IconData icon, IconData activeIcon, int index) {
    return NavigationDestination(
      icon: Icon(icon, color: Colors.white54, size: 26),
      selectedIcon: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF00F2FF).withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00F2FF).withValues(alpha: 0.3),
              blurRadius: 10,
            ),
          ],
        ),
        child: Icon(activeIcon, color: const Color(0xFF00F2FF), size: 26),
      ),
      label: '',
    );
  }
}
