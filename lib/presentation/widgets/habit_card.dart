import 'package:flutter/material.dart';
import 'package:habit_garden/core/theme/app_colors.dart';
import 'package:habit_garden/domain/entities/habit.dart';
import 'package:habit_garden/presentation/widgets/garden_asset.dart';

class HabitCard extends StatelessWidget {
  const HabitCard({
    super.key,
    required this.habit,
    required this.isCompleted,
    required this.onTap,
    this.onLongPress,
  });

  final Habit habit;
  final bool isCompleted;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isCompleted
              ? AppColors.primary.withValues(alpha: 0.1)
              : Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isCompleted ? AppColors.primary : AppColors.border,
            width: isCompleted ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Completion checkbox
            _buildCheckbox(context),
            const SizedBox(width: 12),

            // Habit info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    habit.title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          decoration:
                              isCompleted ? TextDecoration.lineThrough : null,
                          color: isCompleted
                              ? AppColors.textMedium
                              : AppColors.textDark,
                        ),
                  ),
                  if (habit.description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      habit.description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textLight,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),

            // Plant indicator
            _buildPlantIndicator(context),

            // Consistency Score (primary metric)
            if (habit.consistencyScore30 > 0) ...[
              const SizedBox(width: 8),
              _buildConsistencyBadge(context),
            ],

            // Streak (small, secondary)
            if (habit.currentStreak > 0) ...[
              const SizedBox(width: 4),
              _buildStreakBadge(context),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCheckbox(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: isCompleted ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isCompleted ? AppColors.primary : AppColors.border,
          width: 2,
        ),
      ),
      child: isCompleted
          ? const Icon(Icons.check_rounded, color: Colors.white, size: 18)
          : null,
    );
  }

  Widget _buildPlantIndicator(BuildContext context) {
    return PlantStageAsset(
      stage: habit.plantStage,
      health: habit.plantHealth,
      size: 28,
      semanticLabel: 'Plant stage',
    );
  }

  Widget _buildConsistencyBadge(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '${habit.consistencyScore30}%',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
              fontSize: 11,
            ),
      ),
    );
  }

  Widget _buildStreakBadge(BuildContext context) {
    return Text(
      '${habit.currentStreak}d',
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.textLight,
            fontSize: 10,
          ),
    );
  }
}
