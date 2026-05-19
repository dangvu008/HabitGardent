import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_garden/core/assets/garden_assets.dart';
import 'package:habit_garden/core/theme/app_colors.dart';
import 'package:habit_garden/domain/entities/habit.dart';
import 'package:habit_garden/presentation/providers/habit_provider.dart';
import 'package:habit_garden/presentation/widgets/habit_card.dart';
import 'package:habit_garden/presentation/widgets/garden_asset.dart';

/// Time slots for grouping habits on the home screen.
enum TimeSlot {
  morning('Buoi sang', '🌅', 5, 12),
  afternoon('Buoi chieu', '☀️', 12, 17),
  evening('Buoi toi', '🌙', 17, 24),
  anytime('Bat ky luc nao', '⭐', 0, 0);

  const TimeSlot(this.label, this.emoji, this.startHour, this.endHour);
  final String label;
  final String emoji;
  final int startHour;
  final int endHour;
}

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(activeHabitsProvider);
    final todayLogs = ref.watch(todayLogsProvider);

    // Group habits by time slot
    final grouped = _groupByTimeSlot(habits);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getGreeting(),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getMotivationalLine(habits, todayLogs),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textMedium,
                          ),
                    ),
                    const SizedBox(height: 16),
                    // Progress summary card
                    _buildProgressCard(context, ref, habits, todayLogs),
                  ],
                ),
              ),
            ),

            // Habit list grouped by time slot
            if (habits.isEmpty)
              SliverToBoxAdapter(child: _buildEmptyState(context))
            else
              ...grouped.entries.where((e) => e.value.isNotEmpty).expand(
                    (entry) => [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 8),
                          child: Row(
                            children: [
                              Text(entry.key.emoji,
                                  style: const TextStyle(fontSize: 16)),
                              const SizedBox(width: 8),
                              Text(
                                entry.key.label,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                      color: AppColors.textMedium,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${_completedInSlot(entry.value, ref)}/${entry.value.length}',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: AppColors.textLight),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final habit = entry.value[index];
                              final isCompleted = ref
                                  .read(todayLogsProvider.notifier)
                                  .isCompletedToday(
                                    habit.id,
                                    ownerTimezone: habit.ownerTimezone,
                                    dayResetHour: habit.dayResetHour,
                                  );
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: HabitCard(
                                  habit: habit,
                                  isCompleted: isCompleted,
                                  onTap: () {
                                    ref
                                        .read(habitActionsProvider)
                                        .toggleCompletion(habit);
                                  },
                                  onLongPress: () {
                                    context.push('/habit/${habit.id}');
                                  },
                                ),
                              );
                            },
                            childCount: entry.value.length,
                          ),
                        ),
                      ),
                    ],
                  ),

            const SliverToBoxAdapter(child: SizedBox(height: 80)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/habit/add'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Them thoi quen'),
      ),
    );
  }

  Map<TimeSlot, List<Habit>> _groupByTimeSlot(List<Habit> habits) {
    final grouped = <TimeSlot, List<Habit>>{
      TimeSlot.morning: [],
      TimeSlot.afternoon: [],
      TimeSlot.evening: [],
      TimeSlot.anytime: [],
    };

    for (final habit in habits) {
      final slot = _getTimeSlot(habit.reminderTimeStart);
      grouped[slot]!.add(habit);
    }

    return grouped;
  }

  TimeSlot _getTimeSlot(String? reminderTime) {
    if (reminderTime == null || reminderTime.isEmpty) return TimeSlot.anytime;

    // Parse HH:mm format
    final parts = reminderTime.split(':');
    if (parts.length < 2) return TimeSlot.anytime;
    final hour = int.tryParse(parts[0]) ?? 0;

    if (hour >= 5 && hour < 12) return TimeSlot.morning;
    if (hour >= 12 && hour < 17) return TimeSlot.afternoon;
    if (hour >= 17 || hour < 5) return TimeSlot.evening;
    return TimeSlot.anytime;
  }

  int _completedInSlot(List<Habit> habits, WidgetRef ref) {
    return habits.where((h) {
      return ref.read(todayLogsProvider.notifier).isCompletedToday(
            h.id,
            ownerTimezone: h.ownerTimezone,
            dayResetHour: h.dayResetHour,
          );
    }).length;
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Chao buoi sang! ☀️';
    if (hour < 17) return 'Chao buoi chieu! 🌤️';
    return 'Chao buoi toi! 🌙';
  }

  String _getMotivationalLine(List<Habit> habits, List todayLogs) {
    if (habits.isEmpty) return 'Bat dau trong hat giong dau tien!';
    final remaining = habits.length - todayLogs.length;
    if (remaining <= 0) {
      return 'Tuyet voi! Ban da hoan thanh tat ca hom nay! 🎉';
    }
    return 'Con $remaining thoi quen. Ban lam duoc!';
  }

  Widget _buildProgressCard(
    BuildContext context,
    WidgetRef ref,
    List<Habit> habits,
    List todayLogs,
  ) {
    final completed = todayLogs.length;
    final total = habits.length;
    final progress = total > 0 ? completed / total : 0.0;

    // Calculate average consistency across all habits
    final avgConsistency = habits.isEmpty
        ? 0
        : (habits.fold<int>(0, (sum, h) => sum + h.consistencyScore30) /
                habits.length)
            .round();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const GardenAsset(
                      asset: GardenAssets.appMark,
                      size: 22,
                      semanticLabel: 'Habit Garden',
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Tinh trang vuon',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  total == 0
                      ? 'Trong hat giong dau tien!'
                      : '$completed / $total hoan thanh',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                if (habits.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Nhat quan: $avgConsistency%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(
            width: 56,
            height: 56,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 6,
              backgroundColor: Colors.white.withValues(alpha: 0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          const GardenAsset(
            asset: GardenAssets.emptyGarden,
            width: 180,
            height: 135,
            semanticLabel: 'Empty garden',
          ),
          const SizedBox(height: 16),
          Text(
            'Vuon cua ban dang trong',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Them thoi quen dau tien de trong mot hat giong!',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMedium,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
