import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_garden/core/constants/app_constants.dart';
import 'package:habit_garden/core/assets/garden_assets.dart';
import 'package:habit_garden/core/theme/app_colors.dart';
import 'package:habit_garden/domain/entities/habit.dart';
import 'package:habit_garden/presentation/providers/habit_provider.dart';
import 'package:habit_garden/presentation/widgets/garden_asset.dart';

class HabitDetailScreen extends ConsumerStatefulWidget {
  const HabitDetailScreen({super.key, required this.habitId});

  final String habitId;

  @override
  ConsumerState<HabitDetailScreen> createState() => _HabitDetailScreenState();
}

class _HabitDetailScreenState extends ConsumerState<HabitDetailScreen> {
  String? get habitId => widget.habitId;

  @override
  Widget build(BuildContext context) {
    final habits = ref.watch(activeHabitsProvider);
    final habit = habits.where((h) => h.id == habitId).firstOrNull;

    if (habit == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Khong tim thay thoi quen')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(habit.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: () => _confirmDelete(context, ref, habit),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Plant status card
          _buildPlantCard(context, habit),
          const SizedBox(height: 20),

          // Consistency & Streak info
          _buildStatsCard(context, habit),
          const SizedBox(height: 20),

          // Recovery Quest (show if plant is unhealthy)
          if (habit.plantHealthState != PlantHealthState.healthy &&
              habit.plantHealthState != PlantHealthState.mastered) ...[
            _buildRecoveryQuestCard(context, ref, habit),
            const SizedBox(height: 20),
          ],

          // Skip & Life Happens actions
          _buildActionsCard(context, ref, habit),
          const SizedBox(height: 20),

          // Why reason
          if (habit.whyReason.isNotEmpty) ...[
            _buildWhyCard(context, habit),
            const SizedBox(height: 20),
          ],

          // Details
          _buildDetailsCard(context, habit),
        ],
      ),
    );
  }

  Widget _buildPlantCard(BuildContext context, Habit habit) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.gardenGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          PlantStageAsset(
            stage: habit.plantStage,
            health: habit.plantHealth,
            size: 92,
            semanticLabel: _getStageLabel(habit.plantStage),
          ),
          const SizedBox(height: 12),
          Text(
            _getStageLabel(habit.plantStage),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            _getHealthStateLabel(habit.plantHealthState),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white.withValues(alpha: 0.8),
                ),
          ),
          const SizedBox(height: 12),
          // Health bar
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('❤️', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              SizedBox(
                width: 120,
                child: LinearProgressIndicator(
                  value: habit.plantHealth / 100,
                  backgroundColor: Colors.white.withValues(alpha: 0.3),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    habit.plantHealth > 50 ? Colors.white : AppColors.error,
                  ),
                  borderRadius: BorderRadius.circular(4),
                  minHeight: 8,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${habit.plantHealth}%',
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard(BuildContext context, Habit habit) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
              context, '📊', 'Nhat quan', '${habit.consistencyScore30}%'),
          Container(width: 1, height: 40, color: AppColors.border),
          _buildStatItem(context, '🔥', 'Chuoi', '${habit.currentStreak}'),
          Container(width: 1, height: 40, color: AppColors.border),
          _buildStatItem(context, '🏆', 'Ky luc', '${habit.bestStreak}'),
          Container(width: 1, height: 40, color: AppColors.border),
          _buildStatItem(
            context,
            '📅',
            'Ngay',
            '${DateTime.now().difference(habit.createdAt).inDays}',
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String emoji,
    String label,
    String value,
  ) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.textMedium,
              ),
        ),
      ],
    );
  }

  Widget _buildRecoveryQuestCard(
      BuildContext context, WidgetRef ref, Habit habit) {
    final questsNeeded = _getRecoveryQuestsNeeded(habit.plantHealthState);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const GardenAsset(
                asset: GardenAssets.plantSapling,
                size: 24,
                semanticLabel: 'Recovery Quest',
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Recovery Quest',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.accent,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              Text(
                'Can $questsNeeded quest',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.textMedium,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Cay cua ban dang ${_getHealthStateLabel(habit.plantHealthState).toLowerCase()}. '
            'Hoan thanh quest de hoi sinh!',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textMedium,
                ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                ref.read(habitActionsProvider).completeRecoveryQuest(habit);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Cay dang hoi sinh! Tiep tuc nhe!'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              icon: const Icon(Icons.healing_rounded, size: 18),
              label: const Text('Hoan thanh Recovery Quest'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionsCard(BuildContext context, WidgetRef ref, Habit habit) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hanh dong',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 12),

          // Skip Day
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.skip_next_rounded,
                color: AppColors.textMedium),
            title: const Text('Bo qua hom nay'),
            subtitle: Text(
              'Con ${habit.skipBudgetRemaining}/${AppConstants.maxSkipsPerMonth} luot thang nay',
            ),
            trailing: TextButton(
              onPressed: habit.skipBudgetRemaining > 0
                  ? () {
                      ref.read(habitActionsProvider).skipToday(habit);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                              Text('⏭️ Da bo qua hom nay. Khong tinh miss!'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  : null,
              child: const Text('Bo qua'),
            ),
          ),

          const Divider(),

          // Life Happens
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.spa_rounded, color: AppColors.accent),
            title: const Text('Life Happens'),
            subtitle: Text(
              'Tam dung ${habit.lifeHappensUsedThisYear}/${AppConstants.maxLifeHappensPerYear} lan/nam',
            ),
            trailing: TextButton(
              onPressed: habit.lifeHappensUsedThisYear <
                      AppConstants.maxLifeHappensPerYear
                  ? () => _showLifeHappensDialog(context, ref, habit)
                  : null,
              child: const Text('Kich hoat'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhyCard(BuildContext context, Habit habit) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('💡', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Text(
                'Dong luc cua ban',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.accent,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            habit.whyReason,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsCard(BuildContext context, Habit habit) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _buildDetailRow(context, 'Loai',
              habit.type == HabitType.good ? '✅ Xay dung' : '🚫 Tu bo'),
          const Divider(),
          _buildDetailRow(
              context, 'Tan suat', _getFrequencyLabel(habit.frequency)),
          const Divider(),
          _buildDetailRow(
              context, 'Loai cay', _getPlantTypeLabel(habit.plantType)),
          const Divider(),
          // [Domain:Notification] Inline reminder tile — tap to set/change/remove
          _buildReminderTile(context, habit),
        ],
      ),
    );
  }

  Widget _buildReminderTile(BuildContext context, Habit habit) {
    final hasReminder = habit.reminderTimeStart != null;

    return InkWell(
      onTap: () => _editReminder(context, habit),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Icon(
              hasReminder
                  ? Icons.notifications_active_rounded
                  : Icons.notifications_none_rounded,
              size: 20,
              color: hasReminder ? AppColors.primary : AppColors.textMedium,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nhắc nhở',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    hasReminder
                        ? 'Lúc ${habit.reminderTimeStart} mỗi ngày — chạm để đổi'
                        : 'Chưa đặt — chạm để thêm',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: hasReminder
                              ? AppColors.primary
                              : AppColors.textMedium,
                        ),
                  ),
                ],
              ),
            ),
            if (hasReminder)
              IconButton(
                icon: const Icon(Icons.close_rounded, size: 18),
                tooltip: 'Xóa nhắc nhở',
                color: AppColors.textMedium,
                onPressed: () async {
                  await ref
                      .read(habitActionsProvider)
                      .updateHabitReminder(habit, null);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('🔕 Đã tắt nhắc nhở'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _editReminder(BuildContext context, Habit habit) async {
    // [Domain:Notification] STEP 4: Let user pick a time; schedule immediately.
    final parts = habit.reminderTimeStart?.split(':');
    final initial = (parts != null && parts.length == 2)
        ? TimeOfDay(
            hour: int.tryParse(parts[0]) ?? 8,
            minute: int.tryParse(parts[1]) ?? 0,
          )
        : const TimeOfDay(hour: 8, minute: 0);

    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
      helpText: 'Chọn giờ nhắc nhở',
      confirmText: 'Đặt nhắc nhở',
      cancelText: 'Hủy',
    );

    if (picked == null || !context.mounted) return;

    final timeStr =
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
    await ref
        .read(habitActionsProvider)
        .updateHabitReminder(habit, timeStr);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('🔔 Nhắc nhở được đặt lúc $timeStr mỗi ngày'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }

  void _showLifeHappensDialog(
      BuildContext context, WidgetRef ref, Habit habit) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Life Happens'),
        content: const Text(
          'Cuoc song co luc kho khan. Kich hoat che do nay se tam dung '
          'vuon trong 7 ngay — khong bi tinh miss, cay khong heo.\n\n'
          'Ban co muon kich hoat khong?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Huy'),
          ),
          ElevatedButton(
            onPressed: () {
              ref.read(habitActionsProvider).activateLifeHappens(habit);
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content:
                      Text('Da kich hoat Life Happens. Vuon tam nghi 7 ngay.'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Kich hoat'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, Habit habit) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Xoa thoi quen?'),
        content: Text(
          'Hanh dong nay se xoa "${habit.title}" va cay khoi vuon. Khong the hoan tac.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Huy'),
          ),
          TextButton(
            onPressed: () {
              ref.read(activeHabitsProvider.notifier).deleteHabit(habit.id);
              Navigator.pop(ctx);
              context.pop();
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Xoa'),
          ),
        ],
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  String _getStageLabel(PlantStage stage) {
    switch (stage) {
      case PlantStage.seed:
        return 'Hat giong';
      case PlantStage.sprout:
        return 'Mam non';
      case PlantStage.sapling:
        return 'Cay con';
      case PlantStage.tree:
        return 'Cay truong thanh';
      case PlantStage.bloom:
        return 'No hoa';
    }
  }

  String _getHealthStateLabel(PlantHealthState state) {
    switch (state) {
      case PlantHealthState.healthy:
        return 'Khoe manh';
      case PlantHealthState.thirsty:
        return 'Dang khat — can tuoi nuoc!';
      case PlantHealthState.wilting:
        return 'Dang heo — can cham soc!';
      case PlantHealthState.dormant:
        return 'Ngu dong — can Recovery Quest';
      case PlantHealthState.hibernating:
        return 'Ngu sau — can nhieu Recovery Quest';
      case PlantHealthState.mastered:
        return 'Da thuan thuc! 🏆';
      case PlantHealthState.seasonalRest:
        return 'Nghi mua — khong can tuoi';
    }
  }

  int _getRecoveryQuestsNeeded(PlantHealthState state) {
    switch (state) {
      case PlantHealthState.thirsty:
        return AppConstants.recoveryQuestsThirsty;
      case PlantHealthState.wilting:
        return AppConstants.recoveryQuestsWilting;
      case PlantHealthState.dormant:
        return AppConstants.recoveryQuestsDormant;
      case PlantHealthState.hibernating:
        return AppConstants.recoveryQuestsHibernating;
      default:
        return 0;
    }
  }

  String _getFrequencyLabel(HabitFrequency freq) {
    switch (freq) {
      case HabitFrequency.daily:
        return 'Hang ngay';
      case HabitFrequency.weekly:
        return 'Hang tuan';
      case HabitFrequency.custom:
        return 'Tuy chinh';
    }
  }

  String _getPlantTypeLabel(PlantType type) {
    switch (type) {
      case PlantType.rose:
        return 'Hoa hong';
      case PlantType.oak:
        return 'Cay soi';
      case PlantType.bamboo:
        return 'Cay tre';
      case PlantType.sakura:
        return 'Hoa dao';
    }
  }
}
