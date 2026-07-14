import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/subject.dart';

class SubjectsProvider with ChangeNotifier {
  static const String _storageKey = 'student_subjects';
  final List<Subject> _subjects = [];
  bool _isLoading = true;

  SubjectsProvider() {
    _loadFromPrefs();
  }

  List<Subject> get subjects => List.unmodifiable(_subjects);
  bool get isLoading => _isLoading;

  // Add a new subject
  Future<void> addSubject(String name, int mark) async {
    final subject = Subject(name: name, mark: mark);
    _subjects.add(subject);
    notifyListeners();
    await _saveToPrefs();
  }

  // Remove a subject
  Future<void> removeSubject(int index) async {
    if (index >= 0 && index < _subjects.length) {
      _subjects.removeAt(index);
      notifyListeners();
      await _saveToPrefs();
    }
  }

  // Save to local device cache (SharedPreferences)
  Future<void> _saveToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String jsonStringList = jsonEncode(
        _subjects.map((s) => s.toJson()).toList(),
      );
      await prefs.setString(_storageKey, jsonStringList);
    } catch (e) {
      debugPrint('Error saving subjects to cache: $e');
    }
  }

  // Load from local device cache (SharedPreferences)
  Future<void> _loadFromPrefs() async {
    _isLoading = true;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? jsonStringList = prefs.getString(_storageKey);
      if (jsonStringList != null) {
        final List<dynamic> decodedList = jsonDecode(jsonStringList) as List<dynamic>;
        _subjects.clear();
        _subjects.addAll(
          decodedList.map((item) => Subject.fromJson(item as Map<String, dynamic>)),
        );
      }
    } catch (e) {
      debugPrint('Error loading subjects from cache: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Helper calculations using .map() and .where() to satisfy requirements
  int get totalSubjects => _subjects.length;

  double get averageMark {
    if (_subjects.isEmpty) return 0.0;
    // Using .map() to extract marks and .fold() to sum them
    final totalMarks = _subjects.map((s) => s.mark).fold(0, (sum, mark) => sum + mark);
    return totalMarks / _subjects.length;
  }

  String get overallGrade {
    final avg = averageMark.round();
    if (avg >= 80) return 'A';
    if (avg >= 65) return 'B';
    if (avg >= 50) return 'C';
    return 'F';
  }

  // Using .where() to filter passing subjects (marks >= 50)
  List<Subject> get passingSubjects {
    return _subjects.where((s) => s.mark >= 50).toList();
  }

  // Using .where() to filter failing subjects
  List<Subject> get failingSubjects {
    return _subjects.where((s) => s.mark < 50).toList();
  }
}
