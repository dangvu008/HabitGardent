import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_garden/core/theme/app_colors.dart';
import 'package:habit_garden/domain/entities/habit.dart';
import 'package:habit_garden/presentation/providers/habit_provider.dart';
import 'package:habit_garden/presentation/widgets/garden_asset.dart';

class AddHabitScreen extends ConsumerStatefulWidget {
  const AddHabitScreen({super.key});

  @override
  ConsumerState<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends ConsumerState<AddHabitScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _whyController = TextEditingController();

  HabitType _type = HabitType.good;
  HabitFrequency _frequency = HabitFrequency.daily;
  PlantType _plantType = PlantType.oak;
  TimeOfDay? _reminderTime;
  final Set<int> _activeDays = {}; // 1=Mon, 7=Sun

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _whyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thoi quen moi'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Habit Type Toggle
            _buildTypeSelector(),
            const SizedBox(height: 24),

            // Title
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Ten thoi quen',
                hintText: 'VD: Doc sach 30 phut',
                prefixIcon: Icon(Icons.edit_rounded),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui long nhap ten thoi quen';
                }
                return null;
              },
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 16),

            // Description
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Mo ta (tuy chon)',
                hintText: 'Mo ta ngan ve thoi quen cua ban',
                prefixIcon: Icon(Icons.description_outlined),
              ),
              maxLines: 2,
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 16),

            // Why Reason
            TextFormField(
              controller: _whyController,
              decoration: const InputDecoration(
                labelText: 'Tai sao? (dong luc cua ban)',
                hintText: 'Tai sao thoi quen nay quan trong voi ban?',
                prefixIcon: Icon(Icons.favorite_outline_rounded),
              ),
              maxLines: 2,
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 24),

            // Frequency
            _buildFrequencySelector(),

            // Weekday selector (only for custom frequency)
            if (_frequency == HabitFrequency.custom) ...[
              const SizedBox(height: 16),
              _buildWeekdaySelector(),
            ],
            const SizedBox(height: 24),

            // Plant Type
            _buildPlantTypeSelector(),
            const SizedBox(height: 24),

            // Reminder
            _buildReminderSelector(),
            const SizedBox(height: 32),

            // Create Button
            ElevatedButton(
              onPressed: _createHabit,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: Text('Trong hat giong!'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Loai thoi quen?',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildTypeOption(
                type: HabitType.good,
                icon: Icons.add_circle_outline_rounded,
                label: 'Xay dung',
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTypeOption(
                type: HabitType.bad,
                icon: Icons.remove_circle_outline_rounded,
                label: 'Tu bo',
                color: AppColors.error,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTypeOption({
    required HabitType type,
    required IconData icon,
    required String label,
    required Color color,
  }) {
    final isSelected = _type == type;
    return GestureDetector(
      onTap: () => setState(() => _type = type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? color : AppColors.textMedium),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? color : AppColors.textMedium,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFrequencySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tan suat?',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        SegmentedButton<HabitFrequency>(
          segments: const [
            ButtonSegment(
              value: HabitFrequency.daily,
              label: Text('Hang ngay'),
              icon: Icon(Icons.today_rounded),
            ),
            ButtonSegment(
              value: HabitFrequency.weekly,
              label: Text('Hang tuan'),
              icon: Icon(Icons.calendar_view_week_rounded),
            ),
            ButtonSegment(
              value: HabitFrequency.custom,
              label: Text('Tuy chinh'),
              icon: Icon(Icons.tune_rounded),
            ),
          ],
          selected: {_frequency},
          onSelectionChanged: (set) {
            setState(() => _frequency = set.first);
          },
        ),
      ],
    );
  }

  Widget _buildWeekdaySelector() {
    const days = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Chon ngay trong tuan',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.textMedium,
              ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(7, (i) {
            final dayNum = i + 1; // 1=Mon, 7=Sun
            final isSelected = _activeDays.contains(dayNum);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _activeDays.remove(dayNum);
                  } else {
                    _activeDays.add(dayNum);
                  }
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  days[i],
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textMedium,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                    fontSize: 12,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildPlantTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Chon loai cay',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: PlantType.values.map((plant) {
            final isSelected = _plantType == plant;
            return GestureDetector(
              onTap: () => setState(() => _plantType = plant),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.1)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Column(
                  children: [
                    PlantTypeAsset(
                      type: plant,
                      size: 34,
                      semanticLabel: plant.name,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      plant.name,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.textMedium,
                          ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildReminderSelector() {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.notifications_outlined),
      title: const Text('Nhac nho'),
      subtitle: Text(
        _reminderTime != null
            ? _reminderTime!.format(context)
            : 'Chua dat nhac nho',
      ),
      trailing: Switch(
        value: _reminderTime != null,
        onChanged: (value) async {
          if (value) {
            final time = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );
            if (time != null) {
              setState(() => _reminderTime = time);
            }
          } else {
            setState(() => _reminderTime = null);
          }
        },
      ),
    );
  }

  void _createHabit() {
    if (!_formKey.currentState!.validate()) return;

    final timeStr = _reminderTime != null
        ? '${_reminderTime!.hour.toString().padLeft(2, '0')}:${_reminderTime!.minute.toString().padLeft(2, '0')}'
        : null;

    ref.read(habitActionsProvider).createHabit(
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          whyReason: _whyController.text.trim(),
          type: _type,
          frequency: _frequency,
          plantType: _plantType,
          reminderTimeStart: timeStr,
          activeDays: _activeDays.toList()..sort(),
        );

    // Show success feedback
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Da trong! Thoi quen moi dang lon dan.'),
        behavior: SnackBarBehavior.floating,
      ),
    );

    context.pop();
  }
}
