import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subjects_provider.dart';
import '../widgets/glass_card.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  Color _getOverallGradeColor(String grade) {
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
    final total = provider.totalSubjects;
    final average = provider.averageMark;
    final overall = provider.overallGrade;
    
    // Using provider's getter which uses .where() to filter passing subjects
    final passing = provider.passingSubjects.length;
    final failing = provider.failingSubjects.length;

    // Design System configurations
    final gradeColor = _getOverallGradeColor(overall);
    final width = MediaQuery.of(context).size.width;
    final isTablet = width > 600;

    if (total == 0) {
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
                  Icons.analytics_outlined,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'No Analytics Available',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Add subject details first to view aggregate score sheets and overall performance stats.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(18.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          
          // Overall Grade Header Card (Immersive hero display)
          GlassCard(
            padding: const EdgeInsets.all(22.0),
            child: Column(
              children: [
                Text(
                  'OVERALL PERFORMANCE',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.0,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 18),
                
                // Huge glowing grade badge
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: gradeColor.withValues(alpha: 0.12),
                    border: Border.all(
                      color: gradeColor.withValues(alpha: 0.4),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: gradeColor.withValues(alpha: 0.2),
                        blurRadius: 18,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    overall,
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      color: gradeColor,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                
                Text(
                  'Class average is calculated dynamically from current scores.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                      ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 18),
          
          // Performance Metrics section title
          Text(
            'Academic Performance',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 12),

          // Statistics Grid (Responsive layout)
          GridView.count(
            crossAxisCount: isTablet ? 4 : 2,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.45,
            children: [
              _buildStatTile(
                context: context,
                title: 'Total Subjects',
                value: '$total',
                icon: Icons.menu_book_rounded,
                color: Theme.of(context).colorScheme.primary,
              ),
              _buildStatTile(
                context: context,
                title: 'Average Mark',
                value: '${average.toStringAsFixed(1)}%',
                icon: Icons.percent_rounded,
                color: Theme.of(context).colorScheme.secondary,
              ),
              _buildStatTile(
                context: context,
                title: 'Passed List',
                value: '$passing',
                icon: Icons.verified_user_rounded,
                color: const Color(0xFF10B981), // Green
              ),
              _buildStatTile(
                context: context,
                title: 'Needs Re-exam',
                value: '$failing',
                icon: Icons.warning_amber_rounded,
                color: const Color(0xFFEF4444), // Red
              ),
            ],
          ),
          
          const SizedBox(height: 18),
          
          // Score Distribution Summary Card
          GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PASSING RATE',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                
                // Progress bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    height: 8,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white.withValues(alpha: 0.06)
                        : Colors.black.withValues(alpha: 0.06),
                    child: FractionallySizedBox(
                      widthFactor: total == 0 ? 0.0 : passing / total,
                      alignment: Alignment.centerLeft,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF3B82F6), Color(0xFF10B981)],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Passing: ${(total == 0 ? 0 : (passing / total) * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '$passing of $total subjects passed',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 12,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 100), // Spacing for bottom navbar overlay
        ],
      ),
    );
  }

  Widget _buildStatTile({
    required BuildContext context,
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return GlassCard(
      padding: const EdgeInsets.all(10.0),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 15),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
              ),
              const SizedBox(height: 1),
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
