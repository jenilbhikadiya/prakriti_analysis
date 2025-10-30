# Prakriti Analysis App

## Overview
The Prakriti Analysis App is designed to provide users with personalized insights into their Ayurvedic body constitution (Prakriti) and dietary recommendations. The app analyzes user responses to a quiz and offers tailored advice based on their dominant dosha (Vata, Pitta, or Kapha).

## Features
- **AI Prakriti Analysis**: Users can receive an analysis of their Prakriti based on their quiz responses.
- **Personalized Diet Chart**: The app generates a diet chart tailored to the user's Prakriti, including meal types, ingredients, and portion sizes.
- **User-Friendly Interface**: The app features an attractive and intuitive UI, making it easy for users to navigate and access their analysis and recommendations.

## Project Structure
```
prakriti_analysis
├── lib
│   ├── diet_chart
│   │   ├── models
│   │   │   └── diet_chart_model.dart
│   │   ├── screens
│   │   │   └── diet_chart_screen.dart
│   │   └── widgets
│   │       ├── meal_card.dart
│   │       └── diet_recommendations.dart
│   ├── profile_screen.dart
│   └── ai_analysis
│       └── ai_analysis_screen.dart
├── pubspec.yaml
└── README.md
```

## Setup Instructions
1. Clone the repository:
   ```
   git clone <repository-url>
   ```
2. Navigate to the project directory:
   ```
   cd prakriti_analysis
   ```
3. Install the dependencies:
   ```
   flutter pub get
   ```
4. Run the app:
   ```
   flutter run
   ```

## Dependencies
- Flutter SDK
- Shared Preferences
- Any additional packages for UI enhancements (as specified in `pubspec.yaml`).

## Contribution
Contributions are welcome! Please feel free to submit a pull request or open an issue for any suggestions or improvements.

## License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.