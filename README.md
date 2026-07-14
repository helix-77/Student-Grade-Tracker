# Student Grade Tracker App

A modern, highly polished Flutter application designed to track student subjects, grades, and cumulative academic performance. It features a custom glassmorphism design, local device persistence, dynamic navigation, and clean state management.

---

## 🌟 Key Features

1. **Academic Dashboard Overview**: Get real-time stats on your average marks, total subjects, passing lists, and re-examinations.
2. **Interactive Grade List**: A clean, scrollable list of all subjects displaying names, marks, and color-coded grade badges (A, B, C, F) with swipe-to-delete support.
3. **Smart Enrollment Form**: Quick validation checks for empty subject fields and invalid score entries (outside the 0–100 range).
4. **Frosted Glass (Glassmorphism) Visuals**: Sleek dark space styling utilizing BackdropFilter blur overlays, translucent fields, glowing ambient nodes, and custom indicators.
5. **Local Device Persistence**: Automatically cache and synchronize data to your local device storage so data persists across application reboots.
6. **Provider State Management**: Implements clean state architecture with zero `setState` statements, relying entirely on Provider notifications.
7. **Adaptive Theming**: Custom dark and light themes (built from scratch, referencing no default platform styles) toggled live via the AppBar.

---

## ⚙️ Grade Threshold Guide

Scoring grade outcomes are calculated dynamically based on marks:
- **A Grade**: Marks $\ge 80$ (Emerald Green badge)
- **B Grade**: Marks $\ge 65$ and $< 80$ (Blue badge)
- **C Grade**: Marks $\ge 50$ and $< 65$ (Amber Yellow badge)
- **F Grade**: Marks $< 50$ (Crimson Red badge)

---

## 🚀 Running the Application

### Prerequisites
Make sure you have the [Flutter SDK installed](https://docs.flutter.dev/get-started/install).

### Steps
1. Clone the repository and navigate to the project directory:
   ```bash
   cd "Assignment 2"
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Launch the application:
   ```bash
   flutter run
   ```

---

## 🧪 Running Tests & Diagnostics

To run the unit test suites and verify grade bracket mapping:
```bash
flutter test
```

To run structural static analyzers:
```bash
dart analyze
```
