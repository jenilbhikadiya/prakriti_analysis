import 'package:flutter/material.dart';
import 'dart:math' as math;

class AiAnalysisScreen extends StatefulWidget {
  final String dominantDosha;
  final Map<String, int> doshaScores;

  AiAnalysisScreen({
    required this.dominantDosha,
    required this.doshaScores,
  });

  @override
  _AiAnalysisScreenState createState() => _AiAnalysisScreenState();
}

class _AiAnalysisScreenState extends State<AiAnalysisScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final Map<String, Map<String, dynamic>> doshaAnalysis = {
    "Vata": {
      "personality": "You embody the energy of movement and change. Your creative and quick-thinking nature makes you naturally adaptable and enthusiastic about new experiences. Your mind is particularly active and full of innovative ideas.",
      "health": "Your body type requires special attention to maintaining balance through regular routines and staying warm. Grounding exercises are particularly beneficial for your constitution.",
      "recommendations": "• Establish consistent daily routines\n• Practice meditation and yoga\n• Favor warm, nourishing, and oily foods\n• Stay well-hydrated with warm beverages\n• Avoid excessive travel and irregular schedules\n• Get regular massage therapy\n• Keep warm and protected from cold winds",
      "lifestyle": "• Maintain regular sleep schedule (10pm-6am)\n• Practice gentle exercises\n• Avoid overstimulation\n• Create a calm environment",
      "exercise": "• Gentle yoga\n• Walking in nature\n• Swimming in warm water\n• Tai Chi",
      "challenges": "• Anxiety and worry\n• Irregular digestion\n• Cold hands and feet\n• Light sleep\n• Dry skin",
      "strengths": "• Creativity\n• Quick learning\n• Flexibility\n• Enthusiasm\n• Social connection",
    },
    "Pitta": {
      "personality": "You are intelligent, focused, and naturally leadership-oriented. You have a sharp mind and strong determination.",
      "health": "Balance is key - avoid overheating and excessive competition. Practice cooling activities.",
      "recommendations": "• Engage in moderate exercise\n• Practice relaxation techniques\n• Favor cooling foods\n• Avoid excessive sun exposure\n• Maintain work-life balance",
      "lifestyle": "• Follow a regular daily routine\n• Avoid skipping meals\n• Stay cool during hot weather\n• Make time for relaxation\n• Practice mindfulness",
      "exercise": "• Swimming\n• Moonlight walks\n• Moderate yoga\n• Cycling\n• Team sports",
      "challenges": "• Impatience\n• Overheating\n• Acid reflux\n• Skin sensitivity\n• Competitiveness",
      "strengths": "• Leadership\n• Intelligence\n• Focus\n• Courage\n• Efficiency",
    },
    "Kapha": {
      "personality": "You are stable, compassionate, and naturally grounded. You have excellent stamina and strong immunity.",
      "health": "Focus on staying active and avoiding stagnation. Embrace variety and stimulation.",
      "recommendations": "• Regular exercise, especially in the morning\n• Try new activities\n• Favor light, warming foods\n• Practice energizing breathing exercises\n• Maintain social connections",
      "lifestyle": "• Wake up early (before 6am)\n• Stay active throughout the day\n• Avoid afternoon naps\n• Keep a varied routine\n• Engage in mental stimulation",
      "exercise": "• Vigorous yoga\n• Running\n• High-intensity training\n• Dynamic sports\n• Mountain hiking",
      "challenges": "• Lethargy\n• Weight gain\n• Resistance to change\n• Oversleeping\n• Congestion",
      "strengths": "• Stability\n• Endurance\n• Calmness\n• Loyalty\n• Compassion",
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.teal.shade900,
              Colors.blue.shade900,
            ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            physics: BouncingScrollPhysics(),
            slivers: [
              _buildAnimatedHeader(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAIGreeting(),
                      SizedBox(height: 24),
                      _buildDoshaDistributionChart(),
                      SizedBox(height: 24),
                      _buildDetailedAnalysis(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedHeader() {
    return SliverAppBar(
      expandedHeight: 200,
      floating: false,
      pinned: true,
      backgroundColor: Colors.transparent,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          'AI Prakriti Analysis',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                offset: Offset(0, 2),
                blurRadius: 4.0,
                color: Colors.black.withOpacity(0.5),
              ),
            ],
          ),
        ),
        background: Stack(
          children: [
            _buildPulsingAnimation(),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPulsingAnimation() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: CircleWavePainter(
            _controller.value,
            color: Colors.white.withOpacity(0.3),
          ),
          child: Container(),
        );
      },
    );
  }

  Widget _buildAIGreeting() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.psychology,
                color: Colors.white,
                size: 24,
              ),
              SizedBox(width: 12),
              Text(
                'AI Analysis Results',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            'Based on your responses, I\'ve analyzed your Prakriti (body constitution) and identified your dominant dosha as ${widget.dominantDosha}.',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDoshaDistributionChart() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Dosha Distribution",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            ...widget.doshaScores.entries.map((entry) {
              final percentage = (entry.value / widget.doshaScores.values.reduce((a, b) => a + b) * 100).toStringAsFixed(1);
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(entry.key),
                      ),
                      Expanded(
                        flex: 8,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: double.parse(percentage) / 100,
                            minHeight: 20,
                            backgroundColor: Colors.grey[200],
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Text("$percentage%"),
                    ],
                  ),
                  SizedBox(height: 8),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailedAnalysis() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildAnalysisCard(
          title: "Personality Analysis",
          content: doshaAnalysis[widget.dominantDosha]!["personality"]!,
          icon: Icons.psychology,
          context: context,  // Pass context here
        ),
        SizedBox(height: 16),
        _buildAnalysisCard(
          title: "Health Insights",
          content: doshaAnalysis[widget.dominantDosha]!["health"]!,
          icon: Icons.favorite,
          context: context,  // Pass context here
        ),
        SizedBox(height: 16),
        _buildAnalysisCard(
          title: "Personalized Recommendations",
          content: doshaAnalysis[widget.dominantDosha]!["recommendations"]!,
          icon: Icons.lightbulb,
          context: context,  // Pass context here
        ),
        SizedBox(height: 16),
        _buildLifestyleSection(),
        SizedBox(height: 16),
        _buildExerciseSection(),
        SizedBox(height: 16),
        _buildChallengesStrengthsSection(),
      ],
    );
  }

  Widget _buildAnalysisCard({
    required String title,
    required String content,
    required IconData icon,
    required BuildContext context,  // Add context parameter
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).primaryColor),
                SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Divider(height: 24),
            Text(
              content,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLifestyleSection() {
    final lifestyle = doshaAnalysis[widget.dominantDosha]!["lifestyle"] as String;
    return _buildSection(
      title: "Lifestyle Recommendations",
      content: lifestyle,
      icon: Icons.nature_people,
    );
  }

  Widget _buildExerciseSection() {
    final exercise = doshaAnalysis[widget.dominantDosha]!["exercise"] as String;
    return _buildSection(
      title: "Exercise Recommendations",
      content: exercise,
      icon: Icons.fitness_center,
    );
  }

  Widget _buildChallengesStrengthsSection() {
    final challenges = doshaAnalysis[widget.dominantDosha]!["challenges"] as String;
    final strengths = doshaAnalysis[widget.dominantDosha]!["strengths"] as String;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSection(
          title: "Common Challenges",
          content: challenges,
          icon: Icons.warning,
        ),
        SizedBox(height: 16),
        _buildSection(
          title: "Inherent Strengths",
          content: strengths,
          icon: Icons.star,
        ),
      ],
    );
  }

  Widget _buildSection({
    required String title,
    required String content,
    required IconData icon,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).primaryColor),
                SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Divider(height: 24),
            Text(
              content,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Add this new class for the pulsing animation
class CircleWavePainter extends CustomPainter {
  final double progress;
  final Color color;

  CircleWavePainter(this.progress, {required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = math.sqrt(size.width * size.width + size.height * size.height) / 2;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    for (var i = 0; i < 3; i++) {
      final radius = maxRadius * ((progress + i / 3) % 1);
      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(CircleWavePainter oldDelegate) => true;
}