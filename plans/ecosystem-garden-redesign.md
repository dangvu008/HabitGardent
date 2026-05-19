# 🌱 Ecosystem Garden Redesign — Plan chi tiết

> Ngày: 17/05/2026  
> Ý tưởng cốt lõi: Thói quen tốt = phân bón/nước/ánh sáng. Thói quen xấu = sâu bệnh.  
> Chiến lược: Progressive Disclosure — mở dần complexity theo tiến trình user.

---

## Tổng quan kiến trúc mới

```mermaid
flowchart TD
    subgraph Domain_Layer[Domain Layer]
        HABIT[Habit Entity]
        GARDEN[Garden Entity - MỚI]
        THREAT[GardenThreat Entity - MỚI]
        LOG[HabitLog Entity]
    end

    subgraph Ecosystem_Engine[Ecosystem Engine - MỚI]
        VIT[VitalityCalculator]
        NUT[NutrientSystem]
        THR[ThreatSystem]
        COM[CompoundEffectEngine]
        TIER[TierUnlockService]
    end

    subgraph Presentation
        GS[GardenScreen - cải tiến]
        ENV[EnvironmentLayer - MỚI]
        PEST[PestOverlay - MỚI]
        RAIN[WeatherEffects - MỚI]
    end

    HABIT --> VIT
    LOG --> VIT
    VIT --> GARDEN
    HABIT --> NUT
    HABIT --> THR
    THR --> THREAT
    COM --> GARDEN
    TIER --> Presentation
    GARDEN --> GS
    GARDEN --> ENV
    THREAT --> PEST
    COM --> RAIN
```

---

## Tier System — Progressive Disclosure

| Tier | Điều kiện mở khóa | Features mới | UI thay đổi |
|------|-------------------|--------------|-------------|
| 0 | Ngày 1 | Mỗi habit = 1 cây, check-in = tưới | Giống hiện tại |
| 1 | 14 ngày + 3 habits active | Garden Vitality bar, soil quality visual | Thêm footer bar + đất đổi màu |
| 2 | Bất kỳ habit streak 7+ | Compound effects, weather | Mưa phùn animation, combo indicator |
| 3 | User tự add bad habit | Pest/disease system | Côn trùng, cỏ dại overlay |

---

## Tier 0 — Foundation (Giữ nguyên + refactor nhẹ)

### Thay đổi cần thiết

Không thay đổi UX, chỉ chuẩn bị data model cho tiers sau:

1. **Thêm `nutrientType` vào Habit entity** (default = water, ẩn khỏi UI ở tier 0)
2. **Thêm `gardenUnlockTier` vào UserProfile** (default = 0)
3. **Refactor Garden entity** — thêm fields cho vitality nhưng chưa hiển thị
4. **Tách bad habit logic** — chuẩn bị cho tier 3 nhưng chưa thay đổi behavior

### Code changes

```dart
// lib/domain/entities/habit.dart — thêm enum
enum NutrientType {
  water,      // 💧 Sức khỏe thể chất
  fertilizer, // 🌿 Học tập / phát triển
  sunlight,   // ☀️ Tinh thần / mindfulness
}
```

```dart
// lib/domain/entities/garden.dart — mở rộng
@freezed
class Garden with _$Garden {
  const factory Garden({
    // ... existing fields ...
    @Default(0) int vitality,        // 0-100, computed
    @Default(0) int soilQuality,     // 0-100, long-term metric
    @Default(0) int threatLevel,     // 0-100, from bad habits
    @Default(GardenWeather.calm) GardenWeather weather,
  }) = _Garden;
}

enum GardenWeather { calm, drizzle, sunny, stormy }
```

```dart
// lib/domain/entities/user_profile.dart — thêm field
@Default(0) int gardenUnlockTier,  // 0-3
```

---

## Tier 1 — Garden Vitality (Sức sống tổng thể)

### Điều kiện unlock
- `daysSinceOnboarding >= 14` AND `activeHabits.length >= 3`

### Mechanics

**Vitality Formula:**
```
dailyVitality = (completedToday / expectedToday) * 100
gardenVitality = weightedAverage(last7DaysVitality)
```

**Soil Quality (long-term):**
```
soilQuality = consistencyScore30 averaged across all active habits
```

**Visual Effects:**
| Vitality | Soil Color | Background | Cây growth speed |
|----------|-----------|------------|-----------------|
| 0-25 | Nâu khô | Xám, u ám | 0.5x (chậm) |
| 26-50 | Nâu nhạt | Bình thường | 1.0x (normal) |
| 51-75 | Nâu đậm ẩm | Xanh nhẹ | 1.2x (nhanh hơn) |
| 76-100 | Đen mỡ màng | Xanh tươi, nắng | 1.5x (boost) |

### Code changes

```dart
// lib/domain/services/vitality_calculator.dart — MỚI
class VitalityCalculator {
  /// Tính vitality hôm nay từ completion ratio
  static int calculateDailyVitality(List<Habit> habits, List<HabitLog> todayLogs);
  
  /// Tính garden vitality (weighted average 7 ngày)
  static int calculateGardenVitality(List<int> last7DaysVitality);
  
  /// Tính soil quality (long-term consistency)
  static int calculateSoilQuality(List<Habit> habits);
  
  /// Growth speed multiplier dựa trên vitality
  static double growthMultiplier(int vitality);
}
```

```dart
// lib/domain/services/tier_unlock_service.dart — MỚI
class TierUnlockService {
  /// Check và auto-unlock tier mới khi đủ điều kiện
  static int evaluateTier(UserProfile profile, List<Habit> habits);
}
```

### UI changes
- Garden screen footer: thêm "Sức sống vườn" bar (nhỏ, không intrusive)
- Garden background gradient thay đổi theo vitality
- Soil texture trong grid thay đổi theo soilQuality
- First-time tooltip khi tier 1 unlock: "Vườn của bạn đã đủ lớn để có sức sống riêng!"

---

## Tier 2 — Compound Effects (Cộng hưởng)

### Điều kiện unlock
- Tier 1 đã active AND bất kỳ habit nào có `currentStreak >= 7`

### Mechanics

**Drizzle Effect (Mưa phùn):**
- Trigger: Bất kỳ habit streak đạt 7, 14, 21, 30
- Effect: Tất cả cây trong vườn nhận +1 bonus day toward stage advancement
- Visual: Rain animation 3 giây + tất cả cây "rung nhẹ" nhận nước
- Duration: Chỉ trigger 1 lần per milestone

**Daily Combo:**
- Trigger: Hoàn thành 100% habits trong ngày
- Effect: Vitality +10 bonus, soil quality +1
- Visual: "Golden hour" — garden background chuyển vàng ấm 2 giây

**Nutrient Diversity Bonus:**
- Trigger: Hoàn thành ít nhất 1 habit mỗi loại nutrient (water + fertilizer + sunlight) trong ngày
- Effect: Vitality +15 bonus
- Visual: Rainbow shimmer trên soil
- Note: Chỉ relevant khi user có 3+ habits thuộc 3 loại khác nhau

**Stack Synergy:**
- Trigger: Hoàn thành toàn bộ 1 habit stack
- Effect: Mỗi cây trong stack nhận +2 bonus days
- Visual: "Combo fertilizer" particle effect

### Code changes

```dart
// lib/domain/services/compound_effect_engine.dart — MỚI
class CompoundEffectEngine {
  /// Evaluate và apply compound effects sau mỗi check-in
  static List<CompoundEffect> evaluate(
    List<Habit> habits,
    List<HabitLog> todayLogs,
    int gardenTier,
  );
}

enum CompoundEffectType {
  drizzle,          // streak milestone
  dailyCombo,       // 100% completion
  nutrientDiversity,// all 3 nutrient types
  stackSynergy,    // full stack complete
}

@freezed
class CompoundEffect with _$CompoundEffect {
  const factory CompoundEffect({
    required CompoundEffectType type,
    required String description,
    required int vitalityBonus,
    @Default([]) List<String> affectedHabitIds,
  }) = _CompoundEffect;
}
```

### UI changes
- Weather animation layer trên garden grid
- Combo indicator khi đạt daily combo
- Celebration popup cho drizzle effect (first time = detailed, sau đó = subtle)
- Nutrient type icons nhỏ trên mỗi plant tile (chỉ ở tier 2+)

---

## Tier 3 — Pest/Disease System (Sâu bệnh)

### Điều kiện unlock
- User TỰ CHỌN tạo habit với `type = bad` (opt-in, không bao giờ tự activate)

### Reframe Bad Habits

**Hiện tại:** Bad habit = 1 cây, "ngày sạch" = tưới cây đó  
**Mới:** Bad habit = 1 threat entity, "ngày sạch" = pest control thành công

### Threat Types

| Threat | Trigger | Visual | Damage |
|--------|---------|--------|--------|
| 🐛 Sâu (Pest) | Indulge bad habit 1 lần | Côn trùng bò trên 1 cây gần nhất | Vitality -5, cây đó -1 day |
| 🌿 Cỏ dại (Weed) | Indulge 2 lần liên tiếp | Cỏ dại mọc giữa 2 cây | Vitality -10, soil quality -2 |
| 🦠 Bệnh (Disease) | Indulge 3+ lần liên tiếp | Đốm nâu lan trên nhiều cây | Vitality -20, growth speed 0.5x toàn vườn |

### Resistance Mechanics

| Action | Effect | Visual |
|--------|--------|--------|
| Resist 1 ngày | Threat shrinks slightly | Côn trùng nhỏ lại |
| Resist 3 ngày liên tiếp | Threat eliminated | "Phun thuốc" animation, threat biến mất |
| Resist 7 ngày | Immunity shield 3 ngày | Lá chắn xanh quanh vườn |
| Tap "I'm tempted" | Hiện WHY + replacement suggestion | Popup motivational |
| Tap "I slipped" | Threat appears nhưng KHÔNG phán xét | Gentle animation, "Ngày mai sẽ tốt hơn" |

### Code changes

```dart
// lib/domain/entities/garden_threat.dart — MỚI
@freezed
class GardenThreat with _$GardenThreat {
  const factory GardenThreat({
    required String id,
    required String habitId,       // bad habit gây ra threat này
    required ThreatType type,
    required int severity,         // 1-3
    @Default(0) int resistDays,   // ngày liên tiếp resist
    @Default([]) List<String> affectedPlantIds,
    required DateTime appearedAt,
    DateTime? eliminatedAt,
  }) = _GardenThreat;
}

enum ThreatType { pest, weed, disease }
```

```dart
// lib/domain/services/threat_system.dart — MỚI
class ThreatSystem {
  /// Khi user indulge bad habit
  static GardenThreat? onIndulgence(Habit badHabit, Garden garden);
  
  /// Khi user resist bad habit (1 ngày sạch)
  static GardenThreat? onResistance(GardenThreat threat);
  
  /// Tính damage lên garden từ active threats
  static int calculateThreatDamage(List<GardenThreat> activeThreats);
  
  /// Check immunity shield
  static bool hasImmunity(Habit badHabit);
}
```

### UI changes
- Pest overlay layer trên garden (animated sprites)
- "Phun thuốc" celebration khi eliminate threat
- Threat indicator badge trên garden tab
- Bad habit card redesign: thay vì plant icon → threat icon (🐛/🌿/🦠)
- "I'm tempted" / "I resisted" / "I slipped" buttons thay cho toggle

---

## Implementation Order

```mermaid
flowchart LR
    subgraph Phase_A[Phase A: Data Model]
        A1[Thêm NutrientType enum]
        A2[Mở rộng Garden entity]
        A3[Thêm gardenUnlockTier]
        A4[Tạo GardenThreat entity]
    end
    subgraph Phase_B[Phase B: Engine Layer]
        B1[VitalityCalculator]
        B2[TierUnlockService]
        B3[CompoundEffectEngine]
        B4[ThreatSystem]
    end
    subgraph Phase_C[Phase C: Provider Integration]
        C1[Garden provider mới]
        C2[Tier check trong app startup]
        C3[Compound effects trong check-in flow]
        C4[Threat logic trong bad habit flow]
    end
    subgraph Phase_D[Phase D: UI/Visual]
        D1[Garden background dynamic]
        D2[Vitality bar + soil visual]
        D3[Weather/rain animations]
        D4[Pest overlay + threat cards]
    end
    Phase_A --> Phase_B --> Phase_C --> Phase_D
```

### Chi tiết từng phase

**Phase A — Data Model (ít risk, không phá code cũ)**
1. Thêm `NutrientType` enum vào `habit.dart` với `@Default(NutrientType.water)`
2. Mở rộng `Garden` entity — thêm vitality, soilQuality, weather fields
3. Thêm `gardenUnlockTier` vào `UserProfile`
4. Tạo file mới `garden_threat.dart`
5. Run `build_runner` để generate freezed/json code

**Phase B — Engine Layer (pure logic, dễ test)**
1. `VitalityCalculator` — pure functions, unit testable
2. `TierUnlockService` — check conditions, return tier number
3. `CompoundEffectEngine` — evaluate effects, return list
4. `ThreatSystem` — threat lifecycle management

**Phase C — Provider Integration (kết nối engine với state)**
1. Tạo `gardenEcosystemProvider` — quản lý vitality, threats, effects
2. Hook `TierUnlockService` vào app startup + habit add/delete
3. Hook `CompoundEffectEngine` vào `toggleCompletion()` flow
4. Hook `ThreatSystem` vào bad habit actions

**Phase D — UI/Visual (user-facing changes)**
1. Garden background gradient dynamic theo vitality
2. Vitality bar component (chỉ hiện khi tier >= 1)
3. Weather/rain Lottie animations (chỉ hiện khi tier >= 2)
4. Pest overlay sprites + threat cards (chỉ hiện khi tier >= 3)
5. Nutrient type selector trong "Add Habit" screen (chỉ hiện khi tier >= 2)
6. Bad habit UX redesign: tempted/resisted/slipped buttons (tier >= 3)

---

## Tương thích ngược

| Concern | Giải pháp |
|---------|-----------|
| User hiện tại có bad habits dạng plant | Migration: giữ nguyên plant, thêm threat entity song song. Khi tier 3 unlock → hiện cả hai, dần phase out plant view |
| Garden entity thay đổi | Thêm fields với `@Default` → JSON backward compatible |
| Existing tests | Tier 0 behavior giữ nguyên 100%, tests cũ vẫn pass |
| Performance | Compound effects chỉ evaluate 1 lần per check-in, cache result |

---

## Metrics đo lường thành công

| Metric | Mục tiêu | Cách đo |
|--------|-----------|---------|
| Tier 1 unlock rate | >70% users đạt tier 1 trong 3 tuần | Analytics event |
| Vitality engagement | Users check garden screen +20% sau tier 1 | Screen view count |
| Compound effect delight | >50% users tap celebration popup | Tap event |
| Bad habit opt-in | >30% users thêm ít nhất 1 bad habit | Habit type ratio |
| Threat elimination rate | >60% threats bị eliminate trong 7 ngày | Threat lifecycle |
| Retention D30 | +15% so với trước redesign | Cohort analysis |

---

## Rủi ro và Mitigation

| Rủi ro | Xác suất | Mitigation |
|--------|----------|-----------|
| Quá phức tạp cho dev | Medium | Phase A+B thuần logic, dễ implement từng bước |
| User không hiểu ecosystem | Low | Progressive disclosure + visual-first (không cần đọc text) |
| Performance với animations | Medium | Lazy load Lottie, chỉ render visible tier |
| Bad habit pest gây stress | Medium | Pest KHÔNG bao giờ kill plant, chỉ slow growth. Tone luôn encouraging |
| Backward compatibility break | Low | Tất cả fields mới có @Default, migration tự động |

---

## Chi phí ước tính (files cần thay đổi)

### Files MỚI cần tạo:
- `lib/domain/entities/garden_threat.dart`
- `lib/domain/services/vitality_calculator.dart`
- `lib/domain/services/tier_unlock_service.dart`
- `lib/domain/services/compound_effect_engine.dart`
- `lib/domain/services/threat_system.dart`
- `lib/presentation/providers/garden_ecosystem_provider.dart`
- `lib/presentation/widgets/vitality_bar.dart`
- `lib/presentation/widgets/weather_overlay.dart`
- `lib/presentation/widgets/pest_overlay.dart`
- `lib/presentation/widgets/nutrient_badge.dart`
- `test/domain/services/vitality_calculator_test.dart`
- `test/domain/services/compound_effect_engine_test.dart`
- `test/domain/services/threat_system_test.dart`

### Files CẦN SỬA:
- `lib/domain/entities/habit.dart` — thêm NutrientType
- `lib/domain/entities/garden.dart` — thêm vitality fields
- `lib/domain/entities/user_profile.dart` — thêm gardenUnlockTier
- `lib/presentation/screens/garden/garden_screen.dart` — dynamic background, tier-based rendering
- `lib/presentation/providers/habit_provider.dart` — hook compound effects
- `lib/presentation/screens/habit/add_habit_screen.dart` — nutrient type picker (tier 2+)
- `lib/core/constants/app_constants.dart` — ecosystem constants

---

## Tóm tắt quyết định thiết kế

1. **Core loop không đổi**: Tap done → cây lớn. Luôn đúng ở mọi tier.
2. **Complexity = reward**: Mỗi tier mới là phần thưởng cho consistency.
3. **Bad habits = opt-in threats**: Không bao giờ tự xuất hiện, user chọn đối mặt.
4. **Never punitive**: Pest slow growth, KHÔNG kill. Tone luôn "ngày mai sẽ tốt hơn".
5. **Visual-first**: User hiểu qua animation, không cần đọc tutorial.
6. **Backward compatible**: Tất cả thay đổi additive, không phá code cũ.
