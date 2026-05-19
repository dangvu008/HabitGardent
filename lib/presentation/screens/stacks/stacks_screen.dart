import 'package:flutter/material.dart';
import 'package:habit_garden/core/theme/app_colors.dart';

class StacksScreen extends StatelessWidget {
  const StacksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '📚 My Stacks',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Chain habits together for powerful routines',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textMedium,
                    ),
              ),
              const SizedBox(height: 32),

              // Coming soon placeholder
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('🔗', style: TextStyle(fontSize: 64)),
                      const SizedBox(height: 16),
                      Text(
                        'Habit Stacking',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Coming in v2.0!\n\nChain your habits together:\n"After I wake up → Drink water → Meditate → Journal"',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.textMedium,
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
