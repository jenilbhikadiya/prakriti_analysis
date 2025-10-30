import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ai_analysis/ai_analysis_screen.dart';
import 'traits_info/traits_info_screen.dart';
import 'diet_chart/screens/diet_chart_screen.dart';
import 'data_flow/info_screen.dart';  // Updated import path

class ProfileScreen extends StatelessWidget {
  final Map<String, dynamic>? arguments; // Add arguments field

  ProfileScreen({this.arguments}); // Add constructor

  final List<String> traits = [
    "Skin", "Body Build", "Hair", "Eyes", "Mindset", "Memory", "Emotions",
    "Diet", "Sleep", "Energy", "Weather Preference", "Stress Response",
  ];

  final List<List<String>> doshaOptions = [
    ["Dry", "Oily", "Balanced"],
    ["Thin", "Muscular", "Heavier"],
    ["Dry/Thin", "Oily/Thinning", "Thick/Oily"],
    ["Small/Dull", "Medium/Bright", "Large/Calm"],
    ["Restless", "Intense", "Calm"],
    ["Forgetful", "Sharp", "Slow but long-term"],
    ["Anxious", "Angry", "Content"],
    ["Warm, dry", "Cold, spicy", "Light, sweet"],
    ["Light", "Moderate", "Deep"],
    ["Variable", "High bursts", "Steady"],
    ["Warm", "Cool", "Warm & dry"],
    ["Anxious", "Irritable", "Calm"],
  ];

  // Dosha color mapping
  final Map<String, Color> doshaColors = {
    "Vata": Colors.blue.shade200,
    "Pitta": Colors.red.shade200,
    "Kapha": Colors.green.shade200,
  };

  final Map<String, IconData> doshaIcons = {
    "Vata": Icons.air,
    "Pitta": Icons.local_fire_department,
    "Kapha": Icons.water_drop,
  };

  @override
  Widget build(BuildContext context) {
    final Map data = arguments ?? ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>; // Use arguments if provided
    final List<String?> answers = data['answers'];
    final String userName = data['name'];

    int vata = 0, pitta = 0, kapha = 0;
    List<String> myTraits = [];

    for (var ans in answers) {
      if (ans == null) {
        myTraits.add("Not answered");
        continue;
      }
      if (ans.contains("Vata")) vata++;
      if (ans.contains("Pitta")) pitta++;
      if (ans.contains("Kapha")) kapha++;
      final trait = ans.split('(')[0].trim();
      myTraits.add(trait);
    }

    String dominant = "Vata";
    if (pitta >= vata && pitta >= kapha) dominant = "Pitta";
    if (kapha >= vata && kapha >= pitta) dominant = "Kapha";

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: doshaColors[dominant],
        title: Text("Your Prakriti Analysis", 
          style: TextStyle(fontWeight: FontWeight.w600)
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline),
            tooltip: "View Data Flow",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DFDScreen()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.delete_forever),
            tooltip: "Clear Profile",
            onPressed: () async {
              // Show confirmation dialog
              bool? confirm = await showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text("Clear Profile?"),
                  content: Text("This will delete your quiz results. Are you sure?"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text("Clear"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              );
              
              if (confirm ?? false) {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                await prefs.remove('quizCompleted');
                await prefs.remove('userName');
                await prefs.remove('answers');
                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
              }
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              doshaColors[dominant]!,
              Colors.white,
            ],
            stops: [0.0, 0.3],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Profile Summary Card
              Card(
                elevation: 8,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: doshaColors[dominant],
                        child: Icon(doshaIcons[dominant], size: 40, color: Colors.white),
                      ),
                      SizedBox(height: 16),
                      Text(
                        userName,
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Dominant Prakriti: $dominant",
                        style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                      ),
                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildDoshaScore("Vata", vata),
                          _buildDoshaScore("Pitta", pitta),
                          _buildDoshaScore("Kapha", kapha),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              // New AI Analysis button
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                child: Material(
                  elevation: 8,
                  shadowColor: Theme.of(context).primaryColor.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AiAnalysisScreen(
                            dominantDosha: dominant,
                            doshaScores: {
                              'Vata': vata,
                              'Pitta': pitta,
                              'Kapha': kapha,
                            },
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).primaryColor,
                            Color(0xFF30D5C8), // Turquoise shade
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.psychology,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              SizedBox(width: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'AI Analysis',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Get detailed insights',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),
              // Diet Chart button
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                child: Material(
                  elevation: 8,
                  shadowColor: Colors.orange.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DietChartScreen(dominantDosha: dominant),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.orange,
                            Colors.deepOrange,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.restaurant_menu,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              SizedBox(width: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Diet Chart',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'View dietary recommendations',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),
              // Discover Doshas button
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                child: Material(
                  elevation: 8,
                  shadowColor: Colors.deepPurple.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => TraitsInfoScreen()),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.deepPurple,
                            Colors.purple,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.auto_awesome,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              SizedBox(width: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Discover Doshas',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Learn about Ayurvedic traits',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
              // Section Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
                child: Text(
                  "Your Traits Analysis",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              // Traits List
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: traits.length,
                itemBuilder: (context, i) {
                  String dosha = "Vata";
                  if (myTraits[i].contains("Pitta")) dosha = "Pitta";
                  if (myTraits[i].contains("Kapha")) dosha = "Kapha";
                  if (myTraits[i] == "Not answered") dosha = "Vata";

                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => _showTraitDetails(context, i, traits[i], myTraits[i], doshaOptions[i]),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            colors: [
                              doshaColors[dosha]!.withOpacity(0.2),
                              Colors.white,
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: doshaColors[dosha],
                            child: Icon(doshaIcons[dosha], color: Colors.white),
                          ),
                          title: Text(traits[i], style: TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(myTraits[i]),
                          trailing: Icon(Icons.arrow_forward_ios, size: 16),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDoshaScore(String dosha, int score) {
    return Column(
      children: [
        Text(
          dosha,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 4),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: doshaColors[dosha]?.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            "$score",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: doshaColors[dosha]?.withOpacity(0.8),
            ),
          ),
        ),
      ],
    );
  }

  void _showTraitDetails(BuildContext context, int index, String trait, String selected, List<String> options) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(trait, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text("Your Choice:", style: TextStyle(fontSize: 16, color: Colors.grey[600])),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(selected, style: TextStyle(fontSize: 18)),
            ),
            SizedBox(height: 16),
            Text("All Options:", style: TextStyle(fontSize: 16, color: Colors.grey[600])),
            SizedBox(height: 8),
            ...options.map((option) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text("• $option", style: TextStyle(fontSize: 16)),
            )).toList(),
          ],
        ),
      ),
    );
  }
}