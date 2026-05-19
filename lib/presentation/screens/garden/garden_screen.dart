import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit_garden/core/assets/garden_assets.dart';
import 'package:habit_garden/core/theme/app_colors.dart';
import 'package:habit_garden/domain/entities/habit.dart';
import 'package:habit_garden/presentation/providers/habit_provider.dart';
import 'package:habit_garden/presentation/widgets/garden_asset.dart';

class GardenScreen extends ConsumerWidget {
  const GardenScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(activeHabitsProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const GardenAsset(
                        asset: GardenAssets.appMark,
                        size: 34,
                        semanticLabel: 'Habit Garden',
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Vuon cua toi',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '"Khu vườn kiên trì"',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textMedium,
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                ],
              ),
            ),

            // Garden visualization
            Expanded(
              child: habits.isEmpty
                  ? _buildEmptyGarden(context)
                  : _buildGardenGrid(context, habits),
            ),

            // Stats bar
            _buildStatsBar(context, habits),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyGarden(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const GardenAsset(
            asset: GardenAssets.emptyGarden,
            width: 210,
            height: 158,
            semanticLabel: 'Empty garden',
          ),
          const SizedBox(height: 16),
          Text(
            'Vuon cua ban dang cho...',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Them thoi quen de trong nhung cay dau tien!',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMedium,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildGardenGrid(BuildContext context, List<Habit> habits) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.gardenGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: habits.length,
        itemBuilder: (context, index) {
          final habit = habits[index];
          return _buildPlantTile(context, habit);
        },
      ),
    );
  }

  Widget _buildPlantTile(BuildContext context, Habit habit) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PlantStageAsset(
          stage: habit.plantStage,
          health: habit.plantHealth,
          size: 48,
          semanticLabel: habit.title,
        ),
        const SizedBox(height: 4),
        Text(
          habit.title,
          style: Theme.of(context).textTheme.labelSmall,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        // Health bar
        SizedBox(
          width: 40,
          height: 4,
          child: LinearProgressIndicator(
            value: habit.plantHealth / 100,
            backgroundColor: Colors.white.withValues(alpha: 0.5),
            valueColor: AlwaysStoppedAnimation<Color>(
              habit.plantHealth > 50 ? AppColors.primary : AppColors.error,
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsBar(BuildContext context, List<Habit> habits) {
    final blooming =
        habits.where((h) => h.plantStage == PlantStage.bloom).length;
    final wilting = habits
        .where((h) =>
            h.plantHealthState == PlantHealthState.wilting ||
            h.plantHealthState == PlantHealthState.dormant ||
            h.plantHealthState == PlantHealthState.hibernating)
        .length;
    final growing = habits.length - blooming - wilting;

    return Container(
      margin: const EdgeInsets.all(20),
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
            context,
            const GardenAsset(asset: GardenAssets.plantBloom, size: 24),
            'No hoa',
            blooming,
          ),
          _buildStatItem(
            context,
            const GardenAsset(asset: GardenAssets.plantSapling, size: 24),
            'Dang lon',
            growing,
          ),
          _buildStatItem(
            context,
            const GardenAsset(asset: GardenAssets.plantWilting, size: 24),
            'Heo ua',
            wilting,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    Widget icon,
    String label,
    int count,
  ) {
    return Column(
      children: [
        icon,
        const SizedBox(height: 4),
        Text(
          '$count',
          style: Theme.of(context).textTheme.titleMedium,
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
}
