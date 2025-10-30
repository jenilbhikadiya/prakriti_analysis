# Prakriti Analysis App

## Overview
The Prakriti Analysis App is a Flutter application designed to help users understand their Ayurvedic body constitution (Prakriti) through a series of quizzes and AI-generated analyses. The app provides personalized insights into the user's dominant dosha (Vata, Pitta, or Kapha) and offers recommendations for lifestyle, health, and diet based on their unique characteristics.

## Features
- **AI Analysis Screen**: Displays AI-generated analysis of the user's Prakriti, including personality traits, health insights, and personalized recommendations.
- **Diet Chart**: Provides a personalized diet chart based on the user's dominant dosha, helping them make informed dietary choices.
- **Traits Information**: Offers detailed information about various traits associated with different doshas, enhancing user understanding of Ayurvedic principles.
- **User Profile**: Displays the user's profile, including their dominant dosha and traits, with an aesthetically pleasing interface.

## Project Structure
```
prakriti_analysis
├── lib
│   ├── ai_analysis
│   │   └── ai_analysis_screen.dart
│   ├── diet_chart
│   │   ├── diet_chart_model.dart
│   │   └── diet_chart_screen.dart
│   ├── traits_info
│   │   └── traits_info_screen.dart
│   ├── profile_screen.dart
│   └── main.dart
├── pubspec.yaml
└── README.md
```

## Setup Instructions
1. **Clone the repository**:
   ```
   git clone <repository-url>
   ```
2. **Navigate to the project directory**:
   ```
   cd prakriti_analysis
   ```
3. **Install dependencies**:
   ```
   flutter pub get
   ```
4. **Run the application**:
   ```
   flutter run
   ```

## Dependencies
- Flutter SDK
- Shared Preferences
- Material Design components

## Contribution
Contributions are welcome! Please feel free to submit a pull request or open an issue for any suggestions or improvements.

## License
This project is licensed under the MIT License. See the LICENSE file for more details.