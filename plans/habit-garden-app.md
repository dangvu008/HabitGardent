# 🌱 Habit Garden - App Xây Dựng Thói Quen

## Tổng quan

**Habit Garden** là ứng dụng mobile (Flutter) giúp người dùng kiên trì giữ thói quen tốt và loại bỏ thói quen xấu, thông qua 3 trụ cột chính:

1. **Garden Theme** - Gamification trực quan: mỗi thói quen là một cây, hoàn thành = tưới nước, bỏ lỡ = cây héo
2. **Habit Stacking** - Xây dựng chuỗi thói quen theo phương pháp khoa học (Atomic Habits)
3. **Accountability Buddy** - Kết nối với bạn bè để tạo trách nhiệm và động lực

## Tech Stack

### Frontend - Flutter
- **State Management**: flutter_riverpod ^2.5 + riverpod_annotation
- **Local DB**: isar ^3.1 (offline-first)
- **Routing**: go_router ^14.0
- **DI**: get_it + injectable
- **Models**: freezed_annotation + json_annotation
- **Notifications**: flutter_local_notifications ^17.0
- **Push**: firebase_messaging ^15.0
- **Animations**: lottie ^3.1
- **Charts**: fl_chart ^0.68
- **Calendar**: table_calendar ^3.1
- **Connectivity**: connectivity_plus ^6.0
- **Secure Storage**: flutter_secure_storage ^9.2
- **Testing**: mocktail + flutter_test

### Backend - Supabase
- Authentication (Email + Google + Apple)
- PostgreSQL with Row Level Security
- Realtime Subscriptions (buddy activity)
- Edge Functions (cron jobs, push notifications)
- Storage (avatars)

## Kiến trúc

### Architecture Pattern: Clean Architecture + Riverpod

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   ├── theme/
│   ├── utils/
│   └── extensions/
├── data/
│   ├── models/
│   ├── repositories/
│   ├── datasources/
│   │   ├── local/
│   │   └── remote/
│   └── sync/
├── domain/
│   ├── entities/
│   ├── usecases/
│   └── repositories/
├── presentation/
│   ├── providers/
│   ├── screens/
│   │   ├── home/
│   │   ├── garden/
│   │   ├── habit_detail/
│   │   ├── stack_builder/
│   │   ├── buddy/
│   │   ├── stats/
│   │   └── settings/
│   └── widgets/
└── services/
    ├── notification_service.dart
    ├── sync_service.dart
    └── achievement_service.dart
```

### Offline-First Strategy
- Mọi data lưu local (Isar) trước
- Khi có mạng → sync queue xử lý batch upload lên Supabase
- Conflict resolution: Last-write-wins với timestamp

## Data Model

### Core Tables

**USER**: id, email, display_name, avatar_url, total_xp, level, created_at

**HABIT**: id, user_id, title, description, why_reason, type (good/bad), frequency (daily/weekly/custom), target_count, unit, reminder_time, stack_order, stack_parent_id, current_streak, best_streak, plant_type, plant_level, is_active, created_at

**HABIT_LOG**: id, habit_id, log_date, completed_count, note, mood, completed_at

**HABIT_STACK**: id, user_id, name, anchor_moment, preferred_time

**HABIT_STACK_ITEM**: id, stack_id, habit_id, order_index

**GARDEN**: id, user_id, name, total_plants, healthy_plants, wilted_plants

**PLANT**: id, habit_id, garden_id, stage (seed/sprout/sapling/tree/bloom), health_points, days_alive, last_watered

**BUDDY_PAIR**: id, user_a_id, user_b_id, status (pending/active/ended), paired_at

**BUDDY_MESSAGE**: id, pair_id, sender_id, content, msg_type (text/cheer/nudge/milestone), sent_at

**ACHIEVEMENT**: id, code, title, description, icon, xp_reward

**USER_ACHIEVEMENT**: id, user_id, achievement_id, unlocked_at

## Garden Game Mechanics

| Action | Effect |
|--------|--------|
| Complete habit | Plant watered, +10 HP, progress toward next stage |
| Miss 1 day | Plant loses 20 HP, starts wilting |
| Miss 3 consecutive days | Plant dies, returns to seed |
| 7-day streak | Plant advances 1 stage |
| 30-day streak | Plant blooms with special flower |
| Use Shield | Protects plant for 1 day (1 free shield/week) |

### Plant Stages
Seed → Sprout → Sapling → Tree → Bloom

### Plant Types
Rose, Oak, Bamboo, Sakura (user chooses when creating habit)

## UI/UX Design

### Navigation: Bottom Tab Bar
- Home (Today) - Daily check-in list
- Garden - Visual garden with animated plants
- Stacks - Habit stacking management
- Buddy - Social accountability
- Profile - Stats, achievements, settings

### Design System
- Primary: Green gradient (#4CAF50 → #81C784)
- Accent: Warm amber (#FFB74D)
- Error: Soft red (#EF5350)
- Background Light: Cream (#FFF8E1)
- Background Dark: Dark green (#1B5E20)
- Font: Inter (UI) + Nunito (headings)
- Border Radius: 16px cards, 24px buttons
- Animations: Lottie for plant growth, confetti

### Key Interactions
- One-tap check-in on Home screen
- Long press for habit detail
- Swipe left to skip with note
- Tap plant in garden for detail
- Drag-drop in stack builder
- Stack Runner: focus mode with timer

## Roadmap

### Phase 1: MVP Core (v0.1 → v1.0)
- [ ] Project setup (Flutter, folder structure, theme, routing)
- [ ] Auth (Email/password + Google via Supabase)
- [ ] Habit CRUD (good + bad type)
- [ ] Daily check-in (one-tap complete)
- [ ] Streak logic (current/best streak, reset on miss)
- [ ] Basic Garden (static plant icons by stage)
- [ ] Local notifications (scheduled reminders)
- [ ] Basic Stats (streak count, completion rate, simple chart)
- [ ] Onboarding (3-screen intro)
- [ ] Settings (profile, notifications, theme toggle)

### Phase 2: Garden and Gamification (v1.1 → v1.5)
- [ ] Animated Garden (Lottie plant growth)
- [ ] Plant Health System (HP decay, watering, wilting)
- [ ] Shield mechanic (1 free/week)
- [ ] XP and Level system
- [ ] Achievements (20+ badges)
- [ ] Garden customization
- [ ] Heatmap calendar
- [ ] Celebration animations

### Phase 3: Habit Stacking (v1.6 → v2.0)
- [ ] Stack Builder (drag-drop UI)
- [ ] Anchor Moments
- [ ] Stack Runner (focus mode with timer)
- [ ] Stack Bonus XP
- [ ] Anti-habit UX (temptation button, replacements)
- [ ] WHY Journal
- [ ] Smart Suggestions

### Phase 4: Social - Buddy System (v2.1 → v2.5)
- [ ] Buddy matching
- [ ] Buddy invite (link/code)
- [ ] Activity feed
- [ ] Cheer and Nudge
- [ ] Buddy chat
- [ ] Milestone sharing
- [ ] Privacy controls
- [ ] Realtime updates

### Phase 5: Polish and Scale (v2.6 → v3.0)
- [ ] AI Insights
- [ ] Home screen widgets
- [ ] Apple Watch / WearOS
- [ ] Multiple garden themes
- [ ] Data export
- [ ] Localization (VI + EN)
- [ ] Performance optimization
- [ ] App Store optimization

## Phase 1 Implementation Plan (Chi tiết)

### Step 1: Project Setup
- Create Flutter project with proper structure
- Configure theme (colors, typography, spacing)
- Setup go_router with all MVP routes
- Configure Riverpod
- Setup Isar local database
- Setup Supabase client

### Step 2: Authentication
- Supabase Auth integration
- Login/Register screens
- Google Sign-in
- Session management
- Secure token storage

### Step 3: Habit Management
- Habit model (Freezed + Isar)
- Create Habit screen (wizard flow)
- Edit/Delete habit
- Habit list on Home screen
- Good habit vs Bad habit (anti-habit) differentiation

### Step 4: Daily Check-in
- Today view with habit list
- One-tap completion toggle
- Partial completion tracking
- Skip with note option
- Daily reset logic

### Step 5: Streak System
- Streak calculation logic
- Current streak display
- Best streak tracking
- Streak break detection
- Visual streak indicator

### Step 6: Basic Garden
- Garden model
- Plant model with stages
- Simple plant icons per stage (static for MVP)
- Garden overview screen
- Plant-to-habit association

### Step 7: Notifications
- flutter_local_notifications setup
- Schedule reminders per habit
- Streak risk notification (2h before midnight)
- Notification preferences in settings

### Step 8: Statistics
- Completion rate calculation
- Weekly/monthly view
- Simple line chart (fl_chart)
- Streak history

### Step 9: Onboarding and Polish
- 3-screen onboarding flow
- Settings screen
- Dark/Light theme toggle
- Profile editing
- Error handling and loading states
