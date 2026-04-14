# Study Spark ⚡️

**Study Spark** is a premium educational mobile application designed to simplify learning for STEM students. Focusing on **Math, Physics, and Chemistry**, it provides a streamlined, feature-rich environment for reviewing academic theory and testing knowledge.

![App Icon](assets/images/logo.png)

## 🚀 Key Features

- **Discovery Deck**: An interactive, randomized flashcard experience featuring smooth 3D flip animations to boost memorization across all STEM subjects.
- **Interactive Subject Modules**: Deep dive into specialized content for Math, Physics, and Chemistry.
- **Comprehensive Formula Reference**: Fast-revision cards for essential academic formulas.
- **Bite-Sized Facts**: Quickly memorize key scientific principles with curated fact cards.
- **Subject-Specific Quizzes**: Validate your understanding with immediate feedback through integrated quizzes.
- **Mixed Subject Challenges**: Test your overall knowledge with randomized questions from across the entire curriculum.
- **Premium Aesthetics**:
    - **Gradient UI**: Modern, Material 3 design with vibrant, harmonious color palettes.
    - **Tactile Feedback**: Custom scale-on-press animations for a physical, high-end feel.

## 📸 Screenshots

| Home Screen | Discovery Deck | Quiz Mode |
| :---: | :---: | :---: |
| ![Home](screenshots/home.png) | ![Discovery](screenshots/discovery.png) | ![Quiz](screenshots/quiz.png) |

## 🎥 Video Demonstration
<video src="https://github.com/user-attachments/assets/a05a29c0-16bb-4b4e-8fc5-4ee87719fbbb" controls width="100%"></video>

## 🛠 Tech Stack

- **Framework**: [Flutter](https://flutter.dev)
- **Architecture**: Feature-Based Clean Architecture (InMemory Repository Pattern)
- **Design System**: Material 3 with Custom 3D Transformations

## 📦 Getting Started

### Prerequisites
- Flutter SDK (Latest Stable)
- Android Studio / VS Code with Flutter extension

### Installation
1. **Clone the repository**:
   ```bash
   git clone https://github.com/vladyslav-alisov/study-spark.git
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

- `lib/core/`: Application-wide configurations, themes, and global constants.
- `lib/features/home/`: Dashboard UI and main navigation entry point.
- `lib/features/study/`: Core content layer (formulas, facts) and subject-specific modules.
- `lib/features/quiz/`: Interactive testing logic and quiz result management.
- `lib/features/discovery/`: Randomized flashcard engine with 3D animation logic.
- `lib/main.dart`: App entry point and dependency injection setup.
