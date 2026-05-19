/// File: garden_assets.dart | Purpose: Central asset paths for garden imagery | Layer: Core | Domain: Assets | Deps: habit domain enums
library;

import 'package:habit_garden/domain/entities/habit.dart';

class GardenAssets {
  GardenAssets._();

  static const appMark = 'assets/icons/app_mark.svg';

  static const plantSeed = 'assets/icons/plant_seed.svg';
  static const plantSprout = 'assets/icons/plant_sprout.svg';
  static const plantSapling = 'assets/icons/plant_sapling.svg';
  static const plantTree = 'assets/icons/plant_tree.svg';
  static const plantBloom = 'assets/icons/plant_bloom.svg';
  static const plantWilting = 'assets/icons/plant_wilting.svg';

  static const plantRose = 'assets/icons/plant_rose.svg';
  static const plantOak = 'assets/icons/plant_oak.svg';
  static const plantBamboo = 'assets/icons/plant_bamboo.svg';
  static const plantSakura = 'assets/icons/plant_sakura.svg';

  static const onboardingGarden = 'assets/images/onboarding_garden.svg';
  static const onboardingStack = 'assets/images/onboarding_stack.svg';
  static const onboardingRecovery = 'assets/images/onboarding_recovery.svg';
  static const emptyGarden = 'assets/images/empty_garden.svg';
  static const profileGardener = 'assets/images/profile_gardener.svg';

  static String forPlantStage(PlantStage stage, {required int health}) {
    if (health <= 30) return plantWilting;

    return switch (stage) {
      PlantStage.seed => plantSeed,
      PlantStage.sprout => plantSprout,
      PlantStage.sapling => plantSapling,
      PlantStage.tree => plantTree,
      PlantStage.bloom => plantBloom,
    };
  }

  static String forPlantType(PlantType type) {
    return switch (type) {
      PlantType.rose => plantRose,
      PlantType.oak => plantOak,
      PlantType.bamboo => plantBamboo,
      PlantType.sakura => plantSakura,
    };
  }
}
