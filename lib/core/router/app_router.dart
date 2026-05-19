import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_garden/core/services/storage_service.dart';
import 'package:habit_garden/presentation/screens/home/home_screen.dart';
import 'package:habit_garden/presentation/screens/garden/garden_screen.dart';
import 'package:habit_garden/presentation/screens/library/habit_library_screen.dart';
import 'package:habit_garden/presentation/screens/buddy/buddy_screen.dart';
import 'package:habit_garden/presentation/screens/profile/profile_screen.dart';
import 'package:habit_garden/presentation/screens/habit/add_habit_screen.dart';
import 'package:habit_garden/presentation/screens/habit/habit_detail_screen.dart';
import 'package:habit_garden/presentation/screens/auth/login_screen.dart';
import 'package:habit_garden/presentation/screens/onboarding/onboarding_screen.dart';
import 'package:habit_garden/presentation/widgets/main_shell.dart';

/// [Domain:Navigation] Provider to track onboarding state for router redirect.
final onboardingCompleteProvider = FutureProvider<bool>((ref) async {
  return await StorageService.isOnboardingComplete();
});

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/home',
    redirect: (context, state) async {
      // [Domain:Navigation] STEP 1: Check if onboarding is done
      final isOnboarded = await StorageService.isOnboardingComplete();
      final isOnboardingRoute = state.uri.path == '/onboarding';

      if (!isOnboarded && !isOnboardingRoute) {
        return '/onboarding';
      }
      if (isOnboarded && isOnboardingRoute) {
        return '/home';
      }
      return null;
    },
    routes: [
      // Onboarding
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Auth
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),

      // Main Shell with Bottom Navigation
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/garden',
            name: 'garden',
            builder: (context, state) => const GardenScreen(),
          ),
          GoRoute(
            path: '/library',
            name: 'library',
            builder: (context, state) => const HabitLibraryScreen(),
          ),
          GoRoute(
            path: '/buddy',
            name: 'buddy',
            builder: (context, state) => const BuddyScreen(),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),

      // Habit routes
      GoRoute(
        path: '/habit/add',
        name: 'addHabit',
        builder: (context, state) => const AddHabitScreen(),
      ),
      GoRoute(
        path: '/habit/:id',
        name: 'habitDetail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return HabitDetailScreen(habitId: id);
        },
      ),
    ],
  );
});

