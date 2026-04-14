# Study Spark ⚡️

**Study Spark** is a modern, premium educational mobile application designed to simplify learning for high school and university students. Focusing on Core STEM subjects—**Math, Physics, and Chemistry**—it provides a sleek, interactive environment for reviewing theory, referencing formulas, and testing knowledge.

![App Icon](assets/images/logo.png)

## 🚀 Key Features

- **Discovery Deck**: An interactive, randomized flashcard experience with smooth 3D flip animations to boost memorization across all STEM subjects.
- **Interactive Subject Modules**: Deep dive into Math, Physics, and Chemistry with curated content.
- **Smart Progress Tracking**: 
    - **Lesson Persistence**: Automatically tracks which topics you've read (e.g., "3 / 5 lessons read").
    - **Quiz Achievements**: Marks quizzes as completed permanently, even if you retake them for practice.
- **Formula Reference**: A searchable library of essential academic formulas.
- **Flashcards**: Interactive study cards for quick memorization.
- **Daily Quizzes**: Subject-specific tests to validate your understanding with immediate feedback.
- **Premium Aesthetics**:
    - **Dynamic Greetings**: personalized "Good Morning/Evening" messages based on your time.
    - **Tactile Feedback**: Custom scale-on-press animations for a physical, high-end feel.
    - **Gradient UI**: Modern, Material 3 design with vibrant, harmonious color palettes.

## 🛠 Tech Stack

- **Framework**: [Flutter](https://flutter.dev)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Local Storage**: [Shared Preferences](https://pub.dev/packages/shared_preferences)
- **Design System**: Material 3 with Custom Animations

## 📦 Getting Started

### Prerequisites
- Flutter SDK (Latest Stable)
- Android Studio / VS Code with Flutter extension
- An iOS or Android emulator/device

### Installation
1. **Clone the repository**:
   ```bash
   git clone https://github.com/yourusername/study_spark.git
   cd study_spark
   ```
2. **Install dependencies**:
   ```bash
   flutter pub get
   ```
3. **Run the app**:
   ```bash
   flutter run
   ```

## 📂 Project Structure

- `lib/providers/`: State management and persistence logic.
- `lib/screens/tabs/`: Individual subject-specific screens (Home, Topics, Formulas, etc.).
- `lib/widgets/`: Reusable UI components like `SubjectCard` and `SummaryTile`.
- `lib/data/`: Centralized study content and subject definitions.
- `assets/images/`: App icons and visual assets.

