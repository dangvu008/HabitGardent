# 🌱 Habit Garden - Brainstorm Document

> Ngày: 13/05/2026
> Mục tiêu: Xây dựng ứng dụng giúp người dùng kiên trì giữ thói quen tốt, loại bỏ thói quen xấu

---

## 1. Bối cảnh & Mục tiêu

### Vấn đề cần giải quyết
- Người dùng khó duy trì thói quen tốt lâu dài
- Thiếu động lực sau vài ngày/tuần đầu
- Không có hệ thống theo dõi trực quan
- Thiếu trách nhiệm (accountability) khi làm một mình

### Quyết định ban đầu
- **Platform**: Mobile app (Flutter) cho cả iOS/Android
- **Đối tượng**: Chung chung, mọi lứa tuổi
- **Backend**: Supabase (Auth + DB + Realtime + Storage)
- **Approach**: Offline-first, sync khi có mạng

---

## 2. Nền tảng tâm lý học

App dựa trên các framework đã được chứng minh:

### Atomic Habits (James Clear)
- **Habit Stacking**: Gắn thói quen mới vào thói quen cũ
- **2-Minute Rule**: Bắt đầu cực nhỏ
- **Identity-based habits**: Tập trung vào "tôi là ai" thay vì "tôi làm gì"
- **Make it obvious, attractive, easy, satisfying**

### Tiny Habits (BJ Fogg)
- Bắt đầu cực nhỏ
- Gắn với anchor moment (thời điểm neo)
- Celebrate ngay lập tức

### Habit Loop (Charles Duhigg)
- Cue → Routine → Reward
- Hiểu trigger để thay đổi routine

---

## 3. Phân tích đối thủ

| App | Ưu điểm | Nhược điểm |
|-----|----------|------------|
| Habitica | Game hóa sâu, RPG elements | Quá phức tạp, overwhelm |
| Streaks | Đơn giản, đẹp | Thiếu chiều sâu, không social |
| Loop Habit Tracker | Miễn phí, thống kê tốt | UI cũ, thiếu gamification |
| Forest | Visual đẹp (trồng cây) | Chỉ focus timer, không habit |
| Atomic Habits app | Lý thuyết tốt | Thực hành chưa đủ |

### Cơ hội khác biệt
- Kết hợp visual gamification (như Forest) + habit tracking (như Streaks) + social (mới)
- Garden theme trực quan hơn RPG
- Habit stacking là tính năng ít app có
- Buddy system tạo accountability

---

## 4. Ba trụ cột chính

### 🌱 Trụ cột 1: Garden Theme (Gamification trực quan)

**Concept**: Mỗi thói quen = một cây trong vườn

| Hành động | Hiệu ứng |
|-----------|----------|
| Hoàn thành habit | Cây được tưới, +10 HP, tiến gần stage tiếp theo |
| Bỏ lỡ 1 ngày | Cây mất 20 HP, bắt đầu héo |
| Bỏ lỡ 3 ngày liên tiếp | Cây chết, trở về seed |
| Streak 7 ngày | Cây lên 1 stage |
| Streak 30 ngày | Cây nở hoa đặc biệt |
| Dùng Shield | Bảo vệ cây 1 ngày (1 shield miễn phí/tuần) |

**Plant Stages**: Seed → Sprout → Sapling → Tree → Bloom

**Plant Types** (user chọn khi tạo habit):
- 🌹 Rose
- 🌳 Oak
- 🎋 Bamboo
- 🌸 Sakura

**Tại sao hiệu quả**:
- Visual feedback tức thì (cây lớn lên)
- Loss aversion (không muốn cây chết)
- Collection instinct (muốn vườn đẹp)
- Progress visible (nhìn thấy sự tiến bộ)

---

### 🔗 Trụ cột 2: Habit Stacking

**Concept**: Xây dựng chuỗi thói quen gắn với anchor moment

**Flow**:
```
Anchor Moment: Sau khi thức dậy
  → Habit 1: Uống 1 ly nước
  → Habit 2: Thiền 5 phút
  → Habit 3: Viết journal
  → Reward: Cả stack hoàn thành = bonus XP
```

**Stack Runner (Focus Mode)**:
- Chế độ tập trung, từng habit một
- Timer đếm ngược (optional)
- Swipe để chuyển sang habit tiếp theo
- Hoàn thành cả stack = celebration animation

**Tại sao hiệu quả**:
- Giảm decision fatigue (không cần nghĩ "làm gì tiếp")
- Tận dụng momentum (đã bắt đầu thì dễ tiếp tục)
- Context-dependent memory (gắn với thời điểm cụ thể)

---

### 🤝 Trụ cột 3: Accountability Buddy

**Concept**: Kết nối với bạn bè để tạo trách nhiệm

**Rules**:
- Mỗi user tối đa 3 buddy pairs active
- Buddy nhận notification khi bạn hoàn thành/bỏ lỡ
- Có thể gửi "Cheer" (cổ vũ) hoặc "Nudge" (nhắc nhở nhẹ)
- Milestone sharing tự động (streak 7, 30, 100 ngày)
- **Privacy-first**: Không chia sẻ chi tiết habit, chỉ progress chung

**Tại sao hiệu quả**:
- Social accountability (không muốn làm bạn thất vọng)
- Positive reinforcement từ người khác
- Healthy competition
- Shared journey (không cô đơn)

---

## 5. Ý tưởng bổ sung

### Anti-Habit (Loại bỏ thói quen xấu)
- Theo dõi ngày "sạch" (không làm thói quen xấu)
- Nút "I'm tempted" → hiện lý do WHY + gợi ý thói quen thay thế
- Nút "I resisted!" → celebrate
- Nút "I slipped" → reset nhẹ nhàng, không phán xét

### WHY Journal
- Mỗi habit gắn với lý do sâu xa
- Hiện lên khi muốn bỏ cuộc
- Identity-based: "Tôi là người đọc sách" thay vì "Tôi phải đọc sách"

### Chế độ "Khởi động nhẹ" (2-Minute Rule)
- Bắt đầu với phiên bản mini
- "Đọc 1 trang" thay vì "Đọc 30 phút"
- Sau 7 ngày → gợi ý tăng dần

### Smart Suggestions
- Gợi ý habit phổ biến khi tạo mới
- Gợi ý thời gian tốt nhất dựa trên pattern
- Gợi ý habit bổ sung (đã tập thể dục → nên uống nước)

### Kho thói quen (Habit Library)
**Concept**: Một kho thói quen tốt nên học và thói quen xấu nên loại bỏ, giúp người dùng chọn mẫu có sẵn thay vì phải tự nghĩ từ đầu.

**Mục tiêu chính**:
- Giảm friction khi tạo habit mới
- Giúp người mới biết nên bắt đầu từ đâu
- Chuẩn hóa thói quen theo công thức dễ làm: bản đầy đủ + bản 2 phút + WHY + anchor gợi ý
- Cho phép cộng đồng chia sẻ routine/thói quen hiệu quả nhưng vẫn cần kiểm duyệt

**Phân loại nội dung**:
| Nhóm | Ví dụ | Cách áp dụng |
|------|-------|--------------|
| Thói quen tốt cần học | Uống nước, đọc sách, thiền, tập thể dục, ngủ sớm | Add to Garden |
| Thói quen xấu cần loại bỏ | Lướt mạng xã hội, thức khuya, ăn vặt, trì hoãn | Start Anti-Habit |
| Routine/Stack mẫu | Morning Reset, Deep Work Start, Sleep Wind-down | Add as Stack |
| Theo mục tiêu | Sức khỏe, học tập, năng suất, tinh thần, tài chính cá nhân | Browse by Goal |

**Habit Template nên có**:
- Tên thói quen
- Loại: good habit / anti-habit / stack
- Mục tiêu người dùng muốn đạt
- Phiên bản 2 phút
- Phiên bản đầy đủ
- Anchor moment gợi ý
- WHY mẫu để người dùng chỉnh sửa
- Tần suất khuyến nghị
- Plant type gợi ý
- Mức độ khó: Easy / Medium / Hard
- Tags: morning, focus, health, study, sleep, no-social-media

**Sharing rules**:
- Người dùng có thể chia sẻ habit/stack của mình dưới dạng template, không chia sẻ log cá nhân
- Template gửi lên cần qua trạng thái Pending → Approved → Published
- Có nút Save/Apply, Like, Report
- Không cho phép nội dung y tế cực đoan, thử thách nguy hiểm, hoặc thói quen gây hại
- Privacy-first: không lộ streak, lịch sử check-in, buddy, note cá nhân

**UX áp dụng nhanh**:
```
Browse Library
  → Chọn "Ngủ trước 23:00"
  → Xem WHY, bản 2 phút, tần suất, độ khó
  → [Apply to My Garden]
  → Chỉnh reminder/anchor nếu muốn
  → Tạo habit trong 1 bước
```

**MVP đề xuất**:
- Giai đoạn đầu chỉ cần curated templates do app cung cấp
- Community sharing để Phase sau, khi đã có moderation và report flow
- Kho thói quen nên xuất hiện trong Add Habit screen, không cần thêm tab mới

### Shield Mechanic
- 1 shield miễn phí mỗi tuần
- Bảo vệ streak khi lỡ 1 ngày
- Giảm áp lực "all or nothing"
- Có thể earn thêm shield qua achievements

---

## 6. Gamification System

### XP & Level
| Action | XP |
|--------|-----|
| Complete 1 habit | +10 XP |
| Complete all habits in a day | +25 XP bonus |
| Complete a stack | +25 XP bonus |
| 7-day streak | +50 XP |
| 30-day streak | +200 XP |
| Level up | mỗi 100 XP |

### Achievements (20+ badges)
- 🌱 First Seed: Tạo habit đầu tiên
- 🔥 On Fire: 7-day streak
- 🏔️ Mountain: 30-day streak
- 💯 Century: 100-day streak
- 🌳 Forest: 5 cây đạt Tree stage
- 🌸 Full Bloom: 1 cây đạt Bloom
- 🔗 Chain Master: Hoàn thành stack 7 ngày liên tiếp
- 🤝 Better Together: Thêm buddy đầu tiên
- 🌅 Early Bird: Hoàn thành trước 7AM 7 ngày
- 🦉 Night Owl: Hoàn thành sau 10PM 7 ngày

---

## 7. UI/UX Design Direction

### Navigation: Bottom Tab Bar (5 tabs)
1. 🏠 **Home** - Today's habits, one-tap check-in
2. 🌱 **Garden** - Visual garden with animated plants
3. 📚 **Stacks** - Habit stacking management
4. 🤝 **Buddy** - Social accountability
5. 👤 **Profile** - Stats, achievements, settings

### Habit Library Entry Points
- **Add Habit**: tab chọn giữa "Tự tạo" và "Kho thói quen"
- **Home empty state**: gợi ý 3 thói quen phổ biến để bắt đầu nhanh
- **Anti-Habit screen**: gợi ý thói quen thay thế từ Library khi người dùng bấm "I'm tempted"
- **Stack Builder**: chọn routine mẫu rồi chỉnh lại theo lịch cá nhân

### Design System
| Element | Spec |
|---------|------|
| Primary Color | Green gradient (#4CAF50 → #81C784) |
| Accent | Warm amber (#FFB74D) for streaks/fire |
| Error/Wilting | Soft red (#EF5350) |
| Background Light | Cream/warm white (#FFF8E1) |
| Background Dark | Dark green (#1B5E20) |
| Font UI | Inter |
| Font Headings | Nunito (playful) |
| Border Radius | 16px cards, 24px buttons |
| Animations | Lottie for plant growth, confetti, water drops |
| Icons | Custom plant icons + Phosphor Icons |

### Key UX Principles
- **One-tap check-in**: Không cần mở detail để mark done
- **Minimal friction**: Tối đa 5-7 habits active
- **Celebrate small wins**: Micro-animations khi hoàn thành
- **No shame**: Bỏ lỡ = nhắc nhở nhẹ nhàng, không phán xét
- **Progressive disclosure**: Bắt đầu đơn giản, mở khóa tính năng dần

### Notification Strategy
| Trigger | Message Style | Timing |
|---------|--------------|--------|
| Reminder | "🌱 Cây Thiền đang chờ được tưới nước!" | User-set time |
| Streak risk | "🥀 Cây Đọc sách sắp héo! Còn 2h để cứu" | 2h before midnight |
| Buddy activity | "👏 Lan Anh vừa hoàn thành 5/5 hôm nay!" | Realtime |
| Milestone | "🎉 Streak 7 ngày! Cây Thiền vừa lên Sapling!" | On achievement |
| Nudge from buddy | "👊 Hoàng nhắc bạn: Đừng quên tập thể dục!" | When sent |

---

## 8. Wireframes (Text-based)

### Home Screen
```
┌─────────────────────────────┐
│  Good morning, Minh! 🌤️     │
│  Level 12 · 2,450 XP        │
│─────────────────────────────│
│  🌳 Garden: 5 healthy, 1 wilting │
│  🔥 Best streak: 23 days    │
│─────────────────────────────│
│  TODAY - 4/6 completed       │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━  │
│  ✅ Uống 2L nước    🌿 Lv3  │
│  ✅ Thiền 10 phút   🌸 Lv5  │
│  ✅ Đọc sách 30p    🌳 Lv4  │
│  ⬜ Tập thể dục     🌱 Lv2  │
│  ✅ Viết journal     🌿 Lv3  │
│  ⬜ Không lướt MXH   🌱 Lv1  │
│         [+ Add Habit]        │
│─────────────────────────────│
│  🏠    🌱    📚    🤝    👤  │
└─────────────────────────────┘
```

### Garden Screen
```
┌─────────────────────────────┐
│  🌱 My Garden               │
│  "Khu vườn kiên trì"        │
│─────────────────────────────│
│    🌸    🌳    🌿            │
│      🌱    🌺    🌳          │
│    🥀    🌿    🌱            │
│  (Interactive garden view)   │
│─────────────────────────────│
│  🌳 Blooming: 2             │
│  🌿 Growing: 4              │
│  🌱 Seedling: 2             │
│  🥀 Wilting: 1              │
│  [🛡️ Shield available: 1]   │
│─────────────────────────────│
│  🏠    🌱    📚    🤝    👤  │
└─────────────────────────────┘
```

### Stack Runner (Focus Mode)
```
┌─────────────────────────────┐
│                     [✕ Exit] │
│        Step 2 of 4           │
│     ┌─────────────────┐     │
│     │   🧘 Thiền      │     │
│     │   5 phút        │     │
│     │    04:32        │     │
│     │   remaining     │     │
│     └─────────────────┘     │
│  "Hít thở sâu, thả lỏng"   │
│  ● ● ○ ○                    │
│     [⏭️ Done - Next]        │
│     [⏩ Skip this one]       │
└─────────────────────────────┘
```

### Anti-Habit Screen
```
┌─────────────────────────────┐
│  🚫 Không lướt MXH          │
│  Day 5 clean 🎉             │
│─────────────────────────────│
│  [I'm tempted right now]     │
│  → "Nhớ lại lý do:          │
│   Tôi muốn có thời gian     │
│   chất lượng với gia đình"   │
│  → Thay vì lướt MXH:        │
│   · Đọc 5 trang sách 📖    │
│   · Đi bộ 5 phút 🚶        │
│   · Gọi cho 1 người bạn 📞 │
│  [✅ I resisted!]            │
│  [😔 I slipped - reset]     │
└─────────────────────────────┘
```

---

## 9. Tech Stack

### Frontend - Flutter
| Category | Package | Lý do |
|----------|---------|-------|
| State Management | flutter_riverpod ^2.5 | Type-safe, testable |
| Code Gen | riverpod_annotation ^2.3 | Giảm boilerplate |
| Local DB | isar ^3.1 | Nhanh, offline-first |
| Remote DB | supabase_flutter ^2.5 | All-in-one backend |
| Routing | go_router ^14.0 | Declarative, deep linking |
| Models | freezed_annotation ^2.4 | Immutable, union types |
| Notifications | flutter_local_notifications ^17.0 | Local scheduling |
| Animations | lottie ^3.1 | Plant growth animations |
| Charts | fl_chart ^0.68 | Statistics visualization |

### Backend - Supabase
- Authentication (Email + Google + Apple)
- PostgreSQL with Row Level Security
- Realtime Subscriptions (buddy activity)
- Edge Functions (cron jobs, push notifications)
- Storage (avatars)

### Architecture
- Clean Architecture + Riverpod
- Offline-first (Isar local → Supabase sync)
- Conflict resolution: Last-write-wins

---

## 10. Data Model

### Core Entities
- **USER**: id, email, display_name, avatar_url, total_xp, level
- **HABIT**: id, user_id, title, description, why_reason, type (good/bad), frequency, plant_type, plant_stage, plant_health, current_streak, best_streak
- **HABIT_LOG**: id, habit_id, log_date, completed_count, note, mood
- **HABIT_STACK**: id, user_id, name, anchor_moment, preferred_time
- **GARDEN**: id, user_id, name, total_plants, healthy_plants, wilted_plants
- **PLANT**: id, habit_id, garden_id, stage, health_points, days_alive
- **HABIT_TEMPLATE**: id, title, description, type, goal_category, difficulty, suggested_frequency, mini_version, full_version, suggested_anchor, why_prompt, plant_type, author_id, source_type, status, saves_count, likes_count
- **TEMPLATE_TAG**: id, template_id, tag
- **TEMPLATE_REVIEW**: id, template_id, reviewer_id, status, reason, reviewed_at
- **BUDDY_PAIR**: id, user_a_id, user_b_id, status
- **BUDDY_MESSAGE**: id, pair_id, sender_id, content, msg_type
- **ACHIEVEMENT**: id, code, title, description, icon, xp_reward
- **USER_ACHIEVEMENT**: id, user_id, achievement_id, unlocked_at

---

## 11. Roadmap

### Phase 1: MVP Core (v0.1 → v1.0) ⚠️ CẦN KIỂM CHỨNG
- Project setup, theme, routing
- Auth (email + skip offline)
- Habit CRUD (good + bad)
- Daily check-in (one-tap)
- Streak logic
- Basic Garden (static plants)
- Onboarding

### Phase 2: Garden & Gamification (v1.1 → v1.5)
- Animated Garden (Lottie)
- Plant Health System (HP decay, watering)
- Shield mechanic
- XP & Level system
- Achievements (20+ badges)
- Heatmap calendar
- Celebration animations

### Phase 3: Habit Stacking (v1.6 → v2.0)
- Stack Builder (drag-drop)
- Anchor Moments
- Stack Runner (focus mode + timer)
- Anti-habit UX (temptation button)
- WHY Journal
- Smart Suggestions
- Curated Habit Library (good habits, anti-habits, routine templates)

### Phase 4: Social - Buddy System (v2.1 → v2.5)
- Buddy matching & invite
- Activity feed
- Cheer & Nudge
- Buddy chat
- Milestone sharing
- Privacy controls
- Realtime updates
- Community Habit Sharing (submit, approve, report templates)

### Phase 5: Polish & Scale (v2.6 → v3.0)
- AI Insights (pattern analysis)
- Home screen widgets
- Apple Watch / WearOS
- Multiple garden themes
- Data export
- Localization (VI + EN)
- Performance optimization

---

## 12. Kết luận

### Điểm mạnh của Habit Garden so với đối thủ
1. **Visual + Emotional**: Garden theme tạo kết nối cảm xúc (không muốn cây chết)
2. **Science-based**: Habit stacking dựa trên Atomic Habits
3. **Habit Library**: Người dùng không phải tự nghĩ từ đầu, có thể áp dụng thói quen/routine mẫu nhanh
4. **Social nhưng private**: Buddy system không invasive
5. **Progressive**: Bắt đầu đơn giản, mở khóa dần
6. **Offline-first**: Hoạt động mọi lúc, không cần internet

### Rủi ro cần lưu ý
- Gamification quá mức → overwhelm (giải pháp: progressive disclosure)
- Social features → privacy concerns (giải pháp: privacy-first design)
- Quá nhiều tính năng → scope creep (giải pháp: strict MVP phasing)
- Retention sau 30 ngày (giải pháp: long-term goals, garden evolution)
- Nội dung community kém chất lượng hoặc gây hại → cần curated templates trước, community sharing sau, có moderation/report

---

## 13. Phản biện sản phẩm

### Điểm mạnh thật sự
Habit Garden có một metaphor dễ hiểu: thói quen là cây, hoàn thành là tưới nước, bỏ lỡ là héo. Đây là lợi thế vì người dùng không cần học hệ thống phức tạp như RPG. App cũng đang dựa trên các nguyên lý hành vi đúng hướng: bắt đầu nhỏ, gắn với anchor, phản hồi tức thì, và giảm cảm giác tội lỗi khi thất bại.

### Điểm yếu cần sửa ngay
1. **Đối tượng "mọi lứa tuổi" quá rộng**  
   Nếu build cho tất cả mọi người, sản phẩm sẽ thành một habit tracker phổ thông với theme cây cối. Cần chọn một beachhead audience cụ thể trước: ví dụ sinh viên/người đi làm trẻ đang muốn xây routine buổi sáng và giảm lướt mạng xã hội.

2. **Ba trụ cột đang cạnh tranh nhau**  
   Garden, Habit Stacking, và Buddy đều có thể là sản phẩm riêng. Nếu đưa cả 3 vào sớm, MVP sẽ nặng, khó test, và khó biết feature nào thật sự tạo retention.

3. **Cơ chế cây chết có thể phản tác dụng**  
   Loss aversion giúp tạo động lực, nhưng "bỏ lỡ 3 ngày = cây chết" dễ tạo shame spiral: người dùng thất bại rồi bỏ app luôn. Cần chuyển từ "phạt" sang "phục hồi": cây héo, cần recovery quest, không reset thô bạo về seed.

4. **Buddy system là rủi ro lớn hơn giá trị ở giai đoạn đầu**  
   Social accountability hấp dẫn trên giấy, nhưng cần network effect, privacy, notification etiquette, abuse prevention, và moderation. Với MVP, đây không nên là trụ cột build sớm.

5. **Smart Suggestions và AI Insights chưa có dữ liệu để thông minh**  
   Các tính năng này chỉ nên xuất hiện sau khi app đã có log hành vi đủ dày. Đưa vào sớm sẽ thành template suggestion, dễ tạo cảm giác "AI giả".

6. **Roadmap đang có dấu hiệu ảo tiến độ**  
   Tài liệu ghi Phase 1 DONE, nhưng cần kiểm chứng bằng code, test, build log, và hành vi thật trong app. Trạng thái roadmap nên phản ánh bằng bằng chứng, không bằng cảm giác hoàn thành.

### Câu hỏi sắc bén nhất
**Người dùng mở Habit Garden vì điều gì mà Streaks, Loop, Habitica, Notion template, hoặc giấy bút không giải quyết đủ tốt?**

Nếu câu trả lời chỉ là "đẹp hơn và có cây", sản phẩm chưa đủ khác biệt. Nếu câu trả lời là "giúp người mới xây routine không bỏ cuộc sau lần fail đầu tiên", hướng sản phẩm sắc hơn nhiều.

---

## 14. Định hướng cải tiến đề xuất

### Beachhead audience
**Người đi làm trẻ hoặc sinh viên bận rộn, đã từng thử habit tracker nhưng bỏ sau 1-2 tuần vì cảm thấy bị phạt khi miss streak.**

Nhóm này đủ cụ thể để thiết kế onboarding, notification, tone, và MVP. Họ cần một hệ thống nhẹ, cảm xúc tích cực, giúp quay lại sau khi trượt nhịp.

### Positioning mới
> Habit Garden là habit tracker giúp bạn xây routine bền vững bằng một khu vườn phục hồi: mỗi thói quen là một cây, mỗi ngày hoàn thành là tưới nước, mỗi lần bỏ lỡ là cơ hội hồi phục thay vì reset thất bại.

Điểm khác biệt nên chuyển từ **"garden gamification + stacking + buddy"** sang:

1. **Recovery-first habit tracking**: miss không phá hỏng toàn bộ tiến trình.
2. **Tiny start by default**: mỗi habit có phiên bản 2 phút ngay từ lúc tạo.
3. **Visual progress that survives imperfection**: vườn phản ánh nỗ lực dài hạn, không chỉ streak hoàn hảo.

### Trụ cột nên sắp lại

| Ưu tiên | Trụ cột | Vai trò |
|---------|---------|---------|
| P0 | Garden + Recovery | Core differentiation |
| P0 | Tiny Habit Builder | Giảm friction khi bắt đầu |
| P1 | Curated Habit Library | Giúp người dùng áp dụng habit/anti-habit nhanh, giảm blank-page problem |
| P1 | Habit Stacking | Tăng chiều sâu sau khi có thói quen cơ bản |
| P2 | Buddy | Social layer sau khi retention cá nhân ổn |
| P2 | Community Habit Sharing | Chỉ mở khi có moderation, report, và tiêu chuẩn template rõ |
| P3 | AI/Smart Suggestions | Chỉ làm khi có dữ liệu hành vi đủ tốt |

### Luật game nên sửa

| Hiện tại | Vấn đề | Đề xuất |
|----------|--------|---------|
| Bỏ lỡ 3 ngày cây chết | Dễ gây bỏ cuộc | Cây vào trạng thái Dormant, cần 1-3 recovery actions để hồi |
| Shield 1 lần/tuần | Có thể biến thành streak loophole | Shield chỉ bảo vệ visual decay, không giả vờ là đã hoàn thành |
| Streak là trung tâm | All-or-nothing | Thêm Consistency Score theo 7/30 ngày |
| +XP cho mọi hành động | Dễ thành điểm số rỗng | XP mở cosmetic nhẹ, không làm core UX phụ thuộc vào grind |
| Nhiều badge sớm | Overwhelm | MVP chỉ 5-7 achievement có ý nghĩa |

---

## 15. MVP sắc hơn

### MVP nên kiểm chứng một giả thuyết duy nhất
**Giả thuyết:** Nếu habit tracker giảm cảm giác thất bại sau khi miss và cho người dùng thấy tiến bộ dài hạn bằng garden visual, người dùng sẽ quay lại sau ngày bỏ lỡ nhiều hơn app streak truyền thống.

### MVP Scope
**In**
- Onboarding chọn 1 mục tiêu chính: build habit tốt, bỏ habit xấu, hoặc routine buổi sáng.
- Kho thói quen curated với 20-30 template đầu tiên để người dùng áp dụng nhanh.
- Tạo tối đa 3 habits trong tuần đầu.
- Mỗi habit có:
  - version đầy đủ,
  - version 2 phút,
  - WHY reason,
  - anchor moment optional.
- Home one-tap check-in.
- Garden static nhưng có trạng thái rõ: Healthy, Thirsty, Wilting, Dormant, Blooming.
- Recovery flow khi miss: "Làm bản 2 phút hôm nay để hồi cây".
- Consistency Score 7 ngày và 30 ngày.
- Local-first data. Supabase/Auth có thể để sau nếu chưa cần multi-device.

**Out**
- Buddy system.
- Realtime social feed.
- Community habit submission/sharing.
- Rating/comment công khai cho template.
- AI Insights.
- Chat.
- 20+ achievements.
- WearOS/Apple Watch.
- Multiple garden themes.
- Lottie phức tạp nếu chưa có asset chuẩn.

### Success metrics
| Metric | Vì sao quan trọng |
|--------|-------------------|
| D1 retention | Onboarding có đủ nhẹ không |
| D7 retention | Habit loop ban đầu có giữ được không |
| Return-after-miss rate | Core differentiation có thật không |
| Avg active habits/user | Người dùng có bị quá tải không |
| Recovery action completion | Flow phục hồi có hiệu quả không |

### North Star tạm thời
**Số người dùng hoàn thành ít nhất 1 recovery action trong vòng 24h sau khi miss.**

Metric này tốt hơn "số streak dài" vì nó đo đúng lời hứa khác biệt: giúp người dùng quay lại sau khi trượt nhịp.

---

## 16. One-pager cải tiến

### Problem Statement
Làm sao giúp người mới xây thói quen quay lại sau khi bỏ lỡ, thay vì cảm thấy thất bại và bỏ app?

### Recommended Direction
Tập trung Habit Garden thành một **recovery-first habit tracker**. Garden theme không chỉ để đẹp, mà là cơ chế cảm xúc giúp người dùng thấy tiến bộ vẫn còn đó ngay cả khi họ không hoàn hảo. Streak vẫn tồn tại, nhưng không được là trung tâm duy nhất.

MVP nên bỏ social và AI để tập trung vào loop cốt lõi: tạo habit nhỏ, check-in nhanh, thấy cây thay đổi, miss thì có recovery action nhẹ, quay lại được trong 24h. Nếu loop này không giữ được người dùng, Buddy và AI cũng không cứu được sản phẩm.

### Key Assumptions to Validate
- [ ] Người dùng thật sự bỏ habit tracker vì shame/reset streak, không chỉ vì quên dùng app.
- [ ] Garden visual đủ tạo emotional attachment để người dùng quay lại.
- [ ] Recovery action 2 phút làm tăng khả năng quay lại sau miss.
- [ ] Habit Library làm tăng tỷ lệ tạo habit đầu tiên so với màn hình tự tạo trống.
- [ ] Giới hạn 3 habits ban đầu giúp retention tốt hơn cho phép tạo không giới hạn.
- [ ] Người dùng chấp nhận một app cá nhân trước khi cần social accountability.

### Not Doing
- **Không build Buddy ở MVP** — chưa có retention cá nhân thì social chỉ làm tăng complexity.
- **Không mở community sharing ở MVP** — cần kiểm duyệt, report, và tiêu chuẩn nội dung trước.
- **Không build AI Insights sớm** — chưa có dữ liệu đủ để insight đáng tin.
- **Không dùng cây chết/reset mạnh** — trái với positioning recovery-first.
- **Không mở quá nhiều habit lúc đầu** — app cần giúp người dùng tập trung, không chiều mọi ý muốn.
- **Không biến gamification thành RPG** — Garden phải nhẹ, cảm xúc, dễ hiểu.

### Open Questions — ✅ ĐÃ CHỐT

| # | Câu hỏi | Quyết định | Lý do |
|---|---------|-----------|-------|
| 1 | Beachhead audience? | ✅ **Người đi làm trẻ và sinh viên bận rộn**, đã từng thử habit tracker nhưng bỏ sau 1-2 tuần | Đủ rộng để test, đủ cụ thể để thiết kế. Nỗi đau chính: thiếu kiên trì, bỏ cuộc khi miss streak |
| 2 | Thị trường/ngôn ngữ? | ✅ **Việt Nam trước, UI tiếng Việt** | Tone "không phán xét", recovery, WHY Journal cần ngôn ngữ gần gũi. Song ngữ thêm sau khi core loop ổn |
| 3 | Supabase/Auth trong MVP? | ✅ **Local-first, không cần đăng nhập** | Habit app cần vào nhanh, tạo habit nhanh. Đăng ký quá sớm = friction. Auth khi cần sync/backup |
| 4 | Visual garden? | ✅ **Icon tĩnh/custom lightweight** | Kiểm chứng loop trước. Animation đẹp nhưng không nên là blocker. Lottie đầu tư sau khi retention ổn |
| 5 | Kho thói quen ban đầu? | ✅ **Team tự curate 20-30 template** | Chất lượng template quyết định trải nghiệm ban đầu. Community contribution Phase sau, cần moderation |

---

## 17. Recovery Quest System — Deep Design

> Đây là **core differentiator**. "Recovery-first" là positioning nhưng cơ chế cụ thể mới chỉ là 1 đoạn. Cần thiết kế sâu.

### Recovery Philosophy
```
Truyền thống:  Miss → Reset streak → Shame → Bỏ app
Habit Garden:  Miss → Cây héo → Recovery Quest → Cây hồi → "Tôi quay lại được"
```

Mục tiêu: biến moment thất bại thành **moment tự hào** vì đã quay lại.

### Cây chuyển trạng thái khi miss

| Số ngày miss | Trạng thái cây | Recovery cần | Thời gian hồi |
|-------------|----------------|-------------|----------------|
| 1 ngày | 🥀 Thirsty | 1 micro-quest | Tức thì |
| 2 ngày | 🍂 Wilting | 1 standard quest | 1 ngày |
| 3-6 ngày | 💤 Dormant | 2 quests liên tiếp | 2 ngày |
| 7+ ngày | 🪨 Hibernating | 3 quests + "Replant ceremony" | 3 ngày |

**Quan trọng**: Cây KHÔNG BAO GIỜ chết vĩnh viễn. Dormant/Hibernating = ngủ đông, không phải chết. Visual: cây xám đi, có tuyết/lá khô phủ lên, nhưng vẫn thấy thân cây bên trong.

### Loại Recovery Quest

**Micro Quest (30 giây - 2 phút)**
- Làm bản 2-phút của habit gốc
- Viết 1 câu WHY reminder
- Xem lại garden và chọn 1 cây muốn hồi trước
- "Check-in trống": chỉ cần mở app và bấm "Tôi ở đây"

**Standard Quest (5-15 phút)**
- Hoàn thành habit gốc đầy đủ
- Viết reflection ngắn: "Tôi miss vì... Lần sau tôi sẽ..."
- Làm 1 habit khác trong cùng stack (compensate)
- Đặt lại reminder time (có thể time cũ không phù hợp)

**Replant Ceremony (cho miss 7+ ngày)**
- Review lại WHY ban đầu
- Chọn: giữ habit hay đổi thành version nhỏ hơn
- Chọn anchor moment mới nếu cần
- "Tưới nước lần đầu" lại — animation đặc biệt: cây từ từ xanh lại

### Emotional Framing

| ❌ KHÔNG nói | ✅ NÊN nói |
|-------------|-----------|
| "Bạn đã miss 3 ngày" | "Cây đang chờ bạn quay lại 🌿" |
| "Streak đã reset" | "Mỗi ngày mới là cơ hội tưới cây" |
| "Bạn cần cố gắng hơn" | "Chỉ cần 2 phút để cây xanh lại" |
| Badge "Failed" | Badge "🔄 Comeback Kid" — cho lần recovery đầu |

### Anti-Abuse

- Recovery quest chỉ count nếu user THỰC SỰ hoàn thành action (không chỉ bấm nút)
- Miss có chủ đích rồi recovery liên tục → Consistency Score vẫn thấp (score đo % hoàn thành, không đo recovery)
- Shield và Recovery là 2 hệ thống khác nhau: Shield = phòng ngừa, Recovery = chữa trị
- Recovery KHÔNG khôi phục streak number — streak reset nhưng cây sống. Tách "streak" và "plant health" thành 2 metric độc lập

### Câu hỏi mở
- Recovery quest có nên cho XP? (Rủi ro: tạo incentive miss rồi recover)
- Có nên giới hạn số recovery/tuần? (Rủi ro: punish user chưa ổn định)
- Replant ceremony có quá nặng nề cho casual user?

---

## 18. Emotional Journey Map

> Người dùng FEEL gì ở mỗi giai đoạn? Mỗi giai đoạn cần feature gì để giữ chân?

### Day 0: Download
**Feel**: Tò mò, hy vọng, hơi hoài nghi ("liệu app này có khác gì?")
**Critical moment**: Onboarding 5 phút đầu
**Cần**:
- Không hỏi đăng ký ngay — cho trải nghiệm trước
- Chọn 1 mục tiêu (build/break/routine) → app gợi ý từ Library
- Trồng cây đầu tiên ngay trong onboarding → thấy animation seed → sprout
- Hỏi WHY nhẹ nhàng: "Tại sao bạn muốn [habit]?" → lưu lại
- KẾT THÚC onboarding: user đã có 1 habit + 1 cây + 1 WHY + 1 reminder

### Day 1-3: Honeymoon
**Feel**: Hào hứng, check-in đều, khám phá app
**Cần**:
- One-tap check-in siêu nhanh (< 1 giây)
- Micro-celebration mỗi lần check (confetti nhẹ, haptic)
- Gợi ý thêm 1 habit nữa vào ngày 2 (tối đa 3)
- Garden bắt đầu có dấu hiệu sống: cây nhúc nhích

### Day 4-7: First Test
**Feel**: Bắt đầu quên, bận, hoặc miss lần đầu
**Cần**:
- **Nếu miss**: Recovery quest ngay → "Chỉ 2 phút thôi" → thành công = badge "Comeback Day 1"
- **Nếu không miss**: 7-day streak badge 🔥 + cây lên stage
- Smart notification nhắc đúng lúc user hay hoàn thành (học từ 3 ngày đầu)

### Day 8-14: The Dip
**Feel**: Motivation giảm, app thành routine, dễ bỏ
**Cần**:
- **Progress visualization mạnh**: so sánh tuần 1 vs tuần 2, Consistency Score
- WHY reminder popup nhẹ (1 lần/tuần): "Nhớ vì sao bạn bắt đầu?"
- Gợi ý Habit Stack nếu user có 2+ habits cùng thời điểm
- Garden bắt đầu đẹp hơn rõ rệt (cây lớn, có chi tiết)

### Day 15-30: Habit Forming
**Feel**: Bắt đầu tự động, ít cần reminder, nhưng vẫn fragile
**Cần**:
- 21-day milestone: "Thói quen đang hình thành! 🧠"
- 30-day: cây Bloom + celebration lớn + achievement
- Unlock tính năng mới: stats chi tiết, heatmap
- Gợi ý tăng difficulty nếu user muốn ("Đọc 5 trang → 10 trang?")

### Day 31-60: Deepening
**Feel**: Tự tin hơn, muốn thêm thói quen, hoặc bắt đầu bored
**Cần**:
- Mở khóa plant types mới (cosmetic reward)
- Habit Library gợi ý habits bổ sung dựa trên category
- Advanced stats: trend line, best day of week, mood correlation
- Garden expansion: mở ô đất mới

### Day 60-90: Mastery or Churn
**Feel**: Identity shift ("tôi là người đọc sách") HOẶC bored & plateau
**Cần**:
- **Nếu mastered**: Seasonal events, rare plants, garden themes
- **Nếu plateau**: Gợi ý thay đổi: habit mới, tăng challenge, bắt đầu anti-habit
- 90-day: achievement lớn + garden snapshot shareable
- Teaser cho Buddy system: "Muốn trồng cây cùng bạn bè?"

---

## 19. Monetization Strategy

> Chưa được nhắc đến trong brainstorm gốc. Cần quyết định sớm vì ảnh hưởng feature gating.

### Model đề xuất: Freemium + Cosmetic Premium

**Lý do chọn Freemium**:
- Habit tracking PHẢI miễn phí — nhiều alternative free quá
- Cosmetic purchase phù hợp garden theme (mua cây đẹp, theme)
- Không gây "paywall anxiety" khi user đang build habit

### Free Tier (phải đủ tốt để giữ user)
- ✅ Tạo tối đa 5 habits
- ✅ Garden cơ bản (4 plant types mặc định)
- ✅ Recovery quest system đầy đủ
- ✅ Habit Library (curated templates)
- ✅ 1 Habit Stack
- ✅ Basic stats (7-day, 30-day)
- ✅ 1 shield/tuần
- ✅ Notifications & reminders

### Premium Tier ("Garden Pro" — ~$3.99/tháng hoặc $29.99/năm)
- 🌟 Unlimited habits
- 🌟 12+ plant types (Sakura Gold, Crystal Tree, Bonsai, Lotus...)
- 🌟 3+ garden themes (Zen Garden, Tropical, Night Garden, Winter)
- 🌟 Unlimited stacks
- 🌟 Advanced stats: heatmap, mood tracking, trend analysis, export
- 🌟 2 shields/tuần
- 🌟 Custom plant naming
- 🌟 Garden snapshot export (shareable image)
- 🌟 Priority support

### Pricing Psychology
- Free trial 7 ngày khi onboarding (để user trải nghiệm premium plants)
- Yearly plan discount rõ: $3.99/tháng vs $2.49/tháng (yearly)
- Milestone offer: "Bạn đạt 30-day streak! Mở khóa Garden Pro -50% tuần này"
- **KHÔNG BAO GIỜ** lock recovery system — đây là core promise

### Alternative Revenue (Phase 3+)
- Seasonal plant packs ($1.99 — Tết pack, Halloween pack)
- Garden decoration items (đèn, hàng rào, đá, nước)
- Partnership với wellness brands (meditation app cross-promo)

### Câu hỏi mở
- $3.99/tháng có phù hợp thị trường VN? Cần A/B test giá VN vs global
- Có nên cho mua lẻ plant types (IAP) thay vì subscription?
- Free tier 5 habits có quá ít? Research cho thấy user trung bình active 3-5

---

## 20. Garden Ecosystem — Long-term Depth

> Sau 30 ngày, garden cần nhiều hơn "cây lớn lên". Cần ecosystem sống động.

### Seasonal System
| Mùa | Visual | Bonus |
|-----|--------|-------|
| 🌸 Spring | Cherry blossom petals bay, cây ra hoa | +10% XP từ new habits |
| ☀️ Summer | Ánh nắng vàng, bướm bay | Rare sunflower plant unlock |
| 🍂 Autumn | Lá vàng rơi, tone ấm | Recovery quests dễ hơn |
| ❄️ Winter | Tuyết nhẹ, cây đông | Shield bonus +1/tuần |

Mùa thay đổi mỗi 3 tháng real-time, sync với lịch thật hoặc bán cầu user.

### Garden Creatures
Sinh vật xuất hiện DỰA TRÊN hành vi user:

| Sinh vật | Điều kiện | Ý nghĩa |
|----------|-----------|---------|
| 🦋 Bướm | 3+ cây Bloom | "Vườn đang nở rộ" |
| 🐝 Ong | Hoàn thành stack 5 ngày | "Siêng năng như ong" |
| 🐦 Chim | 30-day streak bất kỳ | "Bạn thân của vườn" |
| 🐞 Bọ rùa | Recovery thành công 3 lần | "Bạn biết cách quay lại" |
| 🦊 Cáo | 90-day total usage | "Cư dân lâu năm" |

Creatures là **visual achievement** — không cần collect, tự xuất hiện khi đạt điều kiện. Tạo "surprise and delight".

### Garden Expansion
- Bắt đầu: 1 ô vườn 3x3 (tối đa 5 cây + decoration)
- Level 5: mở ô thứ 2 (hướng phải)
- Level 10: mở ao/suối nhỏ (decorative)
- Level 15: mở ô thứ 3 (hướng trên)
- Premium: thêm garden themes thay đổi background + decoration set

### Rare Plants (Limited & Milestone)
- 🌺 **Hibiscus**: 100-day streak
- 🎄 **Christmas Tree**: active trong tháng 12
- 🪷 **Lotus**: recover từ Hibernating 3 lần
- 🌻 **Sunflower**: hoàn thành tất cả habits 30 ngày liên tiếp
- 🎋 **Lucky Bamboo**: Tết Nguyên Đán seasonal

Rare plants có animation đặc biệt và particle effects.

---

## 21. Micro-Interactions & Sensory Design

> Đây là thứ biến "app tốt" thành "app không thể bỏ". Cảm giác khi dùng.

### Check-in Moment (quan trọng nhất)

```
User tap checkbox
  → 0ms: Haptic feedback nhẹ (light impact)
  → 0ms: Checkbox fill animation (0.2s ease-out)
  → 100ms: Checkmark bounce in
  → 200ms: Ripple effect xanh lá lan ra từ checkbox
  → 300ms: Plant icon pulse nhẹ (scale 1.0 → 1.1 → 1.0)
  → 500ms: "+10 XP" float up rồi fade (nếu enable)
  → 700ms: Water drop particle rơi xuống plant (subtle)
Total: < 1 giây, không blocking, user có thể tap tiếp ngay
```

### Celebration Spectrum

| Event | Intensity | Elements |
|-------|-----------|----------|
| 1 habit done | 🟢 Micro | Haptic + checkmark bounce |
| All habits done | 🟡 Medium | Confetti burst 1.5s + "Perfect day! 🌟" |
| 7-day streak | 🟠 Big | Full-screen confetti + plant grow animation + badge |
| 30-day bloom | 🔴 Epic | Bloom animation 3s + particle shower + sound + shareable card |
| Recovery success | 💚 Warm | Cây từ từ xanh lại (2s) + "Welcome back 🌿" + soft haptic |

### Sound Design Principles
- **Không có sound mặc định** — user opt-in trong settings
- Sounds phải organic/natural: nước chảy, lá xào, chim hót nhẹ
- Mỗi plant type có subtle sound khác nhau khi watered
- KHÔNG dùng "coin/gem" sounds — app là vườn, không phải arcade
- Volume layer: ambient (garden) + action (check-in) + celebration

### Haptic Patterns
| Action | Pattern |
|--------|---------|
| Check-in | Light impact |
| Undo check-in | Light impact x2 (warning feel) |
| Complete all | Medium impact + success |
| Miss notification | Soft notification |
| Recovery complete | Light impact → pause → medium (relief feel) |
| Achievement unlock | Heavy impact + notif pattern |

---

## 22. Smart Notification Intelligence

> Notification quyết định user có mở app không. Sai = uninstall. Đúng = retention.

### Adaptive Timing
- Tuần đầu: gửi notification theo giờ user đặt
- Từ tuần 2: track giờ user THỰC SỰ hoàn thành → dịch chuyển notification ±30 phút về phía giờ thực
- Nếu user hoàn thành TRƯỚC notification → giảm dần notification (user đã tự nhớ)
- Nếu user KHÔNG bao giờ hoàn thành sau notification → thử giờ khác

### Fatigue Prevention
- Tối đa 3 notifications/ngày (reminder + streak risk + 1 optional)
- Nếu user dismiss 3 ngày liên tiếp → giảm xuống 1/ngày
- Nếu user dismiss 7 ngày → chỉ gửi streak risk critical
- "Quiet hours" tự động: 22:00 - 07:00 (configurable)
- **KHÔNG BAO GIỜ** gửi notification kiểu "Bạn đã lâu không dùng app!" — đây là spam

### Tone Variations by State

**Streak đang khỏe (3+ ngày)**:
- "🌿 Cây [tên] đang lớn nhanh! Tưới nước nào?"
- Nhẹ, vui, short

**Sắp miss (2h trước midnight)**:
- "🥀 Còn 2h để giữ streak [X ngày]. Chỉ 2 phút thôi!"
- Urgent nhưng supportive

**Đã miss 1 ngày**:
- "🌱 Cây [tên] hơi khát nước. Quay lại tưới 2 phút nhé?"
- Không mention "miss" hoặc "bỏ lỡ"

**Đã miss 3+ ngày**:
- "💤 Vườn đang chờ bạn. Không vội, chỉ cần mở app là đủ."
- Cực kỳ nhẹ nhàng, zero pressure

**Sau recovery thành công**:
- "🌿 Cây [tên] đang xanh lại! Tiếp tục ngày mai nhé 💚"
- Positive reinforcement

### Notification mà KHÔNG nên gửi
- ❌ "Bạn bè đang làm tốt hơn bạn" — toxic comparison
- ❌ "Bạn sắp mất streak!" (dùng quá 1 lần/ngày) — anxiety
- ❌ "Quay lại app đi!" khi user inactive lâu — pushy
- ❌ Notification về feature mới khi user đang struggling — tone deaf

---

## 23. Onboarding Emotional Hook — First 5 Minutes

> User quyết định giữ hay xóa app trong 5 phút đầu.

### Flow đề xuất

```
Screen 1: Welcome (10 giây)
  "Chào mừng đến Habit Garden 🌱"
  "Nơi mỗi thói quen là một cây, và vườn của bạn luôn chờ bạn quay lại."
  [Bắt đầu →]

Screen 2: Choose Your Goal (20 giây)
  "Bạn muốn bắt đầu với gì?"
  [🌱 Xây thói quen tốt]     — gợi ý: uống nước, đọc sách, thiền
  [🚫 Bỏ thói quen xấu]      — gợi ý: bớt MXH, bỏ thức khuya
  [🌅 Xây routine buổi sáng]  — gợi ý: stack 3 habits sáng

Screen 3: Pick from Library (30 giây)
  Hiện 3-5 template phù hợp với goal đã chọn
  User chọn 1 (có thể chỉnh tên, version 2 phút tự fill)
  Hiện WHY prompt: "Tại sao điều này quan trọng với bạn?"
  [Placeholder gợi ý] → user có thể skip hoặc viết

Screen 4: Plant Your First Seed (20 giây) ⭐ CRITICAL MOMENT
  Animation: đất trống → user tap → seed rơi xuống → đất phủ lên → sprout nhú lên
  "🌱 Cây [tên habit] đã được trồng!"
  Haptic feedback khi seed rơi
  Đây là moment tạo emotional attachment

Screen 5: Set Reminder (15 giây)
  "Khi nào bạn muốn được nhắc?"
  Quick picks: Sáng (7:00) / Trưa (12:00) / Tối (20:00)
  Hoặc custom time

Screen 6: Ready! (5 giây)
  "Vườn của bạn đã sẵn sàng 🌿"
  "Quay lại mỗi ngày để tưới cây nhé!"
  [Vào vườn →] → vào Home screen
```

### Nguyên tắc
- **KHÔNG hỏi đăng ký/login** trước khi trải nghiệm (local-first)
- **KHÔNG giải thích feature** — show don't tell
- **1 habit duy nhất** khi kết thúc onboarding — không overwhelm
- Login prompt sau 3 ngày sử dụng: "Muốn lưu vườn an toàn? Đăng ký miễn phí"

---

## 24. Tổng hợp câu hỏi — ✅ TẤT CẢ ĐÃ CHỐT

| # | Câu hỏi | ✅ Quyết định chính thức | Lý do |
|---|---------|------------------------|-------|
| 1 | Recovery quest có cho XP? | **Có, +3-5 XP** (habit thường +10 XP). Không count vào streak perfect | Ghi nhận hành vi quay lại, nhưng không tạo incentive cố tình miss |
| 2 | Free tier 5 habits đủ? | **Đủ cho launch.** 5 active habits là hợp lý | Người mới không nên tạo quá nhiều. Ranh giới monetization rõ ràng |
| 3 | Giá VN vs Global khác nhau? | **Có.** VN local pricing mềm hơn, global theo App Store/Play Store tiers | Sức mua khác nhau giữa thị trường |
| 4 | Sound mặc định ON hay OFF? | **OFF mặc định, haptic nhẹ ON** | Sound dễ gây khó chịu ở first impression |
| 5 | Onboarding có skip được? | **Có skip, nhưng vẫn dẫn user tạo/chọn 1 habit đầu tiên** | App cần đưa user tới "first value" trước khi vào |
| 6 | Seasonal system? | **Custom in-app season.** Không real-time theo thời tiết/khu vực | Giảm complexity. Event theo tháng/quý do app kiểm soát |
| 7 | Garden creatures? | **Có collect mechanic, unlock bằng milestone rõ ràng.** Không gacha/rare phức tạp | Milestone-based giữ được recovery-first, tránh game hóa quá mức |
| 8 | Subscription hay IAP? | **Cả hai.** Subscription = premium/sync/themes/insights. IAP = cosmetic đặc biệt | Không paywall core habit tracking |
| 9 | Streak hiện hay ẩn? | **Hiện nhỏ, Consistency Score là chỉ số chính** | Triết lý recovery-first, không streak-first |
| 10 | Khi nào prompt login? | **Sau Day 3 hoặc sau milestone đầu tiên.** Message: "Lưu vườn của bạn an toàn" | Giảm friction Day 1. Prompt khi user đã có dữ liệu đáng lưu |

### Quyết định MVP — Bản tóm tắt cuối cùng

```
✅ Recovery quest:     +3-5 XP, không fake streak
✅ Free tier:          5 active habits
✅ Thị trường đầu:     Việt Nam, tiếng Việt, local pricing
✅ Sound:              OFF mặc định, haptic ON
✅ Onboarding:         Skip được, phải tạo/chọn 1 habit trước
✅ Seasonal/Creatures: Phase 2, milestone-based, không gacha
✅ Monetization:       Sub + IAP, KHÔNG paywall core loop
✅ Streak:             Hiện nhỏ, Consistency Score chính
✅ Login:              Prompt sau Day 3 / milestone đầu tiên
✅ Beachhead:          Người đi làm trẻ + sinh viên từng bỏ habit tracker
✅ Auth MVP:           Local-first, không cần đăng nhập
✅ Visual garden:      Icon tĩnh lightweight, Lottie Phase sau
✅ Kho thói quen:      Team curate 20-30 templates
```

> 🟢 **Tất cả câu hỏi mở đã được chốt. Document sẵn sàng chuyển sang implementation.**

---

## 25. Hệ thống Danh hiệu & Rank (Học từ Duolingo)

> Duolingo giữ 100M+ DAU bằng 3 thứ: Streak, League, và "tôi không muốn thua". Habit Garden cần adapt những cơ chế này nhưng giữ tinh thần recovery-first — **cạnh tranh với bản thân, không toxic với người khác**.

### 25.1 Gardener Titles — Hệ thống Danh hiệu

**Concept**: Mỗi user có một "danh hiệu Người làm vườn" thể hiện kinh nghiệm và sự kiên trì. Danh hiệu hiện ở profile, leaderboard, và shareable cards.

| Level | Danh hiệu | XP cần | Visual | Đặc quyền |
|-------|-----------|--------|--------|------------|
| 1-4 | 🌱 Người gieo hạt | 0-400 | Badge xanh nhạt | — |
| 5-9 | 🌿 Người tưới cây | 401-900 | Badge xanh lá | Unlock plant naming |
| 10-14 | 🌳 Người chăm vườn | 901-1400 | Badge xanh đậm | Unlock garden expansion |
| 15-19 | 🌸 Nghệ nhân vườn | 1401-1900 | Badge hồng-vàng | Unlock rare plant slots |
| 20-29 | 🏡 Chủ vườn | 1901-2900 | Badge vàng | Unlock garden themes |
| 30-39 | 🌺 Bậc thầy làm vườn | 2901-3900 | Badge tím | Custom profile frame |
| 40-49 | 🏔️ Huyền thoại vườn | 3901-4900 | Badge kim cương | Animated profile avatar |
| 50+ | 🌟 Đại sư vườn | 5000+ | Badge holographic | Exclusive seasonal plants |

**Tại sao hiệu quả (học từ Duolingo)**:
- Title hiện ở MỌI NƠI: profile, leaderboard, buddy chat, share card → social proof
- Mỗi lần lên rank = celebration lớn + notification cho buddies
- Danh hiệu gắn với IDENTITY ("Tôi là Nghệ nhân vườn") — không chỉ là số

### 25.2 League System — Bảng xếp hạng tuần (Kiểu Duolingo)

**Concept**: Mỗi tuần, user được xếp vào nhóm ~20-30 người cùng league. Thi đua bằng XP trong tuần. Top 5 lên hạng, bottom 5 xuống hạng.

| League | Icon | Promotion | Demotion |
|--------|------|-----------|----------|
| 🥉 Vườn Đồng | Bronze pot | Top 5 → Silver | — (không xuống) |
| 🥈 Vườn Bạc | Silver pot | Top 5 → Gold | Bottom 5 → Bronze |
| 🥇 Vườn Vàng | Gold pot | Top 5 → Emerald | Bottom 5 → Silver |
| 💚 Vườn Ngọc Lục | Emerald pot | Top 5 → Sapphire | Bottom 5 → Gold |
| 💎 Vườn Sapphire | Sapphire pot | Top 3 → Diamond | Bottom 5 → Emerald |
| 👑 Vườn Kim Cương | Diamond crown | Stay = win | Bottom 5 → Sapphire |

**Rules quan trọng (khác Duolingo)**:
- **Opt-in, không bắt buộc**: User chọn tham gia League hay không. Ai không thích cạnh tranh → skip
- **XP từ consistency, không từ grind**: XP tính từ hoàn thành habit + recovery, KHÔNG tính từ lặp lại cùng habit nhiều lần
- **Recovery XP counts**: Người quay lại sau miss vẫn earn XP → không bị bất lợi so với "streak perfect" players
- **Highlight hành vi tốt**: Leaderboard hiện thêm "🔄 Comeback of the week" cho người recovery ấn tượng nhất
- **No shame for bottom**: Xuống hạng = "Tuần sau thử lại nhé 🌱", không hiện "you lost"

**Weekly cycle**:
```
Thứ 2 00:00 → Reset XP tuần
  → Xếp nhóm mới ~25 người cùng league
  → Hiện vị trí hiện tại + promotion/demotion zone
Thứ 7-CN → "Sprint cuối tuần" reminder nhẹ
CN 23:59 → Kết thúc tuần
  → Animation promotion/demotion
  → Share card: "Tuần này tôi đứng #3 Vườn Vàng! 🥇"
```

### 25.3 Shareable Achievement Cards — Khoe thành tích

> Duolingo's killer feature: mỗi milestone = 1 card đẹp để share lên Instagram/Facebook/TikTok. Habit Garden cần tương tự.

**Khi nào tạo share card**:

| Event | Card design | Share text gợi ý |
|-------|-------------|-------------------|
| 7-day streak | Cây sprout + "🔥 7 ngày kiên trì" | "7 ngày không bỏ cuộc! #HabitGarden" |
| 30-day streak | Cây bloom + confetti | "30 ngày — cây đã nở hoa 🌸 #HabitGarden" |
| 100-day streak | Garden panorama + golden frame | "100 ngày! Vườn đang rực rỡ 🌟" |
| 365-day streak | Animated garden + fireworks | "1 NĂM! 🎆 #GardenMaster" |
| Lên rank mới | New title badge + before/after | "Từ Người gieo hạt → Nghệ nhân vườn! 🌸" |
| League promotion | League badge + position | "Top 3 Vườn Vàng tuần này! 🥇" |
| Recovery milestone | Cây hồi sinh + 🔄 icon | "Ngã rồi đứng dậy. 3 lần comeback! 💚" |
| Monthly challenge done | Challenge badge + garden snapshot | "Hoàn thành thử thách tháng 5! 🏆" |
| Rare plant unlocked | Rare plant spotlight + sparkle | "Vừa mở khóa 🪷 Lotus huyền thoại!" |
| Garden milestone | Full garden aerial view | "Vườn 10 cây — tất cả đang nở 🌺" |

**Card Design Principles**:
- **Kích thước**: 1080x1920 (Instagram Story) + 1080x1080 (Feed)
- **Branding**: Logo Habit Garden nhỏ ở góc + gradient green border
- **Personal**: Hiện tên user + avatar + danh hiệu
- **Beautiful**: Garden illustration làm background, không phải screenshot app
- **CTA nhẹ**: "Trồng vườn cùng tôi → habitgarden.app" ở bottom
- **Privacy**: KHÔNG hiện chi tiết habit cụ thể — chỉ stats tổng quát

### 25.4 Social Profile — Trang cá nhân để khoe

> Profile phải là "bộ mặt" của user — nơi thể hiện journey, collection, và thành tích.

**Profile Layout**:
```
┌─────────────────────────────┐
│  [Avatar]  Minh              │
│  🌸 Nghệ nhân vườn · Lv.17  │
│  💎 Vườn Sapphire            │
│  🔥 23-day streak            │
│  📊 87% consistency (30d)    │
│─────────────────────────────│
│  🏆 DANH HIỆU & BADGES      │
│  [🔄 Comeback Kid] [🔥 On Fire]│
│  [🌳 Forest] [🏔️ Mountain]   │
│  [🐦 Bird Friend] [🎋 Tết'26]│
│  +12 more →                  │
│─────────────────────────────│
│  🌱 VƯỜN CỦA TÔI (tap to view)│
│  [Garden aerial miniature]   │
│  10 cây · 8 healthy · 2 bloom│
│─────────────────────────────│
│  📈 THỐNG KÊ                 │
│  Tổng ngày: 147              │
│  Habits hoàn thành: 1,240    │
│  Recovery thành công: 12     │
│  Best streak: 45 ngày        │
│─────────────────────────────│
│  🏅 THÀNH TÍCH GẦN ĐÂY       │
│  · Lên Vườn Sapphire (2 ngày trước) │
│  · 🪷 Lotus unlocked (5 ngày trước) │
│  · Monthly Challenge May (1 tuần trước)│
│─────────────────────────────│
│  [📤 Chia sẻ Profile]        │
└─────────────────────────────┘
```

**Profile visibility**:
- **Public**: Danh hiệu, league, badge collection, garden miniature, tổng stats
- **Private (chỉ mình thấy)**: Chi tiết từng habit, WHY reasons, recovery log, notes
- **Buddy only**: Streak hiện tại, activity hôm nay

---

## 26. Daily Quests & Monthly Challenges

> Duolingo dùng Daily Quest để tạo thói quen mở app MỖI NGÀY, và Monthly Challenge để tạo long-term goal. Habit Garden adapt cả hai.

### 26.1 Daily Quests — 3 nhiệm vụ mỗi ngày

**Concept**: Mỗi ngày có 3 quest nhỏ. Hoàn thành cả 3 = bonus XP + "quest chest" animation.

**Quest pool (random chọn 3/ngày)**:

| Quest | Điều kiện | XP bonus |
|-------|-----------|----------|
| 🌊 Tưới nước sớm | Hoàn thành 1 habit trước 9:00 | +15 XP |
| 🌿 Chăm tất cả | Hoàn thành 100% habits hôm nay | +25 XP |
| 📝 Viết lý do | Viết/xem lại WHY của 1 habit | +10 XP |
| 🔗 Chạy stack | Hoàn thành 1 stack đầy đủ | +20 XP |
| 🌸 Thăm vườn | Mở Garden screen và tap 1 cây | +5 XP |
| 💪 2-phút hero | Hoàn thành version 2-phút của 1 habit | +10 XP |
| 🔄 Người trở lại | Hoàn thành 1 recovery quest | +20 XP |
| 🤝 Cổ vũ bạn | Gửi Cheer cho 1 buddy | +10 XP |
| ⏰ Đúng giờ | Hoàn thành habit trong vòng 30p kể từ reminder | +15 XP |

**Rules**:
- Quest refresh mỗi ngày lúc 00:00
- Hoàn thành 3/3 = "🎁 Quest Chest" → +30 XP bonus + random cosmetic drop (premium users)
- Không phạt nếu không làm quest — chỉ miss bonus
- Quest phải ALIGN với hành vi tốt, không tạo "grind vô nghĩa"

### 26.2 Monthly Challenges — Thử thách tháng

**Concept**: Mỗi tháng có 1 challenge theo theme. Hoàn thành = exclusive monthly badge + XP lớn.

| Tháng | Challenge | Mục tiêu | Badge |
|-------|-----------|----------|-------|
| T1 | 🎆 Khởi đầu mới | Tạo và giữ 1 habit mới 15 ngày | 🎆 New Year Gardener |
| T2 | 💕 Vườn đôi | Thêm 1 buddy + hoàn thành 10 friend quests | 💕 Garden Duo |
| T3 | 🌸 Mùa xuân nở | Bloom 2 cây trong tháng | 🌸 Spring Bloom |
| T4 | 🔗 Kiến trúc sư | Tạo và hoàn thành 1 stack 20 ngày | 🔗 Stack Architect |
| T5 | 💪 Thép đã tôi | Recovery 3 lần thành công | 💪 Steel Will |
| T6 | ☀️ Marathon mùa hè | 30-day streak trong tháng 6 | ☀️ Summer Champion |
| T7-T12 | ... | Rotate và thêm mới | ... |

**Rules**:
- Mỗi challenge có progress bar (ví dụ: 15/20 ngày)
- Hoàn thành = badge vĩnh viễn trên profile (hiếm, vì mỗi tháng chỉ có 1)
- Miss tháng = badge đó KHÔNG bao giờ quay lại (FOMO nhẹ, tạo urgency)
- Challenge không quá khó: 60-70% active users nên hoàn thành được

---

## 27. Social Feed & Interaction (Kiểu Duolingo)

### 27.1 Activity Feed

**Concept**: Một feed nhẹ hiện hoạt động đáng chú ý của bạn bè (không phải mọi hành động).

**Những gì HIỆN trên feed**:
- 🏆 Buddy đạt milestone (7/30/100-day streak)
- 📈 Buddy lên danh hiệu mới
- 🏅 Buddy lên league
- 🌸 Buddy có cây bloom
- 🔄 Buddy recovery thành công
- 🏆 Buddy hoàn thành Monthly Challenge
- 🌺 Buddy unlock rare plant

**Những gì KHÔNG HIỆN**:
- ❌ Từng lần check-in (quá nhiều, spam)
- ❌ Chi tiết habit cá nhân
- ❌ Khi buddy miss (tôn trọng privacy)
- ❌ So sánh trực tiếp "bạn hơn/kém buddy"

### 27.2 Reactions & Interactions

| Action | Icon | Khi nào dùng |
|--------|------|-------------|
| Cheer 🎉 | Confetti animation | Buddy đạt milestone |
| High-five 🙌 | Hand slap animation | Buddy hoàn thành ngày |
| Water 💧 | Tưới nước cho vườn buddy | Buddy đang struggle |
| Nudge 👊 | Knock-knock nhẹ | Nhắc buddy nhẹ nhàng |
| Gift 🎁 | Tặng shield/cosmetic | Premium feature |

**"Water" — Mechanic đặc biệt**:
- User có thể "tưới nước" cho vườn của buddy
- Buddy nhận notification: "💧 Minh vừa tưới nước cho vườn bạn!"
- Cây buddy nhận +5 HP bonus
- Giới hạn 1 lần/ngày/buddy — để không bị lạm dụng
- Đây là mechanic **unique** so với Duolingo — gắn với garden theme

### 27.3 Friend Quests (Thử thách cùng bạn)

**Concept** (học từ Duolingo Friend Quests): Mỗi tuần, 2 buddies được giao 1 quest chung. Cả 2 cùng hoàn thành = cả 2 nhận reward.

**Ví dụ Friend Quests**:
- "Cả 2 hoàn thành 100% habits trong 3 ngày tuần này"
- "Cùng nhau earn tổng 200 XP tuần này"
- "Cả 2 tưới nước cho nhau ít nhất 3 lần tuần này"
- "Cùng hoàn thành 1 recovery quest trong tuần"

**Reward**: Cả 2 nhận bonus XP + "🤝 Garden Partners" badge (stackable: lần 1, 5, 10...)

---

## 28. Mascot & Personality

> Duolingo có Duo — con cú xanh. Habit Garden cần một nhân vật tương tự để tạo emotional connection và personality cho app.

### Mascot đề xuất: "Mầm" (Sprout) 🌱

**Concept**: Một mầm cây nhỏ có mắt, biểu cảm, và tính cách. Mầm là "người bạn đồng hành" trong hành trình xây thói quen.

**Tính cách**:
- Vui vẻ nhưng không quá hype
- Ấm áp, supportive, KHÔNG BAO GIỜ phán xét
- Hơi ngốc nghếch (lovable) — giống Duo nhưng dịu hơn
- Cùng "lớn lên" với user (visual thay đổi theo level)

**Mầm xuất hiện khi nào**:

| Tình huống | Mầm nói/làm |
|-----------|-------------|
| Onboarding | "Chào! Tớ là Mầm 🌱 Trồng cây đầu tiên cùng tớ nhé!" |
| Check-in thành công | Nhảy vui (bounce animation) |
| Hoàn thành tất cả | Đội mũ party + confetti |
| Miss 1 ngày | Ngồi cạnh cây héo, vẫy tay: "Quay lại tưới nước nhé?" |
| Miss 3+ ngày | Ôm cây dormant, mắt buồn nhẹ (không guilt-trip) |
| Recovery thành công | Ôm user (heart animation): "Tuyệt vời! Bạn quay lại rồi!" |
| Lên danh hiệu | Cầm banner danh hiệu mới, nhảy múa |
| League promotion | Đội vương miện league |

**Mầm tiến hóa theo user level**:
- Lv 1-9: Mầm nhỏ, chỉ có mắt và lá nhỏ
- Lv 10-19: Mầm lớn hơn, thêm tay lá, biểu cảm phong phú hơn
- Lv 20-29: Mầm có hoa nhỏ trên đầu
- Lv 30-39: Mầm thành cây con, có thêm bướm bay quanh
- Lv 40+: Mầm thành cây lớn mini với vương miện

**Notification voice (Mầm nói thay app)**:
- Thay vì: "Đã đến giờ tập thể dục" → "🌱 Mầm nhắc: Đến giờ tập rồi! Tớ chờ bạn 💪"
- Thay vì: "Streak sắp mất" → "🌱 Mầm lo lắng: Còn 2h thôi! Tưới nhanh nhé 🥺"
- Thay vì: "Bạn đã lâu không mở app" → "🌱 Mầm nhớ bạn. Vườn đang chờ 💚" (max 1 lần/tuần)

### Tại sao Mascot quan trọng

1. **Emotional anchor**: User không bỏ app vì "không muốn Mầm buồn" (giống Duo)
2. **Brand identity**: Mầm là mặt đại diện trên social media, stickers, merch
3. **Notification personality**: Notification từ "Mầm" feel khác hẳn notification từ "app"
4. **Shareable**: Mầm xuất hiện trên share cards → brand recognition
5. **Merchandise potential**: Sticker pack, emoji, physical merch

### Sticker Pack (Mầm emotions)
Bộ sticker cho chat/buddy và xuất khẩu sang iMessage/Telegram:
- 😊 Mầm vui
- 😢 Mầm buồn
- 💪 Mầm cố lên
- 🎉 Mầm ăn mừng
- 😴 Mầm ngủ (night mode)
- 🥺 Mầm nhờ tưới nước
- 🔥 Mầm on fire (streak)
- 💚 Mầm ôm (recovery)

---

## 29. So sánh Duolingo vs Habit Garden — Bảng tổng hợp

| Feature | Duolingo | Habit Garden (adapted) | Khác biệt |
|---------|----------|----------------------|------------|
| Streak | Trung tâm, streak freeze mua bằng gems | Có nhưng KHÔNG phải trung tâm, Consistency Score quan trọng hơn | Recovery-first |
| League | 10 leagues, bắt buộc | 6 leagues, opt-in | Không ép cạnh tranh |
| Titles | Không có rõ ràng | 8 cấp danh hiệu Gardener | Identity-based |
| Share cards | Streak milestone | Streak + garden + badge + league + recovery | Garden visual đẹp hơn |
| Mascot | Duo (aggressive, famous) | Mầm (warm, supportive) | Dịu hơn, recovery tone |
| Daily Quest | 3 quests/ngày | 3 quests/ngày | Tương tự |
| Monthly Challenge | Monthly badge | Monthly badge (exclusive) | FOMO nhẹ |
| Social Feed | Friend milestones | Buddy milestones + Water mechanic | Unique "tưới nước" |
| Friend Quest | Cooperative weekly | Cooperative weekly | Tương tự |
| XP Gaming | Dễ grind bằng repeat lesson | XP chỉ từ unique habit completion | Anti-grind |
| Hearts/Lives | Limited attempts | KHÔNG CÓ — không giới hạn hành động tốt | No punishment |
| Profile | Basic | Rich showcase (badges, garden, stats) | Deeper identity |

### Nguyên tắc adapt từ Duolingo

1. **Giữ**: Streak, League, Share cards, Daily Quests, Monthly Challenges, Mascot, Social Feed
2. **Sửa**: League opt-in (không ép), XP anti-grind, mascot dịu hơn Duo
3. **Bỏ**: Hearts/Lives system (conflict với recovery-first), aggressive notifications kiểu Duo
4. **Thêm**: Water mechanic (unique), Recovery celebration, Garden visual showcase, Gardener titles

---

## 30. Cập nhật Roadmap với Game Features

### Phase 1 MVP (giữ nguyên)
- Core habit tracking + garden + recovery

### Phase 2 Gamification (MỞ RỘNG)
- ~~Chỉ XP + achievements~~ →
- ✅ Gardener Title system (8 ranks)
- ✅ Daily Quests (3/ngày)
- ✅ Share cards (streak + garden milestones)
- ✅ Rich Profile page
- ✅ Mascot "Mầm" (basic animations)

### Phase 3 Social Competition (MỚI — trước đây chỉ là Stacking)
- ✅ League system (6 leagues, opt-in)
- ✅ Monthly Challenges
- ✅ Activity Feed
- ✅ Friend Quests
- ✅ Water mechanic
- ✅ Mầm sticker pack

### Phase 4 (Buddy + Polish)
- Buddy system full
- Mầm evolution animations
- Premium cosmetics + garden themes
- Seasonal events with Mầm storylines

---

*Document này ghi lại toàn bộ quá trình brainstorm từ ý tưởng ban đầu đến game-like system, bao gồm Recovery System, Emotional Journey, Monetization, Garden Ecosystem, Micro-interactions, Smart Notifications, Onboarding, Duolingo-inspired Gamification, Titles/Leagues, Social Features, Mascot, và User Flows.*

---

## 31. Luồng hoạt động (User Flows)

> Mô tả chi tiết từng luồng người dùng đi qua — từ lần đầu mở app đến daily loop, recovery, social, và gamification.

### 31.1 Flow 1: First-time User (Onboarding → First Check-in)

```
[Mở app lần đầu]
  │
  ▼
[Welcome screen] → "Chào mừng đến Habit Garden 🌱"
  │
  ▼
[Chọn mục tiêu] → Build / Break / Routine
  │
  ▼
[Habit Library] → Hiện 3-5 template phù hợp
  │ User chọn 1 template (hoặc tự tạo)
  ▼
[WHY prompt] → "Tại sao điều này quan trọng?"
  │ User viết hoặc skip
  ▼
[🌱 Plant Your Seed] → Animation: seed → sprout
  │ ⭐ Emotional attachment moment
  ▼
[Set Reminder] → Sáng / Trưa / Tối / Custom
  │
  ▼
[Home Screen] → 1 habit + 1 cây + garden mini
  │
  ▼
[Ngày hôm đó hoặc hôm sau]
  │
  ▼
[Notification nhắc] → User mở app
  │
  ▼
[Tap checkbox ✅] → Haptic + XP +10 + cây pulse
  │
  ▼
[🎉 "Ngày đầu tiên!"] → Badge "First Water 💧"
```

**Điểm quan trọng**:
- KHÔNG hỏi login/đăng ký
- Kết thúc onboarding < 2 phút
- User phải có 1 habit + 1 cây trước khi vào Home

---

### 31.2 Flow 2: Daily Check-in Loop (Core Loop)

```
[User mở app / nhận notification]
  │
  ▼
[Home Screen]
  ├── Hiện danh sách habits hôm nay
  ├── Daily Quests (3 quests nhỏ)
  ├── Streak counter + Consistency Score
  └── Garden mini preview
  │
  ▼
[Tap habit checkbox]
  │
  ├── ✅ Hoàn thành → +10 XP, cây pulse, haptic
  │     │
  │     ├── Nếu hoàn thành TẤT CẢ habits:
  │     │     → "Perfect day! 🌟" confetti
  │     │     → Daily quest "Chăm tất cả" ✅
  │     │     → Mầm đội mũ party 🎉
  │     │
  │     ├── Nếu hoàn thành 3/3 daily quests:
  │     │     → "🎁 Quest Chest" → +30 XP bonus
  │     │
  │     └── Nếu đạt milestone (7/30/100 ngày):
  │           → Celebration animation
  │           → Share card popup
  │           → Badge unlock
  │
  └── ⏭️ Skip → không phạt, habit stays unchecked
  │
  ▼
[Tùy chọn] Xem Garden → tap cây → xem chi tiết/stats
  │
  ▼
[Tùy chọn] Xem Profile → badges, league position
  │
  ▼
[Đóng app] → Chờ ngày mai
```

---

### 31.3 Flow 3: Miss & Recovery (Core Differentiator)

```
[User KHÔNG check-in hôm nay]
  │
  ▼
[23:59] Streak reset, cây chuyển trạng thái:
  ├── Miss 1 ngày → 🥀 Thirsty
  ├── Miss 2 ngày → 🍂 Wilting
  ├── Miss 3-6 ngày → 💤 Dormant
  └── Miss 7+ ngày → 🪨 Hibernating
  │
  ▼
[Hôm sau: User mở app lại]
  │
  ▼
[Home screen hiện Recovery banner]
  "🌿 Cây [tên] đang chờ bạn. Chỉ 2 phút thôi!"
  │
  ▼
[Tap "Quay lại tưới cây"]
  │
  ▼
[Recovery Quest screen]
  ├── Nếu miss 1 ngày: Micro Quest (30s-2p)
  │     → Làm bản 2-phút / viết WHY / "Tôi ở đây"
  │
  ├── Nếu miss 2 ngày: Standard Quest (5-15p)
  │     → Hoàn thành habit đầy đủ / viết reflection
  │
  └── Nếu miss 7+: Replant Ceremony
        → Review WHY → chọn giữ/đổi habit → tưới lại
  │
  ▼
[Hoàn thành Recovery]
  │
  ├── Cây animation: héo → từ từ xanh lại (2s)
  ├── +3-5 XP (recovery XP)
  ├── Mầm: "Tuyệt vời! Bạn quay lại rồi! 💚"
  ├── Badge "🔄 Comeback Kid" (lần đầu)
  └── Streak BẮT ĐẦU LẠI từ 1 (không khôi phục số cũ)
      Nhưng cây vẫn SỐNG → plant health ≠ streak
```

**Nguyên tắc**: Cây không bao giờ chết. Streak reset nhưng progress vẫn còn.

---

### 31.4 Flow 4: Habit Stack Runner

```
[User có 2+ habits cùng time slot]
  │
  ▼
[Gợi ý tạo Stack] hoặc [User tự tạo Stack]
  "Gộp 3 habits buổi sáng thành 1 routine?"
  │
  ▼
[Sắp xếp thứ tự] → Drag & drop
  Ví dụ: Thiền (5p) → Đọc sách (10p) → Uống nước
  │
  ▼
[Bắt đầu Stack Runner] → Focus mode toàn màn hình
  │
  ▼
[Step 1 of 3: 🧘 Thiền]
  ├── Timer countdown 5:00
  ├── Motivational quote
  ├── [⏭️ Done - Next] hoặc [⏩ Skip]
  │
  ▼
[Step 2 of 3: 📖 Đọc sách]
  ├── Timer countdown 10:00
  └── [⏭️ Done - Next]
  │
  ▼
[Step 3 of 3: 💧 Uống nước]
  └── [✅ Hoàn thành Stack!]
  │
  ▼
[Stack Complete! 🎉]
  ├── +10 XP x 3 habits + stack bonus +20 XP
  ├── All 3 cây pulse cùng lúc
  └── Daily quest "Chạy stack" ✅
```

---

### 31.5 Flow 5: Garden Interaction

```
[Tap tab "🌱 Vườn" trên bottom nav]
  │
  ▼
[Garden Screen — Aerial view]
  ├── Hiện tất cả cây (theo grid 3x3)
  ├── Mỗi cây = 1 habit, visual phản ánh trạng thái
  │     🌱 Seed → 🌿 Growing → 🌳 Mature → 🌸 Bloom
  │     🥀 Thirsty → 🍂 Wilting → 💤 Dormant
  ├── Creatures bay/đi quanh (nếu đã unlock)
  └── Seasonal visual overlay (Spring/Summer/Autumn/Winter)
  │
  ▼
[Tap 1 cây cụ thể]
  │
  ▼
[Plant Detail Sheet]
  ├── Tên cây + tên habit
  ├── Trạng thái: Healthy / Thirsty / Dormant
  ├── Streak hiện tại + best streak
  ├── Consistency score (30d)
  ├── Growth stage visual
  ├── WHY reason (nếu đã viết)
  └── [Tưới nước] nếu chưa check-in hôm nay
  │
  ▼
[Tùy chọn] Long-press cây → Share garden snapshot
```

---

### 31.6 Flow 6: Login Prompt (Day 3+)

```
[User dùng app 3 ngày KHÔNG đăng nhập]
  │
  ▼
[Sau khi check-in xong ngày 3]
  │
  ▼
[Soft prompt xuất hiện]
  "🌱 Vườn của bạn đang lớn! Muốn lưu an toàn?"
  │
  ├── [Đăng ký miễn phí] → Auth flow (Google/Apple/Email)
  │     → Sync data lên Supabase
  │     → Unlock cloud backup
  │
  ├── [Để sau] → Dismiss, nhắc lại sau milestone tiếp
  │
  └── [Không, cảm ơn] → Không nhắc nữa (until settings)
```

**Trigger alternatives**: Cũng prompt khi đạt 7-day streak hoặc tạo habit thứ 3.

---

### 31.7 Flow 7: Weekly League Cycle

```
[Thứ 2 00:00 — Tuần mới]
  │
  ▼
[Xếp vào nhóm ~25 người cùng league]
  │
  ▼
[Trong tuần: Earn XP từ habits + quests]
  ├── XP chỉ từ unique habit completion
  ├── Recovery XP cũng count
  └── Leaderboard cập nhật real-time
  │
  ▼
[CN 23:59 — Kết thúc tuần]
  │
  ├── Top 5 → 🎉 Promotion animation
  │     → Lên league tiếp theo
  │     → Share card: "Lên Vườn Vàng! 🥇"
  │
  ├── Middle → Giữ nguyên league
  │     → "Tuần tốt! Tiếp tục nhé 🌿"
  │
  └── Bottom 5 → Demotion nhẹ nhàng
        → "Tuần sau thử lại nhé 🌱"
        → Xuống 1 league (trừ Bronze)
```

---

### 31.8 Flow 8: Share Achievement

```
[User đạt milestone]
  (7-day streak / lên rank / bloom / league promotion)
  │
  ▼
[Achievement popup]
  ├── Animation celebration
  ├── Badge unlock
  └── [📤 Chia sẻ] [✕ Đóng]
  │
  ▼
[Tap "Chia sẻ"]
  │
  ▼
[Share Card Preview]
  ├── Card 1080x1920 (Story) hoặc 1080x1080 (Feed)
  ├── Garden illustration background
  ├── User name + danh hiệu + achievement
  ├── CTA: "habitgarden.app"
  └── KHÔNG hiện chi tiết habit (privacy)
  │
  ▼
[Share Sheet OS] → Instagram / Facebook / TikTok / Save
```

---

### 31.9 Flow 9: Buddy & Social Interaction

```
[User đã login + Phase 3]
  │
  ▼
[Tab "🤝 Bạn bè"]
  │
  ▼
[Thêm buddy] → Invite link / Search username
  │
  ▼
[Buddy accepted]
  │
  ▼
[Activity Feed hiện]
  ├── "Minh đạt 30-day streak! 🌸"
  ├── "Lan lên Nghệ nhân vườn!"
  └── "Hùng recovery thành công! 🔄"
  │
  ▼
[Tap reaction]
  ├── 🎉 Cheer → confetti animation cho buddy
  ├── 💧 Water → tưới nước vườn buddy (+5 HP)
  └── 👊 Nudge → nhắc nhẹ buddy
  │
  ▼
[Friend Quest xuất hiện (tuần)]
  "Cùng Minh hoàn thành 100% habits 3 ngày tuần này"
  │
  ├── Cả 2 hoàn thành → 🤝 Garden Partners badge + bonus XP
  └── 1 người miss → quest fail, tuần sau có quest mới
```

---

### 31.10 Flow 10: Tổng hợp — Một ngày điển hình

```
07:00  📱 Notification: "🌱 Mầm nhắc: Đến giờ routine sáng!"
       │
07:01  🏠 Mở app → Home screen
       ├── 3 habits hôm nay
       ├── Daily quests: Tưới sớm / Chạy stack / Chăm tất cả
       └── League position: #8 Vườn Vàng
       │
07:02  🏃 Bắt đầu Morning Stack
       ├── Thiền 5p ✅ → +10 XP
       ├── Đọc 10p ✅ → +10 XP
       └── Uống nước ✅ → +10 XP
       Stack bonus +20 XP
       │
07:15  ✨ "Perfect morning! 🌟"
       ├── Quest "Tưới sớm" ✅ (+15 XP)
       ├── Quest "Chạy stack" ✅ (+20 XP)
       └── Mầm nhảy vui 🎉
       │
12:00  📱 Notification habit trưa
       → Check-in 1 habit → +10 XP
       │
20:00  📱 Notification habit tối
       → Check-in 1 habit cuối → +10 XP
       → Quest "Chăm tất cả" ✅ (+25 XP)
       → 🎁 Quest Chest! +30 XP bonus
       │
20:01  🌱 Vào Garden → thấy tất cả cây healthy
       💧 Tưới nước cho buddy Minh
       │
20:02  📊 Check Profile
       ├── Tổng XP hôm nay: 130
       ├── League: lên #5 Vườn Vàng
       └── Streak: 24 ngày 🔥
       │
       Đóng app. Ngày mai lặp lại.
```

---

### 31.11 Flow Map — Tổng quan navigation

```
┌─────────────────────────────────────────┐
│              HABIT GARDEN                │
│                                         │
│  [Onboarding] ──→ [Home] ←── [Login]   │
│                     │                    │
│         ┌───────────┼───────────┐       │
│         │           │           │       │
│         ▼           ▼           ▼       │
│     [Garden]    [Stacks]    [Profile]   │
│         │           │           │       │
│    [Plant       [Stack      [Badges]    │
│     Detail]     Runner]     [Stats]     │
│         │                   [Settings]  │
│         ▼                               │
│    [Share Card]                          │
│                                         │
│  ── Bottom Nav ──                       │
│  🏠 Home  🌱 Garden  📚 Library        │
│  🤝 Social  👤 Profile                 │
│                                         │
│  ── Overlays ──                         │
│  [Recovery Quest] [Daily Quests]        │
│  [League Board] [Achievement Popup]     │
│  [Monthly Challenge] [Friend Quest]     │
│  [Login Prompt] [Share Sheet]           │
└─────────────────────────────────────────┘
```

---

## 32. Hệ thống Lịch trình & Nhắc nhở — Deep Design

> Mỗi thói quen trong thực tế không chỉ là "làm hay không làm" — nó gắn với **khung giờ**, **thời điểm cụ thể**, và **tần suất lặp lại**. Hệ thống reminder quyết định user có nhớ mở app hay không. Cần thiết kế sâu vì đây là **bridge giữa ý định và hành động**.

### 32.1 Vấn đề với cấu trúc hiện tại

| Hiện tại | Thiếu gì | Hậu quả |
|----------|----------|---------|
| `frequency` chỉ có daily/weekly/custom | "Custom" chưa define rõ (thứ nào? bao nhiêu lần/tuần?) | User không thể chọn "thứ 2, 4, 6" hoặc "3 lần/tuần tùy ý" |
| `reminderTime` là 1 String duy nhất | Không hỗ trợ nhiều reminder, không có snooze, không pre-remind | Bỏ lỡ notification = bỏ lỡ habit, không cơ hội thứ 2 |
| Không có concept "time window" | Không biết habit thuộc buổi nào (sáng/trưa/tối) | Không thể gợi ý Stack thông minh, Smart Notification bị giới hạn |
| Không có recurrence pattern | Không biết ngày nào cần active, ngày nào không | Streak bị tính sai khi user chỉ muốn làm 3 ngày/tuần |

### 32.2 Time Slot — Khung thời gian

**Concept**: Mỗi habit thuộc một **khung giờ** trong ngày. Đây là nền tảng cho Habit Stacking (gom habit cùng khung giờ), Smart Notification, và Daily View.

| Time Slot | Khung giờ mặc định | Icon | Ví dụ habit |
|-----------|-------------------|------|-------------|
| 🌅 Sáng sớm | 05:00 - 08:00 | ☀️ | Thiền, chạy bộ, uống nước |
| 🌤️ Buổi sáng | 08:00 - 12:00 | 🌤️ | Deep work, đọc sách, học tập |
| ☀️ Buổi trưa | 12:00 - 14:00 | 🍽️ | Nghỉ ngơi, ăn healthy, đi bộ |
| 🌆 Buổi chiều | 14:00 - 18:00 | 🌆 | Tập gym, review công việc |
| 🌙 Buổi tối | 18:00 - 22:00 | 🌙 | Journal, đọc sách, quality time |
| 🌌 Đêm | 22:00 - 00:00 | 🛏️ | Ngủ sớm, skincare, không MXH |
| ⏳ Bất kỳ | Cả ngày | 🔄 | Uống 2L nước, đếm bước chân |

**Rules**:
- User chọn time slot khi tạo habit (hoặc app gợi ý dựa trên habit type)
- Time slot dùng để **nhóm habit** trên Home screen: sáng → trưa → tối
- Habit cùng time slot → app gợi ý tạo Stack
- Time slot **KHÔNG ép** user phải hoàn thành đúng giờ — chỉ là "khi nào bạn định làm"
- Anti-habit (habit xấu) luôn là "⏳ Cả ngày" trừ khi user chọn khác

**UX trên Home Screen**:
```
┌─────────────────────────────┐
│  TODAY — 4/6 completed       │
│─────────────────────────────│
│  🌅 BUỔI SÁNG               │
│  ✅ Thiền 10 phút    🌸 Lv5  │
│  ✅ Uống nước        🌿 Lv3  │
│  ⬜ Chạy bộ         🌱 Lv2  │
│─────────────────────────────│
│  🌆 BUỔI CHIỀU              │
│  ✅ Đọc sách 30p    🌳 Lv4  │
│─────────────────────────────│
│  🌙 BUỔI TỐI                │
│  ⬜ Viết journal     🌿 Lv3  │
│─────────────────────────────│
│  ⏳ CẢ NGÀY                  │
│  ✅ Không lướt MXH   🌱 Lv1  │
└─────────────────────────────┘
```

### 32.3 Specific Time — Thời gian cụ thể

**Concept**: Ngoài time slot, user có thể chọn **giờ cụ thể** cho habit. Đây là anchor moment theo tâm lý học (BJ Fogg's Tiny Habits).

**Hai chế độ**:

| Chế độ | Mô tả | Khi nào dùng |
|--------|--------|-------------|
| 🎯 Giờ cố định | Luôn lúc 7:00, 12:30, 21:00 | Habit gắn với routine cố định (thiền sáng, ăn trưa healthy) |
| 🔗 Sau sự kiện | "Sau khi đánh răng", "Sau khi đến công ty" | Anchor-based habit (Tiny Habits method) |

**Giờ cố định**:
- User chọn giờ chính xác (time picker)
- App gửi reminder đúng giờ đó
- Nếu user thường hoàn thành sớm/muộn hơn → app adaptive (xem §22)

**Sau sự kiện (Anchor Moment)**:
- Đã có trong Habit Stacking (§4) nhưng cần nâng cấp
- Anchor presets: "Sau khi thức dậy", "Sau khi ăn sáng", "Sau khi đến công ty", "Trước khi ngủ"
- Custom anchor: user tự nhập (ví dụ: "Sau khi pha cà phê")
- Anchor KHÔNG trigger notification tự động (app không biết user đã đánh răng chưa)
- Anchor hiện như **label nhắc nhở** trên habit card: "🔗 Sau khi đánh răng"

### 32.4 Recurrence Pattern — Tần suất lặp lại

**Concept**: Không phải habit nào cũng daily. Hệ thống cần hỗ trợ nhiều pattern lặp lại để streak/consistency score tính đúng.

| Pattern | Mô tả | Ví dụ |
|---------|--------|-------|
| 📅 Hàng ngày | Mỗi ngày | Uống nước, thiền, journal |
| 📆 Chọn ngày | Chọn các ngày cụ thể trong tuần | T2-T4-T6: Gym |
| 🔢 X lần/tuần | Hoàn thành X lần trong tuần, tùy ngày | 3 lần/tuần: Chạy bộ |
| 📖 X lần/tháng | Hoàn thành X lần trong tháng | 4 lần/tháng: Dọn nhà |
| 🔁 Mỗi N ngày | Cách N ngày 1 lần | Mỗi 2 ngày: Tập gym |

**UI chọn Recurrence**:
```
┌─────────────────────────────┐
│  How often?                  │
│─────────────────────────────│
│  [📅 Hàng ngày] ← selected │
│  [📆 Chọn ngày trong tuần]  │
│  [🔢 Số lần mỗi tuần]      │
│  [🔁 Cách N ngày]           │
│─────────────────────────────│
│  (Nếu chọn "Chọn ngày"):    │
│  [T2] [T3] [T4] [T5] [T6]  │
│  [T7] [CN]                  │
│  ✅ T2  ✅ T4  ✅ T6        │
│─────────────────────────────│
│  (Nếu chọn "Số lần/tuần"):  │
│  Bao nhiêu lần? [  3  ] /tuần│
│  "Hoàn thành bất kỳ 3 ngày" │
│─────────────────────────────│
│  (Nếu chọn "Cách N ngày"):  │
│  Mỗi [  2  ] ngày           │
│  "Tập → Nghỉ → Tập → ..."  │
└─────────────────────────────┘
```

**Tác động lên Streak & Consistency Score**:

| Pattern | Streak tính sao? | Consistency Score |
|---------|------------------|-------------------|
| Hàng ngày | Miss bất kỳ ngày → reset | Hoàn thành / Tổng ngày × 100% |
| Chọn T2-T4-T6 | Chỉ tính ngày active. Miss T3 không ảnh hưởng | Hoàn thành / Số ngày active × 100% |
| 3 lần/tuần | Streak tính theo tuần (hoàn thành ≥3 = 1 tuần streak) | Tuần đạt / Tổng tuần × 100% |
| Mỗi 2 ngày | Chỉ tính ngày scheduled. Off-day không count | Hoàn thành / Ngày scheduled × 100% |

**Quan trọng**: Ngày không active KHÔNG làm cây héo, KHÔNG trigger recovery quest, KHÔNG gửi notification.

### 32.5 Smart Reminder System — Hệ thống nhắc nhở thông minh

> Nâng cấp từ §22 (Smart Notification Intelligence). Đây là bản thiết kế chi tiết cho reminder per-habit.

**Cấu trúc reminder cho mỗi habit**:

```
Reminder Settings per Habit:
├── 🔔 Reminder ON/OFF toggle (mặc định: ON)
├── ⏰ Primary Reminder
│     ├── Thời gian: 07:00 (hoặc auto từ time slot)
│     └── Nội dung: "🌱 Mầm nhắc: Đến giờ [habit]!"
├── ⏰ Follow-up Reminder (optional, mặc định: OFF)
│     ├── Gửi sau: 30 phút / 1 giờ / 2 giờ nếu chưa check-in
│     └── Nội dung: "🌿 Vẫn chưa tưới [cây]. Chỉ 2 phút thôi!"
├── 🔕 Snooze Options
│     ├── Snooze 15 phút
│     ├── Snooze 30 phút
│     └── Snooze 1 giờ
├── ⚡ Streak Risk Alert (mặc định: ON, KHÔNG tắt được)
│     ├── 2h trước midnight nếu chưa hoàn thành
│     └── "🥀 Còn 2h! Cây [tên] sắp khát nước"
└── 🌙 Quiet Hours
      ├── Mặc định: 22:00 - 07:00
      └── User tùy chỉnh
```

**Toggle ON/OFF — Nguyên tắc**:

| Gì toggle được? | Gì KHÔNG toggle được? |
|-----------------|----------------------|
| ✅ Primary reminder | ❌ Streak Risk Alert (core safety net) |
| ✅ Follow-up reminder | ❌ Recovery prompt khi mở app (in-app, không phải notification) |
| ✅ Milestone celebration notification | ❌ Badge unlock notification |
| ✅ Buddy activity notification | |
| ✅ Daily quest reminder | |

**Snooze Flow**:
```
[Notification đến]
  │
  ├── Tap notification → Mở app → Check-in
  │
  ├── Long-press / Action button → Snooze
  │     ├── [15 phút]
  │     ├── [30 phút]
  │     └── [1 giờ]
  │     → Notification lại sau X phút
  │
  └── Dismiss → Không nhắc lại (trừ Streak Risk)
```

**Adaptive Timing (nâng cấp §22)**:
```
Tuần 1: Reminder lúc 7:00 (user đặt)
Tuần 2: User hoàn thành lúc 6:45 trung bình
  → App dịch reminder lên 6:40 (nhắc trước 5 phút)
Tuần 3: User hoàn thành lúc 7:20 trung bình
  → App dịch reminder về 7:15
Tuần 4: User hoàn thành TRƯỚC khi nhận reminder 5/7 ngày
  → Giảm reminder intensity (soft notification thay vì alert)
```

### 32.6 Reminder Preferences — Cài đặt tổng

**Settings Screen**:
```
┌─────────────────────────────┐
│  🔔 NOTIFICATION SETTINGS    │
│─────────────────────────────│
│  Master Switch          [ON] │
│  ─────────────────────────  │
│  Habit Reminders        [ON] │
│  Follow-up Reminders   [OFF] │
│  Streak Risk Alerts     [ON] │ (không thể tắt)
│  Milestone Celebrations [ON] │
│  Daily Quest Reminder   [ON] │
│  Buddy Activity        [OFF] │
│  ─────────────────────────  │
│  🌙 Quiet Hours              │
│  From: [22:00]  To: [07:00]  │
│  ─────────────────────────  │
│  🤖 Smart Timing        [ON] │
│  "Tự điều chỉnh giờ nhắc    │
│   dựa trên thói quen của bạn"│
│  ─────────────────────────  │
│  🔊 Sound                    │
│  Notification sound    [OFF] │
│  Haptic feedback       [ON]  │
└─────────────────────────────┘
```

**Per-habit override** (trong Habit Detail):
```
┌─────────────────────────────┐
│  🔔 REMINDER cho "Thiền"     │
│─────────────────────────────│
│  Reminder              [ON]  │
│  ⏰ Primary: 07:00           │
│  ⏰ Follow-up: 07:30   [ON]  │
│  🔁 Snooze: cho phép   [ON]  │
│  🤖 Smart Timing       [ON]  │
│  🔗 Anchor: "Sau khi thức dậy"│
└─────────────────────────────┘
```

### 32.7 Tích hợp với hệ thống hiện có

**→ Habit Stacking (§4)**:
- Habits cùng time slot → app gợi ý: "3 habits buổi sáng — tạo Morning Stack?"
- Stack Runner sử dụng specific time của habit đầu tiên trong stack làm reminder time
- Hoàn thành stack = reminder tự động dismiss cho tất cả habits trong stack

**→ Recovery Quest (§17)**:
- Miss ngày scheduled → Recovery prompt hôm sau
- Miss ngày KHÔNG scheduled → Không trigger gì (off-day)
- Nếu user miss nhiều → app gợi ý đổi schedule: "Có vẻ T4 không phù hợp. Đổi sang T5?"

**→ Smart Notification (§22)**:
- Adaptive timing chỉ apply cho habits có Smart Timing ON
- Notification fatigue rules vẫn áp dụng (max 3/ngày overall)
- Quiet hours override tất cả trừ Streak Risk Alert (nếu user set quiet hours 22:00 nhưng midnight gần → vẫn gửi streak risk)

**→ Daily Quests (§26)**:
- Quest "⏰ Đúng giờ" tính dựa trên specific time hoặc time slot
- Quest "🌊 Tưới nước sớm" tính dựa trên time slot đầu tiên trong ngày

**→ Consistency Score**:
- Score CHỈ tính ngày active (dựa trên recurrence pattern)
- Off-day hiện màu xám trên heatmap calendar
- "3/3 tuần này" thay vì "3/7 tuần này" cho habit 3 lần/tuần

### 32.8 Data Model Changes

**Habit entity cần thêm**:

```dart
// Recurrence
List<int>? activeDays;         // [1,3,5] = T2, T4, T6 (ISO weekday)
int? timesPerWeek;             // 3 = 3 lần/tuần tùy ngày
int? intervalDays;             // 2 = mỗi 2 ngày
RecurrenceType recurrenceType; // daily, specificDays, timesPerWeek, interval

// Time Slot
TimeSlot? timeSlot;            // morning, afternoon, evening, night, anytime
String? specificTime;          // "07:00" — giờ cụ thể
String? anchorMoment;          // "Sau khi đánh răng"

// Reminder
bool reminderEnabled;          // ON/OFF toggle
String? primaryReminderTime;   // "07:00"
String? followUpReminderTime;  // "07:30" (optional)
bool snoozeEnabled;            // cho phép snooze
bool smartTimingEnabled;       // adaptive timing
```

**Enums mới**:
```dart
enum RecurrenceType {
  daily,           // Mỗi ngày
  specificDays,    // Chọn ngày cụ thể (activeDays)
  timesPerWeek,    // X lần/tuần (timesPerWeek)
  interval,        // Mỗi N ngày (intervalDays)
}

enum TimeSlot {
  earlyMorning,    // 05:00 - 08:00
  morning,         // 08:00 - 12:00
  noon,            // 12:00 - 14:00
  afternoon,       // 14:00 - 18:00
  evening,         // 18:00 - 22:00
  night,           // 22:00 - 00:00
  anytime,         // Cả ngày
}
```

### 32.9 Câu hỏi mở

| # | Câu hỏi | Gợi ý | Cần test |
|---|---------|-------|----------|
| 1 | Follow-up reminder mặc định ON hay OFF? | **OFF** — tránh spam ở first impression, user bật khi cần | User survey sau 2 tuần |
| 2 | Snooze tối đa bao nhiêu lần/ngày? | **3 lần** — sau đó chỉ còn Streak Risk Alert | Phân tích dismiss rate |
| 3 | Streak Risk Alert có nên tắt được? | **KHÔNG** — đây là safety net cuối cùng, giữ recovery-first promise | Nếu user complain quá nhiều → xem xét |
| 4 | Smart Timing có nên mặc định ON? | **ON** — user không cần biết, app tự adapt | A/B test ON vs OFF retention |
| 5 | "X lần/tuần" nên count theo tuần T2-CN hay bất kỳ 7 ngày? | **T2-CN** (ISO week) — đơn giản, dễ hiểu | User feedback |
| 6 | Có cần "completion window" (hoàn thành trong 1h)? | **KHÔNG cho MVP** — quá rigid, trái recovery-first. Cả ngày đều count | Phase 2 nếu user cần |
| 7 | Time slot tự động từ Library template? | **Có** — template gợi ý time slot, user chỉnh nếu muốn | Giảm friction khi apply template |

### 32.10 Tổng kết — Ưu tiên triển khai

| Ưu tiên | Feature | Phase | Lý do |
|---------|---------|-------|-------|
| P0 | Time Slot (nhóm habit theo buổi) | MVP | Cải thiện Home screen UX rõ rệt |
| P0 | Recurrence Pattern (daily/specific days) | MVP | Streak tính sai nếu không có |
| P0 | Reminder ON/OFF toggle | MVP | User PHẢI kiểm soát được notification |
| P0 | Primary Reminder (1 notification/habit) | MVP | Core retention mechanism |
| P1 | Specific Time + Anchor Moment | Phase 2 | Nâng cấp từ "time slot" sang chính xác |
| P1 | Follow-up Reminder | Phase 2 | Tăng completion rate |
| P1 | Snooze | Phase 2 | Giảm dismiss rate |
| P2 | Smart Timing (adaptive) | Phase 3 | Cần dữ liệu 2+ tuần mới hoạt động |
| P2 | "X lần/tuần" flexible pattern | Phase 3 | Ít user cần pattern phức tạp ở đầu |
| P3 | Interval pattern (mỗi N ngày) | Phase 4 | Edge case, dùng ít |

---

## 33. Phân Tích Thách Thức — Góc Nhìn Người Dùng Thật

> Ngày: 14/05/2026 | Phương pháp: Đặt mình là người dùng, tìm hành vi app chưa lường trước

App đang thiết kế tốt cho **người dùng bình thường trong ngày bình thường**. Có 4 lớp blind spot chưa được giải quyết.

---

### 33.1 Tóm Tắt Các Lớp Blind Spot

| Lớp | Vấn đề cốt lõi |
|-----|---------------|
| Technical | Timezone, offline sync, crash recovery |
| Psychological | Fake log, catastrophic miss, streak mâu thuẫn |
| Lifecycle | Habit tốt nghiệp, seasonal pause, relapse counter |
| Structural | Silent churn, notification fatigue, onboarding over-ambition |

---

### 33.2 P0 — Critical (Phải fix trước launch)

#### 33.2.1 Timezone Boundary Bug

**Scenario:** Người dùng ở VN đi du lịch Nhật (lệch +2h). Hoàn thành habit lúc 23:30 theo cảm nhận của họ nhưng thiết bị đang ở Tokyo timezone → thực ra là 01:30 ngày hôm sau. Streak bị trừ oan. Cây bị tính Thirsty.

**Giải pháp:**
- Lưu `user_timezone` cố định lúc tạo tài khoản, không theo device timezone tự động.
- Cho phép user set "Day reset time" (mặc định 00:00, nhưng hỗ trợ 02:00/03:00 cho người ngủ muộn).
- Cảnh báo khi detect timezone change > 3 tiếng.

#### 33.2.2 Offline Sync Conflict

**Scenario:** Người dùng đi cắm trại 3 ngày không có mạng, check-in offline mỗi ngày. Khi về, sync lên cloud — nhưng server đã tính 3 ngày miss và chuyển cây sang Dormant.

**Giải pháp:**
- **"Offline user wins"**: Nếu có offline log hợp lệ trong khoảng thời gian, ưu tiên log đó, không tin trạng thái server.
- Offline logs có timestamp chính xác + device signature.
- UI khi sync: "Chào mừng quay lại! Chúng tôi đã sync 3 ngày hoạt động của bạn." (KHÔNG hiển thị trạng thái server cũ)

#### 33.2.3 App Crash Sau Check-in

**Scenario:** Bấm "Done" → app freeze → crash. Mở lại thấy habit chưa được tính. User frustration hoặc duplicate log.

**Giải pháp:**
- Write-ahead log (WAL): ghi intent check-in vào queue riêng trước khi process.
- Idempotency key cho mỗi check-in action.
- Khi mở lại app → check pending actions queue và thực thi lại.

#### 33.2.4 Silent Churn Detection

**Scenario:** Người dùng dùng đều đặn 2 tuần rồi bỗng dừng. Không xóa app. Không unsubscribe. Notification tiếp tục bắn → user bực → block notification → churn vĩnh viễn.

**Giải pháp — "Absence Curve":**
- D3 miss → đổi tone notification sang nhẹ nhàng hơn.
- D7 miss → gửi 1 notification duy nhất: "Vườn của bạn đang ngủ đông. Bạn có muốn quay lại không?"
- D14 → **dừng notification hoàn toàn**, đợi user tự mở.
- Khi user mở lại sau 7+ ngày → trigger "Welcome back flow" thay vì màn hình garden đầy cây Dormant.

---

### 33.3 P1 — High (Ảnh hưởng core value prop)

#### 33.3.1 Completion Theater (Fake Check-in)

**Scenario:** User click "Done" cho "Thiền 10 phút" nhưng thực ra chỉ ngồi 1 phút rồi thấy chán. Cây vẫn được tưới, XP vẫn nhận. Sau vài tuần check-in ảo, cây nở hoa nhưng thói quen thật không được xây → mất trust vào app.

**Giải pháp:**
- Thêm optional reflection prompt sau check-in: "Bạn cảm thấy thế nào?" (1-5 sao). Dữ liệu chỉ để user tự nhìn lại.
- Sau 30 ngày: gợi ý "Bạn đã thành thạo habit này? Muốn nâng level không?"
- Không thể ngăn hoàn toàn, nhưng giảm incentive fake bằng cách không show streak count nổi bật.

#### 33.3.2 Catastrophic Miss — Extended Absence

**Scenario:** User bị ốm nặng 2 tuần, mất người thân, hoặc deadline cực kỳ căng thẳng. Quay lại thấy toàn bộ garden Hibernating + recovery quest dài.

**Đây là thời điểm nguy hiểm nhất cho retention.** Người dùng đang trong trạng thái vulnerable nhất. Garden tàn pháo sẽ là cú cuối cùng.

**Giải pháp — "Life happens" mode:**
- User activate "Tôi đang trải qua giai đoạn khó" → app pause tất cả decay, giữ trạng thái cây. Không cần giải thích lý do.
- Giới hạn 2-3 lần/năm để tránh abuse.
- Khi quay lại: "Xin chào lại. Vườn của bạn vẫn đang chờ. Sẵn sàng tưới cây đầu tiên chưa?" (KHÔNG đề cập số ngày miss).

#### 33.3.3 Streak vs Recovery Messaging — Mâu Thuẫn Thiết Kế

**Vấn đề:** App nói "miss không sao" nhưng vẫn hiển thị streak counter đếm lại từ 0 sau mỗi miss, và "Best streak: 23 days" ở vị trí nổi bật. Người dùng vẫn bị tâm lý streak chi phối dù có recovery mechanic.

**Đây là bug thiết kế, không phải feature request.**

**Giải pháp:**
- **Primary metric**: Consistency Score (% ngày hoàn thành trong 30 ngày) — KHÔNG reset.
- **Secondary**: Streak hiện nhỏ, không có animation riêng khi streak dài.
- Miss + recover → celebration tương đương "ngày thường hoàn thành" — không penalty visual nào.

#### 33.3.4 Contextual Impossibility — Ngày Bất Thường

**Scenario:** "Uống 2L nước" dễ trong ngày bình thường. Nhưng hôm nay đi phẫu thuật, đám cưới từ sáng đến 23h, hoặc trên máy bay 14 tiếng. App tính miss và trừ điểm cây.

**Giải pháp — "Skip ngày này":**
- User skip với lý do → không tính miss, không tính done. **Trung tính**.
- Giới hạn: 2-3 lần/tháng per habit (khác với Shield về semantics: Shield bảo vệ streak, Skip thì streak = không đổi).

---

### 33.4 P2 — Medium (Long-term retention)

#### 33.4.1 Habit Lifecycle: Tốt Nghiệp

Sau 6 tháng, "Đọc 1 trang sách" đã thành automatic habit. Habit cũ là dead weight trong app — gây friction khi check-in.

**Giải pháp:** Sau khi cây đạt Bloom + 90 ngày liên tiếp → option "Mark as Mastered". Cây thành **trophy plant** (vẫn hiện trong garden nhưng không cần check-in). Achievement: "🎓 Lifetime Habit Unlocked!"

#### 33.4.2 Habit Lifecycle: Seasonal Habits

"Bơi lội 3 lần/tuần" không thể làm mùa đông ở Hà Nội. App tính miss liên tục → cây Hibernating mỗi năm.

**Giải pháp:** "Seasonal habit" tag. User set active months. Trong tháng inactive → cây vào "winter rest" (visual: tuyết nhẹ phủ), không tính miss, countdown "Back in X months."

#### 33.4.3 Anti-Habit Relapse Counter

"Day 45 clean" → slip 1 ngày → counter về 0. Tâm lý: "Dù sao cũng reset rồi, làm tiếp đi." → Churn.

**Giải pháp:**
- Phân biệt **current clean streak** (reset khi relapse) vs **lifetime clean record** (không bao giờ reset).
- Khi relapse: "Bạn đã có 45 ngày sạch. Đây là lần đầu bạn trượt. Bắt đầu lại ngay bây giờ?"
- Không bao giờ show "Day 0" — thay vào đó: "Day 1 của chuỗi mới. Tổng lifetime clean: 45 ngày."

#### 33.4.4 Identity Crisis Trigger

WHY kiểu "Tôi là người chăm chỉ rèn luyện" → miss nhiều ngày → "thật ra tôi không phải người đó" → bỏ app.

**Giải pháp:** Reframe WHY từ identity → **journey**:
- KHÔNG: "Tôi là người chăm chỉ rèn luyện."
- CÓ: "Tôi đang trở thành người chăm chỉ rèn luyện."
- Khi recovery: "Người chăm chỉ rèn luyện không phải là người không bao giờ bỏ — đó là người biết quay lại. Bạn đang chứng minh điều đó ngay bây giờ."

#### 33.4.5 Over-Ambition Onboarding

User hứng khởi, tạo 6 habit ngày đầu. Tuần 2 mở app thấy 6 task chưa xong → overwhelmed → đóng app.

**Giải pháp:**
- **Hard limit 3 habits active trong 14 ngày đầu** (không thể unlock sớm hơn).
- Giải thích: "Nghiên cứu cho thấy 3 habits/ngày là điểm tối ưu khi bắt đầu. Bạn sẽ unlock thêm sau 14 ngày."
- Habit thứ 4+: thêm vào **waitlist** — "Sẽ active sau khi habit hiện tại ổn định."

#### 33.4.6 Notification Timing Mismatch

Reminder cố định 7:00 sáng nhưng hôm đó user đang họp. Notification bị dismiss → không nhớ nữa.

**Giải pháp:**
- **Flexible reminder window**: "Remind me between 7:00 - 9:00 AM" — app chọn smart timing trong window.
- **"Best time" learning**: Sau 2 tuần gợi ý: "Bạn hay hoàn thành habit này lúc 7:30. Đặt reminder lúc 7:20 nhé?"
- **Miss-detection**: Nếu user không tương tác với notification sau 30 phút → gửi lại 1 lần với message nhẹ hơn.

---

### 33.5 P3 — Low (Edge cases)

| # | Vấn đề | Giải pháp nhanh |
|---|--------|----------------|
| 33.5.1 | Habit phụ thuộc người khác ("tập gym với bạn") | Tag "external dependency" → miss vì lý do external không tính Consistency Score |
| 33.5.2 | Shared device (bố con dùng chung điện thoại) | Guest mode / quick-switch profile (Phase 3+) |
| 33.5.3 | Habit "3 lần/tuần" hiển thị miss vào ngày không scheduled | Home screen chỉ show habits scheduled hôm nay. Habit N lần/tuần: hiện "3 lần còn lại tuần này" |

---

### 33.6 Ma Trận Ưu Tiên

| # | Vấn đề | Impact | Probability | Priority | Effort |
|---|--------|--------|-------------|----------|--------|
| 1 | Timezone bug | 🔴 High | 🟡 Med | **P0** | Medium |
| 2 | Offline sync conflict | 🔴 High | 🟡 Med | **P0** | High |
| 3 | App crash check-in | 🔴 High | 🟠 Low | **P0** | Medium |
| 4 | Silent churn | 🔴 High | 🔴 High | **P0** | Low |
| 5 | Fake check-in | 🟡 Med | 🔴 High | **P1** | Low |
| 6 | Catastrophic miss | 🔴 High | 🟡 Med | **P1** | Medium |
| 7 | Streak vs recovery paradox | 🔴 High | 🔴 High | **P1** | Low |
| 8 | Contextual impossibility | 🟡 Med | 🔴 High | **P1** | Low |
| 9a | Habit graduation | 🟡 Med | 🟡 Med | **P2** | Medium |
| 9b | Seasonal habits | 🟠 Low | 🟡 Med | **P2** | High |
| 9c | Anti-habit relapse counter | 🟡 Med | 🟡 Med | **P2** | Low |
| 10 | Over-ambition onboarding | 🟡 Med | 🔴 High | **P2** | Low |
| 11 | Identity crisis trigger | 🟡 Med | 🟡 Med | **P2** | Low |
| 12 | Notification timing | 🟡 Med | 🔴 High | **P2** | Medium |
| 13 | External dependency | 🟠 Low | 🟠 Low | **P3** | Medium |
| 14 | Shared device | 🟠 Low | 🟠 Low | **P3** | High |
| 15 | Weekly freq display | 🟡 Med | 🟡 Med | **P3** | Low |

---

### 33.7 Câu Hỏi Thay Đổi Tư Duy

> **"App sẽ hành xử như thế nào vào những ngày tồi tệ nhất trong cuộc sống của người dùng?"**

Habit app thật sự tốt không được đo bằng ngày "happy path" — mà bằng ngày người dùng **bị ốm, bị thất tình, cháy deadline, hoặc vừa trải qua mất mát**. Đó là lúc quyết định họ có quay lại không.

Nếu Habit Garden trả lời câu hỏi đó đúng hơn các đối thủ, đây sẽ là sản phẩm thực sự khác biệt.

---

*Phân tích thêm vào: 14/05/2026*

---

## 34. Thiết Kế Giải Pháp — Design Spec cho Các Thách Thức

> Section này là **bản thiết kế cụ thể** (UX flows, UI copy, trạng thái, data model) để triển khai các fix từ §33. Đây là nguồn sự thật trước khi viết code.

---

### 34.1 [P0] Timezone-Safe Day Boundary

#### Vấn đề
App hiện dùng `DateTime.now()` của device. Khi user đi du lịch, device timezone thay đổi, làm sai lệch boundary "hôm nay" và trừ streak oan.

#### Data Model Changes
```
UserProfile thêm:
  - owner_timezone: String  // IANA, ví dụ "Asia/Ho_Chi_Minh" — lưu lúc onboarding, KHÔNG tự cập nhật
  - day_reset_hour: int     // 0–23, mặc định 0 (nửa đêm). User có thể đổi sang 2 hoặc 3

HabitLog thêm:
  - logical_date: String   // "yyyy-MM-dd" theo owner_timezone, KHÔNG UTC
```

#### Logic
```
hàm logicalToday(userTimezone, dayResetHour):
  1. Lấy DateTime.now().toUtc()
  2. Convert sang userTimezone
  3. Nếu giờ hiện tại < dayResetHour → logical date = hôm qua
  4. Trả về "yyyy-MM-dd"

Tất cả so sánh streak/miss dùng logical_date, không dùng DateTime trực tiếp
```

#### UX — Timezone Drift Warning
Khi phát hiện device timezone lệch > 3 tiếng so với owner_timezone:
```
┌─────────────────────────────────────────┐
│  🌍 Bạn đang ở múi giờ khác?           │
│                                         │
│  Thói quen vẫn đang tính theo giờ      │
│  Việt Nam (Asia/Ho_Chi_Minh) của bạn.  │
│                                         │
│  [Giữ nguyên]   [Cập nhật múi giờ]    │
└─────────────────────────────────────────┘
```
**Quan trọng:** "Giữ nguyên" là default. User phải chủ động đổi.

#### UX — Day Reset Setting (trong Profile → Settings)
```
Ngày của bạn bắt đầu lúc mấy giờ?
○ 00:00 (Nửa đêm — mặc định)
○ 02:00 (Dành cho người ngủ muộn)
○ 04:00 (Dành cho người làm ca đêm)
```

---

### 34.2 [P0] Offline-Wins Conflict Resolution

#### Vấn đề
`Last-write-wins` sẽ ghi đè offline log hợp lệ bằng trạng thái server (đã tính miss). User đi offline check-in, về nhà thấy cây vẫn Dormant.

#### Data Model Changes
```
HabitLog thêm:
  - source: Enum("user_device" | "offline_sync" | "server")
  - idempotency_key: String  // UUID sinh lúc user tap Done, dùng để dedup
  - sync_status: Enum("pending" | "committed" | "synced")
```

#### Conflict Resolution Rule
```
Ưu tiên theo thứ tự:
  1. offline_sync có valid timestamp trong khoảng thời gian → WIN
  2. user_device committed → WIN
  3. server (chỉ dùng khi không có local log nào)

Nguyên tắc: "Offline user wins" — không bao giờ override log của chính user bằng suy đoán của server.
```

#### UX — Welcome Back After Offline
Khi sync hoàn thành sau thời gian offline:
```
┌─────────────────────────────────────────┐
│  ✅ Chào mừng trở lại!                 │
│                                         │
│  Chúng tôi đã đồng bộ 3 ngày          │
│  hoạt động của bạn.                    │
│                                         │
│  [Xem vườn]                            │
└─────────────────────────────────────────┘
```
**KHÔNG** hiển thị: "Bạn đã miss 3 ngày" hay trạng thái server cũ.

---

### 34.3 [P0] Crash-Safe Check-In (WAL Queue)

#### Vấn đề
App crash sau khi user bấm "Done" nhưng trước khi Isar ghi xong → log bị mất.

#### Design: Write-Ahead Log
```
Khi user tap "Done":
  STEP 1: Ghi idempotency_key vào pending_queue (SharedPreferences/SecureStorage)
  STEP 2: Tạo HabitLog với status = "pending"
  STEP 3: Ghi vào Isar → update status = "committed"
  STEP 4: Xóa key khỏi pending_queue

Khi app khởi động:
  - Kiểm tra pending_queue
  - Nếu có key chưa xóa → log chưa committed → thực thi lại STEP 2–4
  - Idempotency_key đảm bảo không bị duplicate nếu STEP 3 đã thành công nhưng crash trước STEP 4
```

#### UX — Recovery Banner (nếu phát hiện uncommitted log khi khởi động)
```
┌─────────────────────────────────────────┐
│  🔄 Chúng tôi đã khôi phục 1 check-in │
│  từ lần trước bị gián đoạn.            │
└─────────────────────────────────────────┘
```
Banner hiển thị 3 giây rồi tự ẩn (không cần user action).

---

### 34.4 [P0] Silent Churn — Absence Curve

#### Vấn đề
Người dùng dừng dùng app nhưng không xóa → notification liên tục bắn → user bực → block notification → churn hoàn toàn.

#### Absence Curve Design
```
Ngày miss   | Notification tone                    | Tần suất
──────────────────────────────────────────────────────────────
D0–D2       | "Tưới cây hôm nay nhé! 🌱"          | Bình thường (theo reminder setting)
D3–D6       | "Vườn của bạn đang nhớ bạn 🥀"      | 1 lần/ngày, tone nhẹ
D7–D13      | "Vườn đang ngủ đông. Quay lại nhé?" | 1 lần duy nhất (D7)
D14+        | Không gửi notification nào           | —
```

#### UX — Welcome Back Flow (khi user mở lại app sau 7+ ngày)
**KHÔNG** hiện màn hình garden đầy cây Dormant ngay. Thay vào đó:
```
Màn hình full-screen (botanical, ấm áp):

    🌿 Xin chào lại, [Tên]!

  Vườn của bạn vẫn đang đây,
  chờ bạn trở về.

  [Xem vườn của tôi →]
```
Chỉ sau khi user chủ động bấm → mới vào garden screen.

---

### 34.5 [P1] Streak vs Recovery Paradox — Thiết Kế Lại Metric

#### Vấn đề
Streak counter đếm về 0 sau mỗi miss mâu thuẫn với messaging "recovery không sao". User bị tâm lý streak áp đảo dù có recovery mechanic.

#### Thiết Kế Mới: Consistency Score là Primary

**Home screen — Progress Card:**
```
TRƯỚC:                    SAU:
┌────────────┐           ┌─────────────────────┐
│ 🔥 23 ngày │           │ 📊 Độ nhất quán     │
│ Streak     │    →      │ 78%  (30 ngày qua)  │
│ Best: 23   │           │ ▓▓▓▓▓▓▓▓░░          │
└────────────┘           │ streak: 5 ngày (nhỏ)│
                         └─────────────────────┘
```

**Quy tắc hiển thị:**
- Consistency Score (%) = metric chính, to, đậm, KHÔNG reset
- Streak = phụ, font nhỏ hơn, không animation riêng
- Khi miss + recovery → celebration animation GIỐNG HỆT ngày hoàn thành thường (không phân biệt)
- Không bao giờ hiển thị "Streak 0" — thay bằng "Đang phục hồi 🌱"

**Consistency Score calculation:**
```
score = (số ngày completed / số ngày scheduled) * 100
        trong window 30 ngày gần nhất
Skip-days và Life-Happens-days KHÔNG tính vào denominator
Chỉ tính ngày thực sự "missed" (không skip, không life-happens)
```

---

### 34.6 [P1] "Life Happens" Mode

#### Vấn đề
Người dùng bị ốm nặng, mất người thân, deadline cực lớn → bỏ app 2+ tuần → quay lại thấy garden tàn pháo → churn vĩnh viễn.

#### UX Flow — Activate Life Happens

Có thể kích hoạt từ: Home screen menu (⋯) → "Tôi đang trải qua giai đoạn khó"

```
┌─────────────────────────────────────────┐
│  🤍 Chúng tôi hiểu.                    │
│                                         │
│  Đôi khi cuộc sống cần được ưu tiên    │
│  hơn thói quen. Vườn của bạn sẽ được  │
│  giữ nguyên trong lúc này.             │
│                                         │
│  Bạn không cần giải thích lý do.       │
│                                         │
│  [Tiếp tục — bảo vệ vườn của tôi]      │
│  [Bỏ qua]                              │
└─────────────────────────────────────────┘
```

#### State Machine — Life Happens
```
Active Life Happens:
  - Tất cả cây freeze ở trạng thái hiện tại (không decay)
  - Không tính miss, không tính consistency
  - Icon nhỏ trên mỗi cây: 🌸 (protected)
  - Không gửi habit reminder notification
  - Vẫn gửi "Vườn đang chờ bạn" nếu user muốn (optional toggle)

Giới hạn:
  - Tối đa 3 lần/năm calendar (Jan 1 reset)
  - Không có thời hạn cố định (user tự deactivate)
  - Nếu đã dùng 3/3: nút mờ đi, tooltip "Bạn đã dùng hết Life Happens năm nay"

Khi deactivate (user mở app, bấm "Tôi đã sẵn sàng quay lại"):
  - Garden state giữ nguyên như lúc activate
  - Hiển thị Welcome Back screen (§34.4)
  - KHÔNG đề cập số ngày đã qua
```

---

### 34.7 [P1] "Skip Ngày Này" Mechanic

#### Vấn đề
Ngày không thể thực hiện habit vì lý do bất khả kháng (phẫu thuật, đám cưới, máy bay). App tính miss và trừ điểm cây.

#### Sự khác biệt với Shield
```
Shield:   Bảo vệ STREAK (streak không bị reset)
Skip:     Ngày đó TRUNG TÍNH — không tính miss, không tính done, không ảnh hưởng streak
```

#### UX — Skip Day
Vuốt trái thẻ habit → hiện action bar:
```
[💤 Skip hôm nay]  [🗑 Xóa]
```

Khi bấm Skip:
```
┌─────────────────────────────────────────┐
│  Bỏ qua "Thiền 10 phút" hôm nay?       │
│                                         │
│  Hôm nay sẽ được bỏ qua — không tính  │
│  vào miss, không ảnh hưởng streak.     │
│                                         │
│  Còn 2 lần skip trong tháng này.       │
│                                         │
│  [Xác nhận skip]   [Huỷ]              │
└─────────────────────────────────────────┘
```

#### Budget
- **3 skip/tháng/habit** (reset ngày 1 mỗi tháng)
- Khi hết budget: nút Skip disable, tooltip "Hết lượt skip tháng này"
- Consistency Score: ngày skip **không tính vào denominator**

---

### 34.8 [P1] Completion Theater (Fake Check-in) — Giảm Incentive

#### Vấn đề
User check-in ảo. Không thể ngăn hoàn toàn, nhưng có thể giảm incentive.

#### Giải Pháp 1: Optional Reflection Prompt
Sau khi check-in, hiển thị nhẹ nhàng (không bắt buộc):
```
┌────────────────────────────────────────┐
│  ✅ Thiền 10 phút — xong!             │
│                                        │
│  Bạn cảm thấy thế nào sau đó?        │
│  ⭐ ⭐ ⭐ ⭐ ⭐                        │
│  [Bỏ qua]                             │
└────────────────────────────────────────┘
```
Dữ liệu reflection chỉ **user tự xem** trong Stats screen. Không ảnh hưởng XP hay streak. Không bị judge.

#### Giải Pháp 2: Habit Mastery Prompt (sau 30 ngày)
```
🎉 Bạn đã duy trì "Thiền 10 phút" được 30 ngày!

Bạn muốn:
[🌱 Nâng lên 15 phút]   [🏆 Đánh dấu đã thành thạo]   [Giữ nguyên]
```
Kéo user vào việc thật sự cải thiện thói quen, không chỉ check-in.

---

### 34.9 [P2] Habit Lifecycle — Ba Trạng Thái Mới

#### 34.9.1 Graduated (Mastered)

**Điều kiện:** Cây đạt Bloom stage VÀ 90 ngày liên tiếp

**UX Flow:**
```
🎓 "Thiền 10 phút" đã trở thành thói quen cả đời!

Cây này sẽ ở lại vườn của bạn như một kỷ niệm.
Bạn không cần check-in nữa — thói quen này đã là một phần của bạn.

[🏆 Xem thành tích]   [OK]
```

**Visual trong Garden:**
- Cây có gold border/glow
- Badge "🏆" nhỏ ở góc
- Không hiện trong Today's habits list
- Slot mở thêm 1 habit mới

#### 34.9.2 Seasonal Habit

**Tạo habit → bước "Thời gian hoạt động":**
```
Thói quen này có giới hạn mùa không?
○ Quanh năm (mặc định)
○ Chỉ theo mùa:
  [Tháng 3] [Tháng 4] [Tháng 5] ...  (multi-select)
```

**Trong tháng inactive:**
- Cây hiển thị visual "ngủ đông" (màu pastel, tuyết nhẹ phủ)
- Không tính miss, không tính Consistency Score denominator
- Badge "❄️" + "Sẽ quay lại tháng 3"
- Không gửi reminder

#### 34.9.3 Anti-Habit Relapse Counter

**Thay đổi UX hoàn toàn cho loại "bad habit":**

Khi check-in chống lại bad habit (ngày không làm):
```
🟢 Ngày 46 không lướt MXH
   Lifetime clean: 46 ngày
```

Khi relapse (lỡ làm):
```
KHÔNG HIỆN: "Day 0" hay "Streak reset"

THAY BẰNG:
┌─────────────────────────────────────────┐
│  Hôm nay có một khoảnh khắc khó.       │
│                                         │
│  Bạn đã có 45 ngày sạch — điều đó      │
│  vẫn thật, vẫn còn giá trị.            │
│                                         │
│  Hôm nay là ngày 1 của chuỗi mới.      │
│  Lifetime clean: 45 ngày.              │
│                                         │
│  [Bắt đầu lại ngay]                    │
└─────────────────────────────────────────┘
```

**Data model:**
```
Habit (type=bad) thêm:
  - current_clean_streak: int   // reset khi relapse
  - lifetime_clean_days: int    // KHÔNG BAO GIỜ reset
  - total_relapse_count: int    // để user tự theo dõi pattern
```

---

### 34.10 [P2] Onboarding Hard Limit — 3 Habits trong 14 Ngày

#### Quy tắc
- Trong 14 ngày đầu: chỉ được có tối đa 3 active habits
- Habit thứ 4 trở đi → vào "Hàng chờ"
- Ngày 15: tự động unlock, user được thêm đến max 7

#### UX — Màn Hình Tạo Habit khi đã có 3
```
┌─────────────────────────────────────────┐
│  🌱 Vườn đang phát triển tốt!          │
│                                         │
│  Nghiên cứu cho thấy bắt đầu với       │
│  3 thói quen giúp bạn thành công       │
│  hơn 2 lần so với bắt đầu nhiều hơn.  │
│                                         │
│  Bạn có thể thêm habit này vào         │
│  hàng chờ — sẽ active tự động sau      │
│  14 ngày khi vườn đã ổn định.          │
│                                         │
│  [Thêm vào hàng chờ]   [OK, thôi]     │
└─────────────────────────────────────────┘
```

#### UX — Waitlist Section (trong Habits screen)
```
ACTIVE (3/3)
  [Habit card 1]
  [Habit card 2]
  [Habit card 3]

HÀNG CHỜ — Mở khóa sau 9 ngày nữa
  [Habit card 4]  (mờ, có badge "⏳ 9 ngày")
```

---

### 34.11 [P2] Identity Crisis — Reframe WHY Journal

#### Quy tắc Copy
**Khi tạo habit, prompt WHY:**
```
Tại sao thói quen này quan trọng với bạn?

💡 Gợi ý: Hãy viết theo hướng "Tôi đang trở thành..."
   thay vì "Tôi là..."

Ví dụ:
  ✗ "Tôi là người tập thể dục hàng ngày"
  ✓ "Tôi đang trở thành người chăm sóc sức khỏe"
```

**Recovery message — khi plant state thay đổi sang Wilting/Dormant:**
```
Cây "Tập thể dục" cần được tưới nước.

Bạn đang trên hành trình trở thành
người chăm sóc sức khỏe của mình.
Người kiên trì không phải là người
không bao giờ dừng — mà là người
biết cách bắt đầu lại.

[💧 Tưới nước 2 phút ngay bây giờ]
```

---

### 34.12 [P2] Notification Window (Flexible Reminder)

#### Thay đổi trong Habit Settings

**Trước:**
```
⏰ Nhắc nhở lúc: [07:00]
```

**Sau:**
```
⏰ Nhắc nhở trong khung giờ:
   [07:00]  đến  [09:00]

   App sẽ gửi nhắc nhở trong khoảng thời gian này.
   Sau 14 ngày, app sẽ học giờ bạn hay hoàn thành nhất.
```

#### Smart Timing (Phase 3 — cần đủ log data)
Sau 14 ngày có log, app phân tích giờ hoàn thành nhiều nhất và gợi ý:
```
💡 Bạn hay hoàn thành "Thiền" lúc 07:30.
   Muốn đặt nhắc nhở lúc 07:20 không?
   [Đặt ngay]   [Bỏ qua]
```

#### Follow-up Notification
Nếu user không tương tác với notification sau 30 phút:
```
Lần 1: "Thiền 10 phút đang chờ bạn 🌱"
30 phút sau nếu chưa done:
Lần 2: "Chỉ 2 phút thôi — bắt đầu bản mini nhé?"
```
Tối đa 2 notification/habit/ngày. Không bao giờ 3+.

---

### 34.13 Tổng Hợp Data Model Changes (§34)

| Field mới | Entity | Mục đích |
|-----------|--------|---------|
| `owner_timezone` | UserProfile | Timezone anchor — không đổi theo device |
| `day_reset_hour` | UserProfile | Custom "ngày bắt đầu" lúc mấy giờ |
| `logical_date` | HabitLog | "yyyy-MM-dd" theo owner_timezone |
| `idempotency_key` | HabitLog | Crash-safe dedup |
| `source` | HabitLog | offline/device/server — conflict resolution |
| `sync_status` | HabitLog | WAL: pending/committed/synced |
| `is_skipped` | HabitLog | Neutral skip day |
| `is_life_happens_paused` | HabitLog | Exclude khỏi miss count |
| `reflection_score` | HabitLog | 1–5 sao, optional |
| `consistency_score_30` | Habit | % trong 30 ngày — primary metric |
| `consecutive_miss_days` | Habit | Drives plant health state |
| `plant_health_state` | Habit | Enum: healthy/thirsty/wilting/dormant/hibernating/mastered/seasonal_rest |
| `life_happens_used_this_year` | Habit | Giới hạn 3 lần/năm |
| `life_happens_paused_until` | Habit | Null = không active |
| `skip_budget_remaining` | Habit | 3/tháng |
| `last_skip_budget_reset` | Habit | Ngày reset budget tháng |
| `is_seasonal` | Habit | Toggle seasonal mode |
| `active_months` | Habit | List<int> tháng active |
| `is_in_waitlist` | Habit | Onboarding hard limit |
| `lifetime_clean_days` | Habit | Anti-habit, không reset |
| `total_relapse_count` | Habit | Anti-habit tracking |
| `reminder_time_start` | Habit | Window start |
| `reminder_time_end` | Habit | Window end |
| `why_reason` | Habit | Journey-framed, không identity-fixed |

---

### 34.14 Phase Map — Khi nào triển khai

| Fix | Priority | Phase | Ghi chú |
|-----|----------|-------|---------|
| Timezone boundary | **P0** | MVP | Phải có trước launch |
| Offline-wins sync | **P0** | MVP | Cần Isar + sync infra |
| WAL crash-safe | **P0** | MVP | Nhẹ, dễ làm |
| Absence curve | **P0** | MVP | Cần notification infra |
| Consistency Score | **P1** | MVP | Thay streak là primary |
| Life Happens mode | **P1** | MVP | Cần UX + data model |
| Skip mechanic | **P1** | MVP | Đơn giản, giá trị cao |
| Fake check-in (reflection) | **P1** | MVP | Optional UX |
| Anti-habit relapse counter | **P2** | Phase 2 | Chỉ cho bad habits |
| Habit graduation | **P2** | Phase 2 | Cần 90 ngày data |
| Seasonal habits | **P2** | Phase 2 | UX + scheduling phức tạp |
| Onboarding hard limit | **P2** | MVP | Đơn giản, impact cao |
| Identity WHY reframe | **P2** | MVP | Chỉ là copy change |
| Notification window | **P2** | MVP | UX thay đổi nhỏ |
| Smart timing | **P3** | Phase 3 | Cần 14+ ngày data |

---

*Design spec hoàn thành: 14/05/2026*
