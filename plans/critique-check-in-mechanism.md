# 🔍 Phản biện cơ chế Check-in & Chăm sóc vườn thói quen

> Ngày: 17/05/2026  
> Phạm vi: Toàn bộ flow từ khi user tap "Done" → plant state update → garden stats

---

## Tổng quan cơ chế hiện tại

```mermaid
flowchart TD
    A[User tap Done] --> B[CheckInQueueService.enqueue - WAL]
    B --> C[Tạo HabitLog với idempotencyKey]
    C --> D[Tính streak mới]
    D --> E[Tính plantStage từ streak milestones]
    E --> F[Tính consistencyScore30]
    F --> G[Reset consecutiveMissDays = 0]
    G --> H[Derive plantHealthState từ missDays]
    H --> I[Update Habit entity]
    I --> J[CheckInQueueService.dequeue]
```

---

## 🚨 Vấn đề CRITICAL — Phá vỡ lời hứa cốt lõi

### 1. Hệ thống sức khỏe kép mâu thuẫn nhau

**Hiện trạng:** Có 2 hệ thống song song:
- [`plantHealth`](lib/domain/entities/habit.dart:71) — int 0–100, tăng/giảm 10/20 mỗi lần
- [`plantHealthState`](lib/domain/entities/habit.dart:70) — enum derived từ `consecutiveMissDays`

**Vấn đề:** Hai hệ thống có thể mâu thuẫn:
- `plantHealth = 90` (cao) nhưng `plantHealthState = wilting` (2 miss days) → UI hiển thị gì?
- `plantHealth = 30` (thấp) nhưng `plantHealthState = healthy` (vừa check-in xong) → cây trông khỏe hay yếu?

**Đề xuất:** Loại bỏ `plantHealth` int, dùng DUY NHẤT `consecutiveMissDays` → derive `plantHealthState`. HP chỉ dùng cho animation/visual interpolation, KHÔNG phải logic.

---

### 2. WAL Queue không bao giờ replay

**Hiện trạng:** [`CheckInQueueService.initialize()`](lib/core/services/check_in_queue_service.dart:26) load pending keys từ storage, nhưng KHÔNG có code nào drain/replay chúng.

**Vấn đề:** Nếu app crash giữa enqueue và dequeue:
- Keys nằm mãi trong queue
- `hasPending()` trả về true mãi mãi
- Check-in bị mất — đúng vấn đề mà WAL hứa giải quyết

**Đề xuất:** Thêm `drainPendingQueue()` trong app startup flow, tạo lại HabitLog từ pending keys.

---

### 3. Consistency Score sai cho custom-frequency habits

**Hiện trạng:** [`_calculateConsistencyScore()`](lib/presentation/providers/habit_provider.dart:273) chia số ngày hoàn thành cho 30 (window days).

**Vấn đề:** Habit chỉ active Mon/Wed/Fri (3 ngày/tuần):
- 30 ngày → chỉ có ~13 ngày cần làm
- Hoàn thành 100% → score = 13/30 = 43%
- User thấy 43% dù đã perfect → mất động lực

**Đề xuất:** Mẫu số = số ngày habit thực sự active trong window (dựa trên `activeDays` field).

---

### 4. Skip Budget không bao giờ reset

**Hiện trạng:** [`skipBudgetRemaining`](lib/domain/entities/habit.dart:81) giảm khi skip, [`lastSkipBudgetReset`](lib/domain/entities/habit.dart:82) tồn tại nhưng KHÔNG có code reset.

**Vấn đề:** Sau 3 lần skip, user mất quyền skip vĩnh viễn. Trái với thiết kế "3 skip/tháng".

**Đề xuất:** Thêm monthly reset check trong app startup hoặc scheduled service.

---

### 5. Partial completion không được hỗ trợ

**Hiện trạng:** [`toggleCompletion()`](lib/presentation/providers/habit_provider.dart:104) luôn set `completedCount = 1`.

**Vấn đề:** Habit có `targetCount = 8` (uống 8 ly nước):
- User uống 7/8 ly → KHÔNG được ghi nhận gì
- Binary all-or-nothing → user bỏ cuộc khi gần đạt

**Đề xuất:** Thêm `incrementCompletion()` method, check-in thành công khi `completedCount >= targetCount`.

---

## ⚠️ Vấn đề HIGH — Ảnh hưởng UX nghiêm trọng

### 6. Stage advancement là all-or-nothing theo streak

**Hiện trạng:** Stage chỉ advance tại streak milestones cứng:
- 7 days → Sprout
- 14 days → Sapling  
- 21 days → Tree
- 30 days → Bloom

**Vấn đề:** User streak 29 ngày, miss 1 ngày → streak reset về 0 → MẤT TOÀN BỘ tiến trình stage. Cây vẫn ở stage cũ nhưng streak = 0, tạo cảm giác "đã mất hết".

**Đề xuất:** Dùng `consistencyScore30` hoặc tổng số ngày hoàn thành (không cần liên tiếp) để drive stage. Streak chỉ ảnh hưởng bonus/celebration.

---

### 7. Undo check-in phá hủy không hỏi

**Hiện trạng:** [`toggleCompletion()`](lib/presentation/providers/habit_provider.dart:114) khi `isCompleted = true` → xóa log + giảm streak.

**Vấn đề:**
- Double-tap vô tình → mất check-in + streak giảm
- Không có confirmation dialog
- Không có grace period (undo of undo)

**Đề xuất:** Thêm soft-delete với 5s undo snackbar, hoặc tách riêng action "undo" khỏi tap gesture.

---

### 8. Recovery quest math không restore về healthy

**Hiện trạng:** [`completeRecoveryQuest()`](lib/presentation/providers/habit_provider.dart:223) giảm `consecutiveMissDays` đi 1 mỗi quest.

**Vấn đề:** Từ hibernating (7+ miss days):
- Cần 3 quests (theo constant) → missDays = 7-3 = 4 → vẫn dormant!
- User hoàn thành đủ recovery quests nhưng cây vẫn dormant → confused

**Đề xuất:** Recovery quest nên reset missDays về threshold của state trước đó, không phải -1 mỗi lần.

---

### 9. Mastered state không bao giờ trigger

**Hiện trạng:** [`PlantHealthState.mastered`](lib/domain/entities/habit.dart:29) tồn tại, [`daysToMaster = 90`](lib/core/constants/app_constants.dart:25) được define.

**Vấn đề:** Không có code path nào set `plantHealthState = mastered`. User đạt 90 ngày streak nhưng không nhận được trophy state.

**Đề xuất:** Thêm check trong `toggleCompletion()`: nếu `newStreak >= daysToMaster` → set mastered.

---

### 10. Không có stage regression → mâu thuẫn visual

**Hiện trạng:** Plant stage chỉ đi lên, không bao giờ đi xuống.

**Vấn đề:** Cây ở Bloom stage nhưng `plantHealthState = hibernating` → visual nào? Hoa nở rực rỡ nhưng đang ngủ đông?

**Đề xuất:** Thêm gentle regression: sau X ngày dormant/hibernating, stage giảm 1 bậc. Nhưng KHÔNG bao giờ về seed (giữ lại ít nhất sprout).

---

## 📋 Vấn đề MEDIUM — Tính năng hứa nhưng chưa implement

### 11. Seasonal rest chưa implement

[`isSeasonal`](lib/domain/entities/habit.dart:91) và [`activeMonths`](lib/domain/entities/habit.dart:93) tồn tại nhưng không có logic check. Habit seasonal vẫn bị tính miss trong off-season.

### 12. Không có celebration differentiation

Check-in ngày 1 và ngày 89 cho cùng kết quả (streak+1, HP+10). Không có milestone recognition, XP bonus, hay animation đặc biệt trong action flow.

### 13. Garden stats dùng sai metric

[`Garden.fromHabits()`](lib/domain/entities/garden.dart:22) đếm `wilting` bằng `plantHealth <= 50`, bỏ qua `plantHealthState` enum. Hai nguồn truth khác nhau.

### 14. Time-of-day context bị bỏ phí

`completedAt` được lưu nhưng không dùng cho smart reminders hay pattern analysis.

---

## 🎯 Đề xuất cải thiện — Ưu tiên thực hiện

```mermaid
flowchart LR
    subgraph P0 - Must Fix
        A[Loại bỏ dual health system]
        B[Fix consistency score cho custom freq]
        C[Implement skip budget monthly reset]
        D[WAL drain on startup]
    end
    subgraph P1 - Should Fix
        E[Partial completion support]
        F[Stage advancement dựa trên tổng ngày]
        G[Undo với confirmation/grace period]
        H[Fix recovery quest math]
        I[Trigger mastered state]
    end
    subgraph P2 - Nice to Have
        J[Stage regression nhẹ]
        K[Seasonal rest logic]
        L[Celebration differentiation]
        M[Garden stats dùng đúng metric]
    end
```

---

## Chi tiết đề xuất P0

### P0-1: Unified Health System

```
// TRƯỚC: 2 nguồn truth
plantHealth: int (0-100)
plantHealthState: enum (from consecutiveMissDays)

// SAU: 1 nguồn truth duy nhất
consecutiveMissDays: int → derive plantHealthState
plantHealthState → derive visual appearance
// Xóa plantHealth field hoặc chuyển thành computed getter
```

### P0-2: Fix Consistency Score

```dart
int _calculateConsistencyScore(String habitId, List<HabitLog> allLogs, Habit habit) {
  // Tính số ngày habit THỰC SỰ active trong window
  int activeDaysInWindow;
  if (habit.frequency == HabitFrequency.custom && habit.activeDays.isNotEmpty) {
    // Đếm số ngày trong window mà weekday nằm trong activeDays
    activeDaysInWindow = _countActiveDaysInWindow(habit.activeDays, windowDays);
  } else {
    activeDaysInWindow = windowDays;
  }
  return ((uniqueDays.length / activeDaysInWindow) * 100).round().clamp(0, 100);
}
```

### P0-3: Skip Budget Reset

```dart
// Trong app startup hoặc daily check:
void _maybeResetSkipBudget(Habit habit) {
  final now = DateTime.now();
  final lastReset = habit.lastSkipBudgetReset;
  if (lastReset == null || now.month != lastReset.month || now.year != lastReset.year) {
    habitsNotifier.updateHabit(habit.copyWith(
      skipBudgetRemaining: AppConstants.maxSkipsPerMonth,
      lastSkipBudgetReset: now,
    ));
  }
}
```

### P0-4: WAL Drain on Startup

```dart
// Trong main.dart hoặc app initialization:
static Future<void> drainPendingQueue(Ref ref) async {
  if (!CheckInQueueService.hasPending()) return;
  for (final key in CheckInQueueService.pendingKeys) {
    // Parse habitId từ key format: habitId_timestamp
    final habitId = key.split('_').first;
    // Check if log already exists (idempotency)
    final exists = ref.read(todayLogsProvider).any((l) => l.idempotencyKey == key);
    if (!exists) {
      // Re-create the log
      // ...
    }
    await CheckInQueueService.dequeue(key);
  }
}
```

---

## Tóm tắt

| Mức độ | Số lượng | Ảnh hưởng |
|--------|----------|-----------|
| CRITICAL | 5 | Phá vỡ core promise, data sai |
| HIGH | 5 | UX tệ, user mất động lực |
| MEDIUM | 4 | Feature gaps, inconsistency |

Ưu tiên #1 là **unified health system** vì nó ảnh hưởng đến mọi thứ khác: UI, garden stats, recovery logic, và stage transitions đều phụ thuộc vào "cây đang khỏe hay yếu" — mà hiện tại có 2 câu trả lời khác nhau cho cùng 1 câu hỏi.
