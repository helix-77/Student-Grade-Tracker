import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subjects_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/glass_card.dart';

class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({super.key});

  Color _getGradeColor(String grade, BuildContext context) {
    switch (grade) {
      case 'A':
        return const Color(0xFF10B981); // Emerald Green
      case 'B':
        return const Color(0xFF3B82F6); // Blue
      case 'C':
        return const Color(0xFFF59E0B); // Amber
      default:
        return const Color(0xFFEF4444); // Red (F)
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SubjectsProvider>(context);
    final subjects = provider.subjects;

    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (subjects.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.primaryContainer,
                ),
                child: Icon(
                  Icons.folder_open_rounded,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'No Subjects Added Yet',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Start by adding subjects and marks to calculate grades and average performance.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
                  themeProvider.changeIndex(0); // Go to Add Subject screen
                },
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add Your First Subject'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              const SizedBox(height: 100), // Reserve bottom space
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        // Top statistics overview strip
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Enrolled Subjects (${subjects.length})',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              Text(
                'Swipe left to delete',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        
        // Subject List
        Expanded(
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(left: 24, right: 24, top: 8, bottom: 100),
            itemCount: subjects.length,
            itemBuilder: (context, index) {
              final subject = subjects[index];
              final gradeColor = _getGradeColor(subject.grade, context);

              return Padding(
                padding: const EdgeInsets.only(bottom: 14.0),
                child: Dismissible(
                  key: ValueKey(subject), // Unique key based on instance/properties
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) {
                    provider.removeSubject(index);
                    
                    // Show undo/confirm toast
                    ScaffoldMessenger.of(context).clearSnackBars();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Deleted ${subject.name}',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onError,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        backgroundColor: Theme.of(context).colorScheme.error,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      ),
                    );
                  },
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24.0),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.error.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.delete_sweep_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  child: GlassCard(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                    borderRadius: 20,
                    child: Row(
                      children: [
                        // Left colored icon circle
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: gradeColor.withValues(alpha: 0.12),
                          ),
                          child: Icon(
                            Icons.school_rounded,
                            color: gradeColor,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 16),
                        
                        // Subject Name & Marks details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                subject.name,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Obtained Marks: ${subject.mark}/100',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                        
                        // Right Grade Badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: gradeColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: gradeColor.withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            subject.grade,
                            style: TextStyle(
                              color: gradeColor,
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
