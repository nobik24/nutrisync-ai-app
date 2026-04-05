# NutriSync AI

NutriSync AI is a smart, AI-powered diet assistant built using Flutter. The application combines both online and offline intelligence to deliver personalized nutrition guidance, meal planning, and dietary recommendations in a modern, interactive chat-based interface.

This project is designed to simulate a real-world intelligent assistant by integrating user data, contextual memory, and hybrid AI logic, making it significantly more advanced than typical static or rule-based applications.

---

## Overview

NutriSync AI allows users to input personal body details such as weight, height, body type, and dietary preferences. Based on this data, the system generates tailored meal plans, analyzes food intake, and provides actionable recommendations for achieving fitness goals such as fat loss or muscle gain.

The application operates using a hybrid architecture:

* An online AI model for dynamic, human-like responses
* A custom-built offline logic system as a fallback mechanism

This ensures reliability, responsiveness, and usability even in low or no internet conditions.

---

## Key Features

### 1. Hybrid AI System

The application intelligently switches between:

* Online AI (via OpenRouter API) for advanced, dynamic responses
* Offline AI logic for fallback when internet connectivity is unavailable

This dual-layer system ensures uninterrupted functionality and enhances user experience.

---

### 2. Personalized User Profiling

Users provide:

* Weight
* Height
* Body type (e.g., lean, mid, higher body fat)
* Dietary preference (vegetarian / non-vegetarian)

This data is continuously used to:

* Tailor responses
* Generate accurate meal plans
* Maintain contextual relevance in conversations

---

### 3. Context-Aware Memory System

The app includes a lightweight memory engine that tracks:

* User goals (fat loss, muscle gain)
* Recent food intake
* Dietary preferences

This allows the AI to:

* Maintain conversation continuity
* Provide context-aware recommendations
* Deliver a more human-like interaction experience

---

### 4. Intelligent Meal Planning

Users can request detailed meal plans that include:

* Structured breakdown (Breakfast, Lunch, Dinner, Snacks)
* Calorie estimates for each meal
* Suggestions aligned with dietary preferences
* Practical and locally relevant food options

---

### 5. Cheat Meal Analysis

The application includes a “cheat help” feature that:

* Analyzes junk food consumption
* Estimates calorie intake
* Suggests compensatory actions (exercise, dietary adjustments)
* Recommends healthier alternatives

---

### 6. Modern Chat-Based Interface

The UI is designed to mimic modern AI assistants:

* ChatGPT-style conversation flow
* Animated typing indicators
* Smooth message transitions
* Clean, neon-inspired visual design

---

### 7. Cross-Platform Support

Built with Flutter, the application supports:

* Android
* Web (via browser)
* Desktop (optional)

---

## Architecture

The project follows a modular structure:

* `chat_screen.dart`
  Handles UI, message flow, animations, and user interaction

* `online_ai.dart`
  Manages API communication with OpenRouter for real-time AI responses

* `ai_logic.dart`
  Contains offline logic for fallback responses

* `memory_service.dart`
  Stores and retrieves contextual user data

This separation ensures maintainability, scalability, and clean code organization.

---

## Tech Stack

* Flutter (Dart)
* OpenRouter API (for online AI)
* Custom rule-based logic (offline AI)
* Stateful UI with animations

---

## How It Works

1. User enters personal details during setup
2. Data is passed into the chat system
3. Each query is processed as follows:

   * Attempt response via online AI
   * If it fails, fallback to offline logic
4. Memory system updates context dynamically
5. AI generates structured, personalized responses

---

## Installation and Setup

1. Clone the repository:

   ```bash
   git clone https://github.com/YOUR_USERNAME/nutrisync-ai-app.git
   ```

2. Navigate to project directory:

   ```bash
   cd nutrisync-ai-app
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Add your OpenRouter API key:

   * Open `lib/services/online_ai.dart`
   * Replace:

     ```dart
     static const String apiKey = "ADD_YOUR_API_KEY_HERE";
     ```

5. Run the application:

   ```bash
   flutter run
   ```

---

## Security Note

The API key is not included in this repository. Users must provide their own key to enable online AI functionality. This ensures security and prevents misuse of credentials.

---

## Highlights

* Hybrid AI architecture combining reliability and intelligence
* Context-aware memory system for personalized interaction
* Clean and modern user interface with smooth animations
* Real-world application of AI in health and nutrition domain
* Designed with scalability and extensibility in mind

---

## Future Improvements

* Persistent memory storage (local database or cloud)
* User authentication and profile management
* Weekly and monthly meal planning
* Voice-based interaction
* Integration with fitness tracking APIs

---

## Author

Nobik Salhotra

---

## License

This project is for educational and portfolio purposes.
