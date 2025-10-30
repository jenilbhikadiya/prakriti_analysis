import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Import shared_preferences
import 'quiz_model.dart';

class QuizScreen extends StatefulWidget {
  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentIndex = -1; // Start with -1 to show name input first
  List<String?> selectedAnswers = List.filled(questions.length, null);
  final TextEditingController nameController = TextEditingController();

  void _goToNext() async { // Make it async
    if (currentIndex < questions.length - 1) {
      setState(() => currentIndex++);
    } else {
      // Save quiz completion status and answers
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('quizCompleted', true);
      await prefs.setString('userName', nameController.text.trim());
      await prefs.setStringList('answers', selectedAnswers.map((e) => e ?? '').toList());

      Navigator.pushNamed(
        context,
        '/profile',
        arguments: {
          'name': nameController.text.trim(),
          'answers': selectedAnswers,
        },
      );
    }
  }

  void _goToPrevious() {
    if (currentIndex > -1) {
      setState(() => currentIndex--);
    }
  }

  void _selectAnswer(String answer) {
    setState(() => selectedAnswers[currentIndex] = answer);
  }

  @override
  Widget build(BuildContext context) {
    if (currentIndex == -1) {
      return Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Theme.of(context).primaryColor.withOpacity(0.1), Colors.white],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome to\nPrakriti Quiz",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Discover your unique mind-body constitution",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 48),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        hintText: "Enter your name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.transparent,
                        contentPadding: EdgeInsets.all(20),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: nameController.text.trim().isEmpty
                          ? null
                          : () => setState(() => currentIndex = 0),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: nameController.text.trim().isEmpty
                            ? Colors.grey[300]
                            : Theme.of(context).primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 2,
                        foregroundColor: Colors.white, // Add this line
                      ),
                      child: Text(
                        "Start Quiz",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: nameController.text.trim().isEmpty 
                              ? Colors.grey[600] 
                              : Colors.white, // Explicit text color
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final question = questions[currentIndex];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Theme.of(context).primaryColor.withOpacity(0.1), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (currentIndex > 0)
                      IconButton(
                        icon: Icon(Icons.arrow_back_ios),
                        onPressed: _goToPrevious,
                      ),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: (currentIndex + 1) / questions.length,
                        backgroundColor: Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      "${currentIndex + 1}/${questions.length}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 32),
                Text(
                  question.question,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 32),
                Expanded(
                  child: ListView.separated(
                    itemCount: question.options.length,
                    separatorBuilder: (context, index) => SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final option = question.options[index];
                      final isSelected = selectedAnswers[currentIndex] == option;
                      return InkWell(
                        onTap: () => _selectAnswer(option),
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected
                                  ? Theme.of(context).primaryColor
                                  : Colors.grey[300]!,
                              width: 2,
                            ),
                            color: isSelected
                                ? Theme.of(context).primaryColor.withOpacity(0.1)
                                : Colors.white,
                          ),
                          padding: EdgeInsets.all(20),
                          child: Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isSelected
                                        ? Theme.of(context).primaryColor
                                        : Colors.grey[400]!,
                                    width: 2,
                                  ),
                                  color: isSelected
                                      ? Theme.of(context).primaryColor
                                      : Colors.white,
                                ),
                                child: isSelected
                                    ? Icon(
                                        Icons.check,
                                        size: 16,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                              SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  option,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight:
                                        isSelected ? FontWeight.w600 : FontWeight.normal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: selectedAnswers[currentIndex] != null ? _goToNext : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedAnswers[currentIndex] != null
                          ? Theme.of(context).primaryColor
                          : Colors.grey[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 2,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      currentIndex == questions.length - 1 ? "Complete Quiz" : "Next Question",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: selectedAnswers[currentIndex] != null 
                            ? Colors.white 
                            : Colors.grey[600],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

