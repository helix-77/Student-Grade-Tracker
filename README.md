# Student Grade Tracker App 🎓

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=flat-square&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=flat-square&logo=Dart&logoColor=white)](https://dart.dev)
[![Android](https://img.shields.io/badge/Android-3DDC84?style=flat-square&logo=android&logoColor=white)](https://www.android.com)
[![GitHub release](https://img.shields.io/github/v/release/helix-77/Student-Grade-Tracker?color=purple&style=flat-square)](https://github.com/helix-77/Student-Grade-Tracker/releases)

A modern, high-fidelity Flutter application built to help students track their academic subjects, marks, and grades. Features a premium glassmorphic visual style, persistent local storage, responsive tab navigation, and clean state management.

---

## 📸 App Preview

<img src="demo.gif" width="300" alt="Student Grade Tracker Demo">

---

## 📲 Download & Install

You can download the production-ready APK directly onto your Android device:

- **[📥 Download Student Grade Tracker (v1.0.0)](https://github.com/helix-77/Student-Grade-Tracker/releases/download/v1.0.0/app-release.apk)**

---

## ✨ Features

- **Three Integrated Screens**:
  - **Add Subject Form**: Input subject names and marks with robust validation checks (validates empty fields and locks marks to the `0-100` range).
  - **Subject List View**: Display all subjects in a clean list featuring custom score info, color-coded grade badges, and **Swipe-to-Delete** dismissal animations.
  - **Performance Summary**: Interactive dashboard showcasing total counts, average marks, dynamic grade progress indicators, and re-exam warnings.
- **Premium Glassmorphism Aesthetic**: Beautiful dark space and frosted light styling utilizing backdrop blurs, subtle borders, drop shadows, and glowing ambient background blobs.
- **Zero `setState` Architecture**: All widget properties and navigation states are managed via `Provider` to keep UI components stateless and lifecycle-optimized.
- **Persistent Storage**: Data is automatically cached to device cache memory using `shared_preferences`, keeping subjects saved on reload.
- **Dual theme support**: Built custom Light and Dark theme configs from scratch (zero default themes or hardcoded colors) which adapt dynamically to theme toggle actions.

---

## 🛠️ Grade Threshold Guide

Scoring grade outcomes are calculated dynamically based on marks:

- **A Grade**: Marks $\ge 80$ (Emerald Green badge)
- **B Grade**: Marks $\ge 65$ and $< 80$ (Blue badge)
- **C Grade**: Marks $\ge 50$ and $< 65$ (Amber Yellow badge)
- **F Grade**: Marks $< 50$ (Crimson Red badge)

---

## 🏗️ Technical Architecture

```
lib/
├── main.dart                  # App bootstrapper, layout overlays, and tab navigation
├── models/
│   └── subject.dart           # Subject model with private representation & json serialization
├── providers/
│   ├── subjects_provider.dart # Handles cache operations, average score, and passing calculations
│   └── theme_provider.dart    # Manages light/dark preferences and navigation tab indices
├── theme/
│   └── app_theme.dart         # Custom light & dark ThemeData and CustomColors extension
├── widgets/
│   └── glass_card.dart        # Reusable frosted glass wrapper layout
└── screens/
    ├── add_subject_screen.dart   # Validation forms for subject enrollment
    ├── subject_list_screen.dart  # ListView card cards list with Dismissibles
    └── summary_screen.dart       # Dashboard panels with progress charts and grids
```

---

## 🚀 Running the Application

### Prerequisites

Install the [Flutter SDK](https://docs.flutter.dev/get-started/install) on your development machine.

### Installation & Run Steps

1. Navigate to the project directory:

2. Pull required pub dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```

---

## 🧪 Diagnostics & Verification

To run unit and widget tests:

```bash
flutter test
```

To run the Dart static compiler analyzer:

```bash
dart analyze
```
