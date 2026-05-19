import 'package:flutter/material.dart';
import 'package:habit_garden/core/theme/app_colors.dart';

class BuddyScreen extends StatelessWidget {
  const BuddyScreen({super.key});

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
                '🤝 Buddies',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Stay accountable with friends',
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
                      const Text('👥', style: TextStyle(fontSize: 64)),
                      const SizedBox(height: 16),
                      Text(
                        'Accountability Buddies',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Coming in v2.5!\n\nPair up with friends to:\n• Cheer each other on 👏\n• Get gentle nudges 👊\n• Share milestones 🎉',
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
