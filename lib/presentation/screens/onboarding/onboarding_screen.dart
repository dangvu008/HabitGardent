/// File: onboarding_screen.dart | Purpose: 5-step onboarding: intro slides → pick first habit → plant seed | Layer: Presentation | Domain: Onboarding | Deps: habit_provider, StorageService, TimezoneService
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_garden/core/assets/garden_assets.dart';
import 'package:habit_garden/core/constants/app_constants.dart';
import 'package:habit_garden/core/services/storage_service.dart';
import 'package:habit_garden/core/services/timezone_service.dart';
import 'package:habit_garden/core/theme/app_colors.dart';
import 'package:habit_garden/domain/entities/habit.dart';
import 'package:habit_garden/presentation/providers/habit_provider.dart';
import 'package:habit_garden/presentation/widgets/garden_asset.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  final _pageController = PageController();
  int _currentPage = 0;

  // [Domain:Onboarding] STEP 4 — User picks a habit
  String _selectedHabitTitle = '';
  String _customHabitTitle = '';
  PlantType _selectedPlant = PlantType.oak;
  final _customController = TextEditingController();
  bool _isPlanting = false;

  // Pre-built habit suggestions (recovery-first: start small)
  static const List<_HabitSuggestion> _suggestions = [
    _HabitSuggestion('Uống 1 ly nước', '💧', 'Bắt đầu ngày mới khỏe mạnh'),
    _HabitSuggestion('Đọc sách 10 phút', '📚', 'Mở rộng tư duy mỗi ngày'),
    _HabitSuggestion('Thiền 5 phút', '🧘', 'Tĩnh tâm, giảm stress'),
    _HabitSuggestion('Đi bộ 15 phút', '🚶', 'Vận động nhẹ cho sức khỏe'),
    _HabitSuggestion('Viết nhật ký', '✍️', 'Ghi lại suy nghĩ mỗi ngày'),
    _HabitSuggestion('Ngủ trước 23h', '😴', 'Giấc ngủ chất lượng'),
  ];

  /// Total pages: 3 intro + 1 pick habit + 1 pick plant
  int get _totalPages => 5;

  @override
  void dispose() {
    _pageController.dispose();
    _customController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button (only on intro pages)
            if (_currentPage < 3)
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () => _goToPage(3),
                  child: const Text('Bỏ qua'),
                ),
              )
            else
              const SizedBox(height: 48),

            // Pages
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: _currentPage >= 3
                    ? const NeverScrollableScrollPhysics()
                    : const BouncingScrollPhysics(),
                onPageChanged: (index) => setState(() => _currentPage = index),
                children: [
                  // Page 0–2: Intro slides
                  _buildIntroPage(
                    asset: GardenAssets.onboardingGarden,
                    title: 'Trồng thói quen',
                    description:
                        'Mỗi thói quen bạn tạo sẽ trở thành một hạt giống. '
                        'Hoàn thành mỗi ngày để thấy nó lớn lên thành cây đẹp.',
                    color: AppColors.primary,
                  ),
                  _buildIntroPage(
                    asset: GardenAssets.onboardingStack,
                    title: 'Xếp chồng & Xây dựng',
                    description: 'Nối các thói quen thành chuỗi. '
                        '"Sau khi thức dậy → Uống nước → Thiền → Viết nhật ký"',
                    color: AppColors.accent,
                  ),
                  _buildIntroPage(
                    asset: GardenAssets.onboardingRecovery,
                    title: 'Không bao giờ mất cây',
                    description: 'Quên 1 ngày? Cây héo nhưng không chết. '
                        'Hoàn thành Recovery Quest để hồi sinh. '
                        'Ở đây, mọi sự quay lại đều được tôn vinh.',
                    color: AppColors.streak,
                  ),
                  // Page 3: Pick first habit
                  _buildPickHabitPage(),
                  // Page 4: Pick plant & confirm
                  _buildPickPlantPage(),
                ],
              ),
            ),

            // Dots + button
            _buildBottomControls(),
          ],
        ),
      ),
    );
  }

  // ─── Intro Pages ──────────────────────────────────────────────────────────

  Widget _buildIntroPage({
    required String asset,
    required String title,
    required String description,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GardenAsset(
            asset: asset,
            width: 230,
            height: 172,
            semanticLabel: title,
          ),
          const SizedBox(height: 32),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textMedium,
                  height: 1.6,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ─── Page 3: Pick First Habit ─────────────────────────────────────────────

  Widget _buildPickHabitPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const Center(
            child: GardenAsset(
              asset: GardenAssets.plantSeed,
              size: 64,
              semanticLabel: 'Seed',
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Chọn hạt giống đầu tiên',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(
              'Chỉ 1 thói quen nhỏ. Bắt đầu nhẹ, lớn dần.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMedium,
                  ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),

          // Suggestions grid
          ...List.generate(_suggestions.length, (i) {
            final s = _suggestions[i];
            final isSelected = _selectedHabitTitle == s.title;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedHabitTitle = s.title;
                    _customHabitTitle = '';
                    _customController.clear();
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary.withValues(alpha: 0.12)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.border,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(s.emoji, style: const TextStyle(fontSize: 24)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    fontWeight: isSelected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.textDark,
                                  ),
                            ),
                            Text(
                              s.subtitle,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.textLight),
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        const Icon(Icons.check_circle_rounded,
                            color: AppColors.primary, size: 22),
                    ],
                  ),
                ),
              ),
            );
          }),

          // Custom input
          const SizedBox(height: 8),
          Text(
            'Hoặc tự tạo:',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.textMedium,
                ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _customController,
            decoration: InputDecoration(
              hintText: 'VD: Tập plank 1 phút...',
              prefixIcon: const Icon(Icons.edit_rounded),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            textCapitalization: TextCapitalization.sentences,
            onChanged: (v) {
              setState(() {
                _customHabitTitle = v.trim();
                if (_customHabitTitle.isNotEmpty) {
                  _selectedHabitTitle = '';
                }
              });
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // ─── Page 4: Pick Plant ───────────────────────────────────────────────────

  Widget _buildPickPlantPage() {
    final habitName =
        _customHabitTitle.isNotEmpty ? _customHabitTitle : _selectedHabitTitle;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const GardenAsset(
            asset: GardenAssets.appMark,
            size: 72,
            semanticLabel: 'Choose plant',
          ),
          const SizedBox(height: 16),
          Text(
            'Chọn loại cây cho',
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            '"$habitName"',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // Plant grid
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: PlantType.values.map((plant) {
              final isSelected = _selectedPlant == plant;
              return GestureDetector(
                onTap: () => setState(() => _selectedPlant = plant),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 72,
                  height: 88,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary.withValues(alpha: 0.12)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.border,
                      width: isSelected ? 2.5 : 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PlantTypeAsset(
                        type: plant,
                        size: 38,
                        semanticLabel: _plantLabel(plant),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _plantLabel(plant),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.textMedium,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ─── Bottom Controls ──────────────────────────────────────────────────────

  Widget _buildBottomControls() {
    final bool canProceed;
    final String buttonLabel;

    switch (_currentPage) {
      case 0:
      case 1:
      case 2:
        canProceed = true;
        buttonLabel = 'Tiếp tục';
      case 3:
        canProceed =
            _selectedHabitTitle.isNotEmpty || _customHabitTitle.isNotEmpty;
        buttonLabel = 'Chọn cây →';
      case 4:
        canProceed = true;
        buttonLabel = _isPlanting ? 'Đang trồng...' : 'Trồng hạt giống!';
      default:
        canProceed = true;
        buttonLabel = 'Tiếp tục';
    }

    return Column(
      children: [
        // Dot indicators
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _totalPages,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == i ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color:
                      _currentPage == i ? AppColors.primary : AppColors.border,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),

        // Action button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: canProceed && !_isPlanting ? _onNextPressed : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(buttonLabel),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  // ─── Actions ──────────────────────────────────────────────────────────────

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _onNextPressed() {
    if (_currentPage < 3) {
      // Intro pages → next slide
      _goToPage(_currentPage + 1);
    } else if (_currentPage == 3) {
      // Habit picked → go to plant picker
      _goToPage(4);
    } else if (_currentPage == 4) {
      // Plant picked → create habit & complete onboarding
      _plantSeedAndFinish();
    }
  }

  Future<void> _plantSeedAndFinish() async {
    if (_isPlanting) return;
    setState(() => _isPlanting = true);

    final title =
        _customHabitTitle.isNotEmpty ? _customHabitTitle : _selectedHabitTitle;

    // [Domain:Onboarding] STEP 5: Create the first habit
    ref.read(habitActionsProvider).createHabit(
          title: title,
          plantType: _selectedPlant,
        );

    // Record onboarding start date for the 14-day lock
    await StorageService.write(
      AppConstants.keyOnboardingStartDate,
      DateTime.now().toIso8601String(),
    );

    // Capture device timezone for the user profile
    await TimezoneService.setUserTimezone(AppConstants.defaultTimezone);

    // Mark onboarding complete
    await StorageService.setOnboardingComplete();

    if (mounted) {
      context.go('/home');
    }
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  String _plantLabel(PlantType type) {
    switch (type) {
      case PlantType.rose:
        return 'Hồng';
      case PlantType.oak:
        return 'Sồi';
      case PlantType.bamboo:
        return 'Tre';
      case PlantType.sakura:
        return 'Đào';
    }
  }
}

// ─── Data class for suggestions ───────────────────────────────────────────

class _HabitSuggestion {
  const _HabitSuggestion(this.title, this.emoji, this.subtitle);
  final String title;
  final String emoji;
  final String subtitle;
}
