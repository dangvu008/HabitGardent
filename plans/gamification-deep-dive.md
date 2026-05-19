# 🎮 Gamification Deep Dive — Biến Habit Garden thành Game hấp dẫn

> Ngày: 17/05/2026  
> Bổ sung cho: ecosystem-garden-redesign.md  
> Mục tiêu: User coi việc thực hiện thói quen là chơi game, không phải nghĩa vụ

---

## Nguyên tắc vàng

> **Game phải khiến habits DỄ LÀM HƠN, không phải thêm việc.**  
> Nếu game mechanics trở thành gánh nặng → đã thất bại.

### Anti-patterns cần tránh:
- ❌ Bắt buộc login hàng ngày để không mất progress (manipulation)
- ❌ Quá nhiều resources phải quản lý (cognitive overload)
- ❌ FOMO từ time-limited events quá aggressive
- ❌ Punish quá nặng khi miss (gây anxiety)
- ❌ Game phức tạp hơn habits (đuôi vẫy chó)

### Patterns nên dùng:
- ✅ Variable rewards tạo anticipation (không biết hôm nay được gì)
- ✅ Collection drive (muốn có đủ bộ)
- ✅ Meaningful choices (quyết định ảnh hưởng outcome)
- ✅ Narrative cho meaning (không chỉ số, mà có câu chuyện)
- ✅ Social proof nhẹ nhàng (buddy thấy progress)

---

## Hệ thống 1: 🎲 Variable Reward Engine

### Concept
Mỗi lần check-in, ngoài reward cố định (cây lớn, +XP), có RANDOM BONUS với tỷ lệ khác nhau. Giống "loot drop" trong game.

### Reward Table

| Tier | Reward | Tỷ lệ | Trigger | Visual |
|------|--------|--------|---------|--------|
| Common | +10 XP (bình thường) | 60% | Mọi check-in | Cây lớn animation |
| Uncommon | +20 XP + Bướm bay qua | 20% | Random | Butterfly particle |
| Rare | Hạt giống mới (random species) | 8% | Random | Seed drop animation |
| Epic | 3x XP + Golden Rain | 5% | Random, tăng khi streak cao | Gold particle shower |
| Legendary | Rare plant variant unlock | 2% | Chỉ khi streak 14+ | Special bloom animation |
| Pity | Guaranteed rare sau 20 lần common | 100% | Pity counter đạt 20 | Surprise chest |

### Pity System
Tránh user không bao giờ nhận rare:
- Counter tăng +1 mỗi lần nhận Common
- Reset về 0 khi nhận Uncommon+
- Khi counter = 20 → guaranteed Rare+
- Khi counter = 50 → guaranteed Epic+

### Streak Luck Bonus
Streak cao = tỷ lệ rare tăng:
```
luckMultiplier = 1.0 + (currentStreak * 0.02)
// Streak 7 → 1.14x luck
// Streak 30 → 1.6x luck
// Streak 90 → 2.8x luck (mastered = very lucky)
```

### Code Structure

```dart
// lib/domain/services/reward_engine.dart
class RewardEngine {
  /// Roll reward cho 1 check-in
  static RewardDrop rollReward({
    required int currentStreak,
    required int pityCounter,
    required int gardenTier,
  });
}

enum RewardRarity { common, uncommon, rare, epic, legendary }

@freezed
class RewardDrop with _$RewardDrop {
  const factory RewardDrop({
    required RewardRarity rarity,
    required int xpBonus,
    String? unlockedSpecies,    // null nếu không unlock
    String? unlockedDecoration, // null nếu không unlock
    required String animationType,
    required String flavorText,  // "Một con bướm ghé thăm vườn!"
  }) = _RewardDrop;
}
```

---

## Hệ thống 2: 📜 Daily Quest System

### Concept
Mỗi sáng, 1 quest xuất hiện. Không bắt buộc, nhưng hoàn thành = bonus reward. Tạo lý do mở app và cảm giác "hôm nay có gì mới".

### Quest Types

| Category | Ví dụ | Reward |
|----------|-------|--------|
| Speed | "Hoàn thành morning stack trước 8h" | 2x XP cho stack đó |
| Streak | "Giữ streak habit X thêm 1 ngày" | +1 Shield |
| Variety | "Hoàn thành ít nhất 1 habit mỗi loại nutrient" | Fertilizer x3 |
| Social | "Gửi Cheer cho buddy" | +15 XP |
| Recovery | "Tưới lại cây đang héo" | Rare seed |
| Exploration | "Tap vào 3 cây để xem chi tiết" | +10 XP |
| Reflection | "Viết note cho 1 check-in hôm nay" | Mystery seed |

### Quest Selection Logic
```
Mỗi sáng (hoặc khi mở app lần đầu trong ngày):
1. Pool = tất cả quest types phù hợp với user hiện tại
2. Filter: loại quest không relevant (vd: không có buddy → skip Social)
3. Weight: ưu tiên quest liên quan đến habit đang yếu
4. Pick 1 quest (hoặc 2-3 cho user tier cao)
```

### Quest UI
- Banner nhỏ trên Home screen: "🎯 Quest hôm nay: ..."
- Tap để xem chi tiết + reward
- Auto-complete khi điều kiện đạt → celebration
- Nếu không hoàn thành → biến mất lặng lẽ (KHÔNG phạt)

### Code Structure

```dart
// lib/domain/entities/daily_quest.dart
@freezed
class DailyQuest with _$DailyQuest {
  const factory DailyQuest({
    required String id,
    required QuestType type,
    required String title,
    required String description,
    required QuestReward reward,
    required DateTime expiresAt,
    @Default(false) bool isCompleted,
    Map<String, dynamic>? conditions, // flexible conditions
  }) = _DailyQuest;
}

// lib/domain/services/quest_generator.dart
class QuestGenerator {
  /// Generate quest phù hợp cho user hôm nay
  static DailyQuest generateForToday({
    required List<Habit> habits,
    required UserProfile profile,
    required int gardenTier,
  });
}
```

---

## Hệ thống 3: 🌺 Collection & Species System

### Concept
Thay vì chỉ 4 loại cây (Rose, Oak, Bamboo, Sakura), mở rộng thành hệ thống collection với 30+ species, rare variants, và garden decorations.

### Plant Species (mở rộng)

| Rarity | Species | Cách unlock |
|--------|---------|-------------|
| Starter | 🌹 Rose, 🌳 Oak, 🎋 Bamboo, 🌸 Sakura | Mặc định |
| Common | 🌻 Sunflower, 🌷 Tulip, 🍀 Clover, 🌾 Wheat | Streak 7 bất kỳ |
| Uncommon | 🪻 Lavender, 🌺 Hibiscus, 🎄 Pine, 🌴 Palm | Streak 14 hoặc reward drop |
| Rare | 🪷 Lotus, 🌵 Cactus, 🍄 Mushroom, 🎍 Lucky Bamboo | Streak 30 hoặc rare drop |
| Epic | 🌲 Bonsai, 🪴 Monstera, 🌿 Fern Ancient | Weekly challenge reward |
| Legendary | 🌳 World Tree, 🌸 Eternal Sakura, 💎 Crystal Rose | Streak 90 / special event |

### Rare Variants
Mỗi species có chance nhỏ bloom thành variant đặc biệt:
- Golden variant (2% chance khi bloom)
- Crystal variant (0.5% chance)
- Rainbow variant (0.1% — flex item)

### Garden Decorations (không phải cây)

| Item | Unlock | Effect |
|------|--------|--------|
| 🪨 Đá tảng | Tier 1 unlock | Aesthetic |
| ⛲ Đài phun nước | 30 ngày total | +5% vitality passive |
| 🏮 Đèn lồng | Streak 14 any | Garden sáng hơn ban đêm |
| 🦋 Bướm trú ngụ | Resist bad habit 7 ngày | +luck cho reward rolls |
| 🐝 Tổ ong | 5 cây bloom cùng lúc | +10% growth speed |
| 🌈 Cầu vồng | Daily combo 7 ngày liên tiếp | Aesthetic + rare drop +5% |

### Collection Book UI
- Tab mới hoặc section trong Profile
- Grid hiển thị tất cả species (unlocked = color, locked = silhouette)
- Tap species → xem điều kiện unlock
- Progress: "12/30 species discovered"
- Rare variants có sparkle effect

### Code Structure

```dart
// lib/domain/entities/plant_species.dart
@freezed
class PlantSpecies with _$PlantSpecies {
  const factory PlantSpecies({
    required String id,
    required String name,
    required String emoji,
    required SpeciesRarity rarity,
    required String unlockCondition,
    @Default(false) bool hasGoldenVariant,
    @Default(false) bool hasCrystalVariant,
    required String assetPath,
  }) = _PlantSpecies;
}

// lib/domain/entities/garden_decoration.dart
@freezed
class GardenDecoration with _$GardenDecoration {
  const factory GardenDecoration({
    required String id,
    required String name,
    required String emoji,
    required String unlockCondition,
    String? passiveEffect,
    required String assetPath,
  }) = _GardenDecoration;
}

// lib/domain/services/collection_service.dart
class CollectionService {
  /// Check nếu user vừa unlock species/decoration mới
  static List<Unlockable> checkNewUnlocks(UserProfile profile, List<Habit> habits);
  
  /// Roll rare variant khi plant bloom
  static PlantVariant? rollVariant(PlantSpecies species, int luckMultiplier);
}
```

---

## Hệ thống 4: 💧 Resource Economy

### Concept
User earn và spend resources, tạo meaningful decisions. Không quá phức tạp — chỉ 3 resources chính.

### Resources

| Resource | Earn | Spend | Cap |
|----------|------|-------|-----|
| 💧 Water Drops | +3/check-in, +5/daily quest | Tưới cây héo (5 drops), Speed grow (10 drops) | 50 |
| 🌿 Fertilizer | +1/compound effect, +2/weekly challenge | Boost 1 cây lên stage nhanh hơn (3 fert) | 20 |
| 🌱 Seeds | +1/rare reward drop, +1/bloom harvest | Plant new species (1 seed + species unlocked) | 10 |

### Decisions tạo ra

| Situation | Choice |
|-----------|--------|
| Có 10 water drops, 2 cây đang héo | Tưới cây nào trước? Cây quan trọng hơn? |
| Có 3 fertilizer, 1 cây sắp bloom | Dùng ngay để bloom nhanh, hay save cho cây mới? |
| Có 1 seed, 2 species unlocked | Trồng Lotus hay Bonsai? |
| Daily quest cho +5 water | Có đáng làm quest khó hơn bình thường? |

### Economy Balance Rules
- Resources KHÔNG mất khi không dùng (no decay)
- Cap thấp → khuyến khích spend, không hoard
- Earn rate > spend rate nhẹ → user luôn cảm thấy "đủ"
- KHÔNG BAO GIỜ bán resources bằng tiền thật (no P2W)

### Code Structure

```dart
// lib/domain/entities/garden_resources.dart
@freezed
class GardenResources with _$GardenResources {
  const factory GardenResources({
    @Default(0) int waterDrops,   // cap 50
    @Default(0) int fertilizer,   // cap 20
    @Default(0) int seeds,        // cap 10
  }) = _GardenResources;
}

// lib/domain/services/economy_service.dart
class EconomyService {
  static GardenResources earn(GardenResources current, ResourceEarnEvent event);
  static GardenResources spend(GardenResources current, ResourceSpendAction action);
  static bool canAfford(GardenResources current, ResourceSpendAction action);
}
```

---

## Hệ thống 5: 📖 Narrative Layer

### Concept
Thay vì chỉ số khô khan, mỗi milestone có câu chuyện ngắn. Garden có "nhật ký" ghi lại hành trình. Tạo emotional connection.

### Narrative Moments

| Trigger | Narrative | Tone |
|---------|-----------|------|
| First plant | "Hạt giống đầu tiên đã được gieo. Mọi khu vườn vĩ đại đều bắt đầu từ đây." | Hopeful |
| First bloom | "Bông hoa đầu tiên nở! Vườn của bạn đang thức dậy." | Celebratory |
| First wilt | "Cây hơi khát nước... Đừng lo, ngày mai tưới lại là được." | Gentle |
| Streak 7 | "Một tuần kiên trì. Đất đã bắt đầu màu mỡ hơn." | Encouraging |
| Streak 30 | "Một tháng. Bạn không còn là người mới bắt đầu nữa." | Proud |
| Streak 90 | "Bậc thầy vườn. Cây này đã trở thành một phần của bạn." | Mastery |
| Recovery | "Cây đang ngủ đông, nhưng rễ vẫn sống. Hãy đánh thức nó." | Compassionate |
| Pest appear | "Có khách không mời đến vườn. Hãy kiên cường!" | Playful challenge |
| Pest eliminated | "Sâu bệnh đã bị đẩy lùi. Vườn an toàn trở lại." | Victorious |
| Garden full bloom | "Nhìn kìa — cả khu vườn đang rực rỡ. Đây là thành quả của bạn." | Awe |

### Gardener's Journal (UI)
- Accessible từ Profile hoặc Garden screen
- Timeline dọc, mỗi entry = 1 milestone
- Auto-generated, user không cần viết
- Có thể thêm note cá nhân (optional)
- Screenshot garden tại mỗi milestone (before/after)

### Seasonal Storyline (future)
- Mỗi mùa có theme + mini-story
- Spring: "Vườn thức dậy sau mùa đông"
- Summer: "Mùa thu hoạch — hái quả từ cây bloom"
- Autumn: "Chuẩn bị cho mùa nghỉ — strengthen roots"
- Winter: "Mùa nghỉ ngơi — reflect & plan"

### Code Structure

```dart
// lib/domain/entities/journal_entry.dart
@freezed
class JournalEntry with _$JournalEntry {
  const factory JournalEntry({
    required String id,
    required DateTime timestamp,
    required JournalEventType eventType,
    required String narrative,     // generated text
    String? userNote,              // optional user addition
    String? gardenSnapshotPath,   // screenshot path
    Map<String, dynamic>? metadata,
  }) = _JournalEntry;
}

// lib/domain/services/narrative_service.dart
class NarrativeService {
  /// Generate narrative text cho event
  static String generateNarrative(JournalEventType event, {Map<String, dynamic>? context});
  
  /// Check nếu có narrative moment mới cần ghi
  static JournalEntry? checkForNarrativeMoment(
    List<Habit> habits,
    List<HabitLog> recentLogs,
    UserProfile profile,
  );
}
```

---

## Tích hợp với Ecosystem Tiers

```mermaid
flowchart TD
    subgraph Tier_0[Tier 0 - Game cơ bản]
        T0A[Variable rewards - chỉ Common/Uncommon]
        T0B[Narrative moments cơ bản]
        T0C[4 starter species]
        T0D[Không có resources/quests]
    end

    subgraph Tier_1[Tier 1 - Game mở rộng]
        T1A[Full reward table active]
        T1B[Daily Quest xuất hiện]
        T1C[Resource economy bắt đầu - chỉ Water Drops]
        T1D[Collection book mở - 10 species available]
        T1E[Garden Vitality + soil visual]
    end

    subgraph Tier_2[Tier 2 - Game đầy đủ]
        T2A[All resources active]
        T2B[Weekly challenges]
        T2C[Compound effects + weather]
        T2D[20+ species + decorations]
        T2E[Rare variants possible]
        T2F[Nutrient diversity matters]
    end

    subgraph Tier_3[Tier 3 - Endgame]
        T3A[Pest/disease system]
        T3B[Legendary species]
        T3C[Seasonal events]
        T3D[Full narrative journal]
        T3E[Garden expansion - multiple plots]
    end

    Tier_0 -->|14 ngay + 3 habits| Tier_1
    Tier_1 -->|streak 7+| Tier_2
    Tier_2 -->|add bad habit| Tier_3
```

---

## Implementation Priority

### Wave 1 — Core Game Feel (làm trước)
1. Variable Reward Engine (random bonuses on check-in)
2. Narrative moments (text khi milestone)
3. Mở rộng species list (data + assets)

### Wave 2 — Daily Engagement
4. Daily Quest system
5. Collection Book UI
6. Resource economy (Water Drops only first)

### Wave 3 — Depth
7. Full resource economy (Fertilizer + Seeds)
8. Weekly challenges
9. Garden decorations
10. Rare variants

### Wave 4 — Endgame
11. Seasonal events framework
12. Gardener's Journal full UI
13. Garden expansion (multiple plots)
14. Legendary species + achievements

---

## Ví dụ: Một ngày chơi game (Tier 2 user)

```
7:00 — Mở app
  → Thấy: "🎯 Quest: Hoàn thành morning stack trước 8h → +2x XP"
  → Thấy: Garden đang sunny (vitality 78%)
  → Thấy: 3 cây cần tưới hôm nay

7:15 — Check-in "Uống nước" (habit 1)
  → Cây lớn animation
  → Roll: Uncommon! Bướm bay qua, +20 XP
  → Water drops: +3 (total: 23/50)
  → "1/3 habits done"

7:20 — Check-in "Thiền 5 phút" (habit 2)
  → Cây lớn animation
  → Roll: Common, +10 XP
  → Nutrient diversity: water ✓ sunlight ✓ (cần fertilizer nữa)

7:30 — Check-in "Đọc sách" (habit 3)
  → Cây lớn animation
  → Roll: Rare! 🌱 Seed drop! (+1 Lavender seed)
  → Daily Combo triggered! Golden hour animation
  → Nutrient diversity complete! +15 vitality bonus
  → Quest complete! "Morning stack trước 8h" → 2x XP applied
  → Celebration: "Cả khu vườn rực sáng! Bạn đã hoàn thành tất cả."

12:00 — Mở app check garden
  → Vitality: 92% (lên từ 78%)
  → Soil: đen mỡ màng
  → Notification: "Cây Lotus sắp bloom! Còn 2 ngày."

21:00 — Garden sunset review
  → "Hôm nay: 3/3 habits ✓, 1 rare drop, quest done"
  → Daily chest: +5 water drops
  → Journal entry auto: "Ngày thứ 15 liên tiếp. Vườn chưa bao giờ xanh đến thế."
```

---

## Metrics thành công cho Gamification

| Metric | Target | Ý nghĩa |
|--------|--------|----------|
| Check-in delight score | >4/5 survey | User thấy vui khi check-in |
| Daily quest completion | >40% | Quest hấp dẫn, không quá khó |
| Collection progress | >50% users unlock 10+ species trong 2 tháng | Drive đủ mạnh |
| Resource spend rate | >60% earned resources được spend | Economy balanced |
| Garden screen visits | +50% vs hiện tại | Garden hấp dẫn để xem |
| D7 retention | +20% | Game hook giữ chân tuần đầu |
| D30 retention | +30% | Long-term engagement |

---

## Ranh giới đạo đức

| Cho phép | KHÔNG cho phép |
|----------|---------------|
| Random rewards tạo delight | Loot boxes trả tiền thật |
| Daily quest tạo routine | Streak anxiety / guilt-tripping |
| Collection drive | Pay-to-win species |
| Gentle FOMO (seasonal plants) | Aggressive countdown timers |
| Social comparison nhẹ (buddy) | Public leaderboards gây áp lực |
| Narrative tạo meaning | Manipulative dark patterns |

---

## Tóm tắt

Game hấp dẫn vì 3 lý do:
1. **Anticipation** — "Hôm nay mình sẽ được gì?" (variable rewards + daily quest)
2. **Progress** — "Vườn mình đang lớn dần!" (collection + narrative + visual)
3. **Mastery** — "Mình đã giỏi hơn!" (tier unlock + rare variants + legendary)

Kết hợp với ecosystem redesign:
- Ecosystem = THẾ GIỚI (rules of nature)
- Gamification = LUẬT CHƠI (rewards, quests, collection)
- Cả hai cùng serve ý tưởng cốt lõi: chăm sóc vườn thói quen = một trò chơi đáng chơi mỗi ngày.
