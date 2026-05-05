/// Data models for the AI analysis result.
/// All fields map directly to the JSON returned by Groq.
library;

/// Safely converts a JSON value that might be a String or a List into a String.
/// This handles cases where the LLM returns an array of bullet points
/// instead of a single string.
String _safeString(dynamic value, [String fallback = '']) {
  if (value == null) return fallback;
  if (value is String) return value;
  if (value is List) return value.map((e) => e.toString()).join('\n');
  return value.toString();
}

class AnalysisResult {
  final int matchScore;
  final List<SkillItem> gaps;
  final List<SkillItem> strengths;
  final List<InterviewQuestion> technicalQuestions;
  final List<InterviewQuestion> behavioralQuestions;
  final List<PlanWeek> preparationPlan;
  final OptimizedResume optimizedResume;

  AnalysisResult({
    required this.matchScore,
    required this.gaps,
    required this.strengths,
    required this.technicalQuestions,
    required this.behavioralQuestions,
    required this.preparationPlan,
    required this.optimizedResume,
  });

  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    return AnalysisResult(
      matchScore: (json['matchScore'] is int)
          ? json['matchScore'] as int
          : int.tryParse(json['matchScore']?.toString() ?? '0') ?? 0,
      gaps: (json['gaps'] as List<dynamic>? ?? [])
          .map((e) => SkillItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      strengths: (json['strengths'] as List<dynamic>? ?? [])
          .map((e) => SkillItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      technicalQuestions: (json['technicalQuestions'] as List<dynamic>? ?? [])
          .map((e) => InterviewQuestion.fromJson(e as Map<String, dynamic>))
          .toList(),
      behavioralQuestions: (json['behavioralQuestions'] as List<dynamic>? ?? [])
          .map((e) => InterviewQuestion.fromJson(e as Map<String, dynamic>))
          .toList(),
      preparationPlan: (json['preparationPlan'] as List<dynamic>? ?? [])
          .map((e) => PlanWeek.fromJson(e as Map<String, dynamic>))
          .toList(),
      optimizedResume: OptimizedResume.fromJson(
          json['optimizedResume'] as Map<String, dynamic>? ?? {}),
    );
  }
}

class SkillItem {
  final String title;
  final String description;

  SkillItem({required this.title, required this.description});

  factory SkillItem.fromJson(Map<String, dynamic> json) {
    return SkillItem(
      title: _safeString(json['title']),
      description: _safeString(json['description']),
    );
  }
}

class InterviewQuestion {
  final String question;
  final String answer;
  // For behavioral questions (STAR)
  final String? situation;
  final String? task;
  final String? action;
  final String? result;

  InterviewQuestion({
    required this.question,
    required this.answer,
    this.situation,
    this.task,
    this.action,
    this.result,
  });

  factory InterviewQuestion.fromJson(Map<String, dynamic> json) {
    return InterviewQuestion(
      question: _safeString(json['question']),
      answer: _safeString(json['answer']),
      situation: json['situation'] != null ? _safeString(json['situation']) : null,
      task: json['task'] != null ? _safeString(json['task']) : null,
      action: json['action'] != null ? _safeString(json['action']) : null,
      result: json['result'] != null ? _safeString(json['result']) : null,
    );
  }

  bool get hasStar =>
      situation != null && task != null && action != null && result != null;
}

class PlanWeek {
  final String weekTitle;
  final String subtitle;
  final List<String> tasks;

  PlanWeek({
    required this.weekTitle,
    required this.subtitle,
    required this.tasks,
  });

  factory PlanWeek.fromJson(Map<String, dynamic> json) {
    return PlanWeek(
      weekTitle: _safeString(json['weekTitle']),
      subtitle: _safeString(json['subtitle']),
      tasks: (json['tasks'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }
}

class OptimizedResume {
  final String name;
  final String title;
  final String contact;
  final String summary;
  final List<String> skills;
  final List<ResumeExperience> experience;

  OptimizedResume({
    required this.name,
    required this.title,
    required this.contact,
    required this.summary,
    required this.skills,
    required this.experience,
  });

  factory OptimizedResume.fromJson(Map<String, dynamic> json) {
    return OptimizedResume(
      name: _safeString(json['name'], 'CANDIDATE'),
      title: _safeString(json['title'], 'PROFESSIONAL'),
      contact: _safeString(json['contact']),
      summary: _safeString(json['summary']),
      skills: (json['skills'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      experience: (json['experience'] as List<dynamic>? ?? [])
          .map((e) => ResumeExperience.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class ResumeExperience {
  final String role;
  final String company;
  final String dates;
  final String details;

  ResumeExperience({
    required this.role,
    required this.company,
    required this.dates,
    required this.details,
  });

  factory ResumeExperience.fromJson(Map<String, dynamic> json) {
    return ResumeExperience(
      role: _safeString(json['role']),
      company: _safeString(json['company']),
      dates: _safeString(json['dates']),
      details: _safeString(json['details']),
    );
  }
}
