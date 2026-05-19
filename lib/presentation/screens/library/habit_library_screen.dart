import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_garden/core/theme/app_colors.dart';
import 'package:habit_garden/domain/entities/habit.dart';
import 'package:habit_garden/presentation/providers/habit_provider.dart';

/// Curated habit templates organized by category.
class HabitLibraryScreen extends ConsumerWidget {
  const HabitLibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thu vien thoi quen'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Chon mot thoi quen de bat dau trong!',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMedium,
                ),
          ),
          const SizedBox(height: 20),
          _buildCategory(context, ref, 'Suc khoe', '💪', _healthHabits),
          const SizedBox(height: 20),
          _buildCategory(context, ref, 'Tinh than', '🧠', _mindHabits),
          const SizedBox(height: 20),
          _buildCategory(context, ref, 'Hoc tap', '📚', _learningHabits),
          const SizedBox(height: 20),
          _buildCategory(context, ref, 'Xa hoi', '🤝', _socialHabits),
          const SizedBox(height: 20),
          _buildCategory(context, ref, 'Tu bo thoi xau', '🚫', _quitHabits),
        ],
      ),
    );
  }

  Widget _buildCategory(
    BuildContext context,
    WidgetRef ref,
    String title,
    String emoji,
    List<_HabitTemplate> templates,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...templates.map((t) => _buildTemplateCard(context, ref, t)),
      ],
    );
  }

  Widget _buildTemplateCard(
    BuildContext context,
    WidgetRef ref,
    _HabitTemplate template,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Text(template.emoji, style: const TextStyle(fontSize: 24)),
        title: Text(template.title),
        subtitle: Text(
          template.description,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textMedium,
              ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.add_circle_rounded, color: AppColors.primary),
          onPressed: () {
            ref.read(habitActionsProvider).createHabit(
                  title: template.title,
                  description: template.description,
                  type: template.type,
                  plantType: template.suggestedPlant,
                  timeSlot: template.suggestedTime,
                );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Da them "${template.title}" vao vuon!'),
                behavior: SnackBarBehavior.floating,
              ),
            );
            context.pop();
          },
        ),
      ),
    );
  }
}

// ─── Template Data ──────────────────────────────────────────────────────────

class _HabitTemplate {
  const _HabitTemplate({
    required this.title,
    required this.description,
    required this.emoji,
    this.type = HabitType.good,
    this.suggestedPlant = PlantType.oak,
    this.suggestedTime,
  });

  final String title;
  final String description;
  final String emoji;
  final HabitType type;
  final PlantType suggestedPlant;
  final String? suggestedTime;
}

const _healthHabits = [
  _HabitTemplate(
    title: 'Uong 2L nuoc',
    description: 'Uong du nuoc moi ngay de co the khoe manh',
    emoji: '💧',
    suggestedPlant: PlantType.bamboo,
  ),
  _HabitTemplate(
    title: 'Di bo 15 phut',
    description: 'Van dong nhe moi ngay, bat dau tu 15 phut',
    emoji: '🚶',
    suggestedPlant: PlantType.oak,
    suggestedTime: '07:00',
  ),
  _HabitTemplate(
    title: 'Tap the duc 30 phut',
    description: 'Ren luyen suc khoe voi bai tap yeu thich',
    emoji: '🏋️',
    suggestedPlant: PlantType.oak,
    suggestedTime: '06:30',
  ),
  _HabitTemplate(
    title: 'Ngu truoc 23h',
    description: 'Giac ngu chat luong la nen tang suc khoe',
    emoji: '😴',
    suggestedPlant: PlantType.sakura,
    suggestedTime: '22:30',
  ),
  _HabitTemplate(
    title: 'An sang lanh manh',
    description: 'Bat dau ngay moi voi bua sang dinh duong',
    emoji: '🥗',
    suggestedPlant: PlantType.rose,
    suggestedTime: '07:30',
  ),
];

const _mindHabits = [
  _HabitTemplate(
    title: 'Thien 5 phut',
    description: 'Tinh tam va giam stress voi thien dinh',
    emoji: '🧘',
    suggestedPlant: PlantType.sakura,
    suggestedTime: '06:00',
  ),
  _HabitTemplate(
    title: 'Viet nhat ky',
    description: 'Ghi lai suy nghi va cam xuc moi ngay',
    emoji: '✍️',
    suggestedPlant: PlantType.rose,
    suggestedTime: '21:00',
  ),
  _HabitTemplate(
    title: 'Biet on 3 dieu',
    description: 'Ghi nhan 3 dieu biet on truoc khi ngu',
    emoji: '🙏',
    suggestedPlant: PlantType.sakura,
    suggestedTime: '22:00',
  ),
  _HabitTemplate(
    title: 'Khong dien thoai 1h truoc ngu',
    description: 'Giam anh sang xanh de ngu ngon hon',
    emoji: '📵',
    suggestedPlant: PlantType.bamboo,
    suggestedTime: '22:00',
  ),
];

const _learningHabits = [
  _HabitTemplate(
    title: 'Doc sach 20 phut',
    description: 'Mo rong kien thuc moi ngay qua sach',
    emoji: '📖',
    suggestedPlant: PlantType.oak,
    suggestedTime: '21:00',
  ),
  _HabitTemplate(
    title: 'Hoc ngoai ngu 15 phut',
    description: 'Luyen tap ngon ngu moi deu dan',
    emoji: '🌍',
    suggestedPlant: PlantType.bamboo,
    suggestedTime: '08:00',
  ),
  _HabitTemplate(
    title: 'Nghe podcast',
    description: 'Hoc hoi tu podcast trong luc di chuyen',
    emoji: '🎧',
    suggestedPlant: PlantType.oak,
  ),
  _HabitTemplate(
    title: 'Viet blog/ghi chu',
    description: 'Chia se kien thuc va suy nghi',
    emoji: '💻',
    suggestedPlant: PlantType.rose,
  ),
];

const _socialHabits = [
  _HabitTemplate(
    title: 'Goi dien cho gia dinh',
    description: 'Duy tri ket noi voi nguoi than',
    emoji: '📞',
    suggestedPlant: PlantType.rose,
  ),
  _HabitTemplate(
    title: 'Giup do 1 nguoi',
    description: 'Lam mot viec tot moi ngay',
    emoji: '🤲',
    suggestedPlant: PlantType.sakura,
  ),
  _HabitTemplate(
    title: 'Nhan tin hoi tham ban be',
    description: 'Giu lien lac voi ban be than',
    emoji: '💬',
    suggestedPlant: PlantType.rose,
  ),
];

const _quitHabits = [
  _HabitTemplate(
    title: 'Khong luot mang xa hoi',
    description: 'Giam thoi gian lang phi tren social media',
    emoji: '📱',
    type: HabitType.bad,
    suggestedPlant: PlantType.bamboo,
  ),
  _HabitTemplate(
    title: 'Khong an vat',
    description: 'Han che do an khong lanh manh',
    emoji: '🍟',
    type: HabitType.bad,
    suggestedPlant: PlantType.oak,
  ),
  _HabitTemplate(
    title: 'Khong than phien',
    description: 'Tap trung vao giai phap thay vi van de',
    emoji: '🙊',
    type: HabitType.bad,
    suggestedPlant: PlantType.sakura,
  ),
  _HabitTemplate(
    title: 'Khong uong tra sua',
    description: 'Giam do uong nhieu duong',
    emoji: '🧋',
    type: HabitType.bad,
    suggestedPlant: PlantType.bamboo,
  ),
];
