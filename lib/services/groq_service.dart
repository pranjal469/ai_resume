import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/analysis_result.dart';

/// Service responsible for communicating with the Groq API.
/// The API key is passed in at construction time from the app config.
class GroqService {
  static const String _baseUrl = 'https://api.groq.com/openai/v1/chat/completions';
  static const String _model = 'llama-3.3-70b-versatile';

  final String apiKey;

  GroqService({required this.apiKey});

  /// Sends the resume and job description to Groq and returns a parsed [AnalysisResult].
  Future<AnalysisResult> analyzeResume({
    required String resumeText,
    required String jobDescription,
  }) async {
    final systemPrompt = _buildSystemPrompt();
    final userPrompt = _buildUserPrompt(resumeText, jobDescription);

    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': _model,
        'messages': [
          {'role': 'system', 'content': systemPrompt},
          {'role': 'user', 'content': userPrompt},
        ],
        'temperature': 0.7,
        'max_tokens': 4096,
        'response_format': {'type': 'json_object'},
      }),
    );

    if (response.statusCode != 200) {
      throw Exception(
          'GROQ API Error ${response.statusCode}: ${response.body}');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final content =
        body['choices'][0]['message']['content'] as String;

    final parsed = jsonDecode(content) as Map<String, dynamic>;
    return AnalysisResult.fromJson(parsed);
  }

  String _buildSystemPrompt() {
    return '''You are NEXUS, an elite AI resume analyst. You receive a candidate's resume and a target job description.

Your task is to perform a COMPREHENSIVE analysis and return a SINGLE JSON object with the following structure. Do NOT include any text outside the JSON.

{
  "matchScore": <integer 0-100>,
  "gaps": [
    {"title": "<skill or keyword>", "description": "<why it's missing and why it matters>"}
  ],
  "strengths": [
    {"title": "<skill or keyword>", "description": "<evidence from resume>"}
  ],
  "technicalQuestions": [
    {"question": "<technical interview question>", "answer": "<ideal answer strategy>"}
  ],
  "behavioralQuestions": [
    {"question": "<behavioral question>", "situation": "<example situation>", "task": "<the task>", "action": "<recommended action>", "result": "<expected result>", "answer": ""}
  ],
  "preparationPlan": [
    {"weekTitle": "<week theme>", "subtitle": "<brief goal>", "tasks": ["<specific action item>", "..."]}
  ],
  "optimizedResume": {
    "name": "<candidate name from resume>",
    "title": "<optimized professional title for target role>",
    "contact": "<contact info from resume>",
    "summary": "<3-4 bullet points as optimized professional summary>",
    "skills": ["<skill1>", "<skill2>", "..."],
    "experience": [
      {"role": "<title>", "company": "<company>", "dates": "<dates>", "details": "<3-4 bullet points optimized for the target job>"}
    ]
  }
}

RULES:
- matchScore should reflect how well the resume aligns with the job description.
- Provide 3-5 gaps and 3-5 strengths.
- Provide 5 technical questions and 4 behavioral questions, tailored to the job.
- Provide exactly 4 preparation plan weeks.
- The optimized resume should rewrite and enhance the original resume to better match the job description.
- All text should be professional, concise, and actionable.
- Return ONLY valid JSON. No markdown, no extra text.''';
  }

  String _buildUserPrompt(String resume, String jobDesc) {
    return '''=== CANDIDATE RESUME ===
$resume

=== TARGET JOB DESCRIPTION ===
$jobDesc

Analyze the resume against the job description and return the complete JSON analysis.''';
  }
}
