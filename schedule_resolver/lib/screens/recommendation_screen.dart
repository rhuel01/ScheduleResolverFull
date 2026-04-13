import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/ai_schedule_service.dart';

class RecommendationScreen extends StatelessWidget {
  const RecommendationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final aiService = Provider.of<AiScheduleService>(context);
    final analysis = aiService.currentAnalysis;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Recommendation'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      backgroundColor: theme.colorScheme.background,
      body: analysis == null
          ? const Center(
              child: Text(
                'No recommendation generated yet.\nPlease go back and click "Resolve Conflicts".',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildSection(
                    'Detected Conflicts',
                    analysis.conflicts,
                    const Color(0xFFFFD1D1), // Soft Red
                    const Color(0xFF8B0000), // Dark Red
                    Icons.warning_amber_rounded,
                  ),
                  const SizedBox(height: 16),
                  _buildSection(
                    'Ranked Tasks',
                    analysis.rankedTasks,
                    const Color(0xFFD1E8FF), // Soft Blue
                    const Color(0xFF003366), // Dark Blue
                    Icons.format_list_numbered,
                  ),
                  const SizedBox(height: 16),
                  _buildSection(
                    'Recommended Schedule',
                    analysis.recommendedSchedule,
                    const Color(0xFFD1FFD1), // Soft Green
                    const Color(0xFF006400), // Dark Green
                    Icons.calendar_today,
                  ),
                  const SizedBox(height: 16),
                  _buildSection(
                    'Explanation',
                    analysis.explanation,
                    const Color(0xFFFFE6D1), // Soft Orange
                    const Color(0xFF8B4513), // Saddle Brown
                    Icons.lightbulb_outline,
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSection(
      String title, String content, Color bgColor, Color textColor, IconData icon) {
    return Card(
      color: bgColor,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 28, color: textColor),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Divider(thickness: 1.2),
            ),
            Text(
              content,
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
                color: textColor.withOpacity(0.9),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
