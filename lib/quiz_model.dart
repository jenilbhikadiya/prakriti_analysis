class QuizQuestion {
  final String question;
  final List<String> options; // Vata, Pitta, Kapha

  QuizQuestion({required this.question, required this.options});
}

List<QuizQuestion> questions = [
  QuizQuestion(
    question: "What is your skin type?",
    options: ["Dry (Vata)", "Oily (Pitta)", "Balanced (Kapha)"],
  ),
  QuizQuestion(
    question: "What is your body build?",
    options: ["Thin (Vata)", "Muscular (Pitta)", "Heavier (Kapha)"],
  ),
  QuizQuestion(
    question: "What is your hair type?",
    options: ["Dry/Thin (Vata)", "Oily/Thinning (Pitta)", "Thick/Oily (Kapha)"],
  ),
  QuizQuestion(
    question: "What are your eyes like?",
    options: ["Small/Dull (Vata)", "Medium/Bright (Pitta)", "Large/Calm (Kapha)"],
  ),
  QuizQuestion(
    question: "How is your general mindset?",
    options: ["Restless (Vata)", "Intense (Pitta)", "Calm (Kapha)"],
  ),
  QuizQuestion(
    question: "How is your memory?",
    options: ["Forgetful (Vata)", "Sharp (Pitta)", "Slow but long-term (Kapha)"],
  ),
  QuizQuestion(
    question: "What are your emotional tendencies?",
    options: ["Anxious (Vata)", "Angry (Pitta)", "Content (Kapha)"],
  ),
  QuizQuestion(
    question: "What type of food do you prefer?",
    options: ["Warm, dry (Vata)", "Cold, spicy (Pitta)", "Light, sweet (Kapha)"],
  ),
  QuizQuestion(
    question: "How is your sleep?",
    options: ["Light (Vata)", "Moderate (Pitta)", "Deep (Kapha)"],
  ),
  QuizQuestion(
    question: "How are your energy levels?",
    options: ["Variable (Vata)", "High bursts (Pitta)", "Steady (Kapha)"],
  ),
  QuizQuestion(
    question: "Which weather do you prefer?",
    options: ["Warm (Vata)", "Cool (Pitta)", "Warm & dry (Kapha)"],
  ),
  QuizQuestion(
    question: "How do you respond to stress?",
    options: ["Anxious (Vata)", "Irritable (Pitta)", "Calm (Kapha)"],
  ),
];
