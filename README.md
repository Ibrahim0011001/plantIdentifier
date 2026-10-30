# 🌿 Plant Identifier

**An AI-powered Flutter application for plant identification and toxicity analysis.**

## 📱 About the Project

Plant Identifier is a mobile application built with Flutter that helps users analyze plants through images using an AI-powered API.

The application provides plant toxicity information, analysis confidence, and safety advice to help users make more informed decisions.

## ✨ Features

- User authentication (Login & Sign Up).
- Capture or select plant images.
- AI-powered plant image analysis.
- Display plant toxicity status.
- Show analysis confidence percentage.
- Display toxic and non-toxic percentages.
- Provide safety advice based on analysis results.
- Save previous plant analyses.
- Community section.
- Location detection and map functionality.
- Account and application settings.

## 🛠️ Technologies Used

- **Flutter & Dart** – Mobile application development.
- **BLoC / Cubit** – State management.
- **Firebase Authentication** – User authentication.
- **Cloud Firestore** – Cloud database.
- **HTTP** – API communication.
- **Image Picker** – Image selection.
- **GoRouter** – Navigation.
- **Flutter Map** – Map integration.
- **Geolocator** – Location services.

## 🤖 AI Integration

The application integrates with an AI-powered API to analyze plant images.

**API Endpoint:**

`https://safia-05-plantguard-binary.hf.space/identify`

The analysis response includes:

- Plant status.
- Poisonous or non-poisonous classification.
- Confidence percentage.
- Toxic percentage.
- Non-toxic percentage.
- Safety advice.

## 📂 Project Structure

```text
lib/
├── core/
│   ├── constants/
│   ├── cubit/
│   ├── routing/
│   ├── services/
│   ├── utils/
│   └── widgets/
│
├── features/
│   ├── auth/
│   ├── community/
│   └── home/
│
├── main.dart
└── splash_screen.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code

### Installation

1. Clone the repository:

```bash
git clone https://github.com/Ibrahim0011001/plantIdentifier.git
```

2. Navigate to the project directory:

```bash
cd plantIdentifier
```

3. Install dependencies:

```bash
flutter pub get
```

4. Configure the required Firebase settings.

5. Run the application:

```bash
flutter run
```

## 👨‍💻 Developer

**Ebraheem Mohamed**

GitHub: [Ibrahim0011001](https://github.com/Ibrahim0011001)

---

*Developed with Flutter, Dart, and AI integration.*
