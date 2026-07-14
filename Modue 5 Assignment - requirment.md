
## Assignment: Student Grade Tracker App

**Assignment: Student Grade Tracker App**

Build a Flutter app where a student can add subjects with marks, see grades, and view a result summary. Submit as a single GitHub repository.

**What the app has:**

- 3 screens — Add Subject, Subject List, Summary
- A BottomNavigationBar to switch between screens
- Light/dark theme toggle in the AppBar

**Requirements:**

1. \-Create a Subject class with name and a private \_mark field. Add a grade getter that returns A (≥80), B (≥65), C (≥50), or F. *(Class 1, 3)*
2. \-Store subjects in a List\<Subject>. Use.map() or.where() at least once — for example to filter passing subjects. *(Class 2)*
3. \-Screen 1 — Add Subject: a form with subject name and mark fields. Validate that name is not empty and mark is between 0–100. *(Class 8)*
4. \-Screen 2 — Subject List: show all subjects in a ListView.builder. Each item shows name, mark, and grade. Swipe to delete using Dismissible. *(Class 6, 8)*
5. \-Screen 3 — Summary: show total subjects, average mark, and overall grade. Must update live when subjects are added or removed. *(Class 10)*
6. \-Add light and dark theme using custom ThemeData for each — no default themes. All colors must come from Theme.of(context), no hardcoded colors. *(Class 7)*
7. \-All state must be managed with Provider. No setState anywhere in the app. *(Class 10)*
8. \-Push to a public GitHub repo with at least 3 meaningful commits (feat:, fix:, docs:). Include a README explaining what the app does and how to run it. *(Class 4)*

**Before submitting, check:**

- \-Subject class has private mark field and grade getter
- .map() or.where() used at least once
- \-Form validates empty name and invalid marks
- Dismissible deletes subjects
- \-Both themes work and no colors are hardcoded
- \-Zero setState calls in the entire app
- \-GitHub repo is public with 3+ commits and a README

**Submit your GitHub link in the class group. The app must run with** **flutter run** **without errors.**

