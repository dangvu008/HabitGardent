/// File: garden_asset.dart | Purpose: Render reusable garden SVG assets | Layer: Presentation | Domain: Assets | Deps: flutter_svg, garden_assets
library;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:habit_garden/core/assets/garden_assets.dart';
import 'package:habit_garden/domain/entities/habit.dart';

class GardenAsset extends StatelessWidget {
  const GardenAsset({
    super.key,
    required this.asset,
    this.size,
    this.width,
    this.height,
    this.semanticLabel,
    this.fit = BoxFit.contain,
  });

  final String asset;
  final double? size;
  final double? width;
  final double? height;
  final String? semanticLabel;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      width: width ?? size,
      height: height ?? size,
      fit: fit,
      semanticsLabel: semanticLabel,
    );
  }
}

class PlantStageAsset extends StatelessWidget {
  const PlantStageAsset({
    super.key,
    required this.stage,
    required this.health,
    this.size = 40,
    this.semanticLabel,
  });

  final PlantStage stage;
  final int health;
  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return GardenAsset(
      asset: GardenAssets.forPlantStage(stage, health: health),
      size: size,
      semanticLabel: semanticLabel,
    );
  }
}

class PlantTypeAsset extends StatelessWidget {
  const PlantTypeAsset({
    super.key,
    required this.type,
    this.size = 40,
    this.semanticLabel,
  });

  final PlantType type;
  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return GardenAsset(
      asset: GardenAssets.forPlantType(type),
      size: size,
      semanticLabel: semanticLabel,
    );
  }
}
