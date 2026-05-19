import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:habit_garden/domain/entities/habit.dart';

part 'garden.freezed.dart';
part 'garden.g.dart';

@freezed
class Garden with _$Garden {
  const factory Garden({
    required String id,
    required String userId,
    @Default('Vuon kien tri') String name,
    @Default(0) int totalPlants,
    @Default(0) int healthyPlants,
    @Default(0) int wiltedPlants,
    @Default(0) int bloomingPlants,
  }) = _Garden;

  factory Garden.fromJson(Map<String, dynamic> json) => _$GardenFromJson(json);

  /// Derive garden stats from a list of habits (computed, not stored).
  static Garden fromHabits(List<Habit> habits, {String userId = 'local_user'}) {
    final blooming =
        habits.where((h) => h.plantStage == PlantStage.bloom).length;
    // Use plantHealthState (single source of truth) instead of arbitrary HP threshold.
    final wilting = habits
        .where((h) =>
            h.plantHealthState == PlantHealthState.wilting ||
            h.plantHealthState == PlantHealthState.dormant ||
            h.plantHealthState == PlantHealthState.hibernating)
        .length;
    final healthy = habits.length - wilting;

    return Garden(
      id: 'garden_$userId',
      userId: userId,
      totalPlants: habits.length,
      healthyPlants: healthy,
      wiltedPlants: wilting,
      bloomingPlants: blooming,
    );
  }
}
