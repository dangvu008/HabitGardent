# Habit Garden — Simple V1 Game Design

> Cap nhat: 18/05/2026  
> Muc tieu: giup nguoi dung hinh thanh thoi quen tot va loai bo thoi quen xau.  
> Nguyen tac: don gian, truc quan, recovery-first.

---

## 1. Cau Dinh Nghia San Pham

**Habit Garden la mot khu vuon nho noi thoi quen tot va thoi quen xau cung ton tai vat ly: cham cay tot lam sau xau yeu di, va khong gi la vinh vien.**

Day la hat nhan cua V1. Moi thu khac chi duoc them neu lam cau nay ro hon.

---

## 2. Insight Can Giu

### Lop 1 — Vuon / cay / sau

Metaphor nay khong doc nhat. Forest, Plant Nanny, Finch deu dung visual sinh vat/cay/cong trinh song. Khong sao. Metaphor khong can doc nhat, no can dung va de hieu.

### Lop 2 — Recovery-first

Phan co gia tri that:

- Cay khong chet vinh vien.
- Thoi quen tot co the yeu di neu bo be.
- Quay lai cham soc thi cay hoi phuc.
- Relapse khong phai that bai, ma la mot phan cua qua trinh.

Day la diem khac voi habit app dung streak thuan: streak gay = user thay minh mat het.

### Lop 3 — Bad habit la sau trong cung khu vuon

Day la insight chinh:

- Bad habit khong nam o mot man hinh rieng.
- No chiem khong gian vat ly trong cung khu vuon.
- Cay tot o gan sau co the lam sau yeu di.
- Hinh anh nay day ngam nguyen tac: thoi quen tot thay the thoi quen xau.

---

## 3. V1 Chi Co 5 Mechanic

### Mechanic 1 — Mot Vuon, Toi Da 5 O

V1 chi co mot man hinh garden.

- Toi da 5 o dang hien thi.
- Moi o la 1 habit: cay tot hoac vung/sau xau.
- Vuon phai nhin yen, khong phai dashboard.

Ly do gioi han:

- 3-5 item la muc user co the nhin trong 2 giay va hieu.
- 7+ item bat dau tao cam giac viec nha.
- 12+ item bien app thanh bang quan ly.

Neu user co nhieu hon 5 habits, V1 chi uu tien hien:

1. Habit den gio hom nay.
2. Cay dang can cuu.
3. Sau dang co.
4. Habit duoc user pin.

### Mechanic 2 — Good Habit La Cay, 3 Trang Thai

Moi good habit la mot cay.

| Trang thai | Y nghia | Visual |
|-----------|---------|--------|
| Khoe | dang duoc cham on dinh | la xanh, chuyen dong nhe |
| Yeu | gan day bi bo lo | la nhat mau, dat hoi kho |
| Can cuu | bo be nhieu lan | cay cui xuong, canh bao nhe |

Khong co trang thai chet. Trang thai te nhat la "can cuu".

Tinh trang thai theo cac lan habit den han gan day, khong theo 7 ngay tuyet doi cho moi habit.

Quy tac de xuat:

- Daily habit: nhin 7 ngay gan nhat.
- Weekly/custom habit: nhin 7 lan den han gan nhat.
- Miss 0-2 lan: `khoe`.
- Miss 3-4 lan: `yeu`.
- Miss 5+ lan: `can cuu`.

Khi user hoan thanh habit:

- Cay hoi phuc 1 muc neu dang yeu/can cuu.
- Neu da khoe, cay co animation xanh hon.

### Mechanic 3 — Bad Habit La Vung Nguy Co, Sau Xuat Hien Sau Slip

Khi user them bad habit, **khong tao sau ngay**.

Ban dau no la mot "vung nguy co": mot o dat trong, co dau hieu nho. Sau chi xuat hien khi user chon "Hom nay toi da truot".

Ly do:

- Them bad habit da la hanh dong tot.
- Tao sau ngay co the lam user nan.
- Sau xuat hien sau slip dau tien thuong cho su thanh that.

Bad habit co 3 action:

| Action | Y nghia | Ket qua |
|--------|---------|---------|
| Dang bi cam do | user nhan dien trigger | hien WHY + goi y thay the |
| Da vuot qua | user resist | sau yeu di hoac vung nguy co sach hon |
| Hom nay truot | user slip | sau xuat hien hoac manh len nhe |

### Mechanic 4 — Sau Co 3 Trang Thai

| Trang thai | Y nghia | Visual |
|-----------|---------|--------|
| Moi co | slip dau tien hoac sau quay lai | sau nho |
| Dang lan | slip lap lai | sau ro hon, dat xau hon |
| Sap het | resist du 3 ngay | sau mo di, sap bien mat |

Quy tac de xuat:

- Slip lan dau: sau `moi co`.
- Slip tiep gan nhau: sau `dang lan`.
- Resist 3 ngay lien tiep: sau `sap het`.
- Resist 7 ngay lien tiep: sau bien mat.
- Sau da bien mat co the quay lai neu slip, nhung quay lai o muc `moi co`, khong phai reset hinh phat nang.

Khong can egg mechanic, immunity tier, boss health, XP, multiplier trong V1.

### Mechanic 5 — Cross-effect Canh Ben

Day la mechanic duy nhat user can hoc.

Neu sau nam o o so `N`:

- Cay o `N-1` va `N+1` bi anh huong visual nhe.
- La hoi vang, khong bi pha huy.
- Neu user hoan thanh 2 cay canh sau trong cung ngay, sau yeu di 1 muc.

Y nghia:

> Thoi quen tot gan voi boi canh cua thoi quen xau co the day thoi quen xau lui di.

Vi du:

- Sau: "luot mang dem".
- Cay canh: "doc sach 10 phut", "di ngu truoc 23:00".
- Hoan thanh ca hai cay trong ngay lam sau yeu di.

---

## 4. Mot Reminder Moi Ngay

V1 chi gui 1 nhac nho moi ngay, vao gio user chon.

No khong noi "ban sap mat streak". No noi vung can chu y nhat cua vuon.

Vi du:

- "Hom nay cay Doc sach dang khat. Tuoi 10 phut truoc 22:00."
- "Sau Luot mang dang lan. Hoan thanh Doc sach va Ngu som de lam no yeu di."
- "Vuon dang on. Chi can giu nhip hom nay."
- "Cay Uong nuoc can cuu. Lam mot lan nho la du de hoi phuc."

Chon noi dung reminder theo thu tu uu tien:

1. Sau dang lan.
2. Cay can cuu.
3. Habit sap het khung gio.
4. Habit duoc user pin.
5. Neu moi thu on: mot cau duy tri nhe.

---

## 5. Trang Thai Tong The Cua Vuon

Vuon sinh dong nhung khong phuc tap.

Chi can 3 mood:

| Mood | Khi nao | Visual |
|------|---------|--------|
| Sang | phan lon habit on, khong co sau dang lan | anh sang am, cay chuyen dong |
| Trung tinh | co viec can lam nhung chua nghiem trong | anh sang binh thuong |
| Am u | co cay can cuu hoac sau dang lan | dat kho hon, it chuyen dong |

Khong can vitality number, momentum number, weather system rieng trong V1.

---

## 6. Luong Su Dung Chinh

### Good Habit

```text
User mo app
-> thay cay dang can tuoi
-> bam cay
-> thay viec can lam va khung gio
-> hoan thanh
-> cay hoi phuc/nghiêng len/xanh hon
```

### Bad Habit

```text
User mo app
-> thay vung nguy co hoac sau
-> bam sau
-> chon:
   - Dang bi cam do
   - Da vuot qua
   - Hom nay truot
-> vuon cap nhat ngay
```

### Cross-effect

```text
Sau o giua hai cay
-> user hoan thanh hai cay canh sau
-> sau yeu di 1 muc
-> app noi: "Hai cay canh da day sau lui di."
```

---

## 7. Onboarding V1

Khong hoi 20 cau.

Luon bat dau bang 2 buoc:

1. Them 1 good habit quan trong nhat.
2. Tuy chon them 1 bad habit muon giam.

Sau do tao vuon:

- Good habit dau tien tao cay starter.
- Bad habit dau tien tao vung nguy co, chua tao sau.
- User co the them toi da 5 o trong V1.

Copy de xuat:

> "Chon mot thoi quen ban muon vun dap truoc. Vuon se bat dau tu day."

> "Neu co mot thoi quen xau ban muon giam, hay dat no thanh vung nguy co. Sau chi xuat hien khi ban ghi nhan mot lan truot."

---

## 8. Data Model V1

### Habit

Them it nhat co the vao entity hien tai.

```dart
enum GardenSlotType { plant, risk }

enum PlantCareState { healthy, weak, rescue }

enum PestState { none, newPest, spreading, fading }
```

Field de xuat:

```dart
@Default(0) int gardenSlotIndex,        // 0-4
@Default(PlantCareState.healthy) PlantCareState plantCareState,
@Default(PestState.none) PestState pestState,
@Default(0) int consecutiveResistDays,  // cho bad habit
DateTime? firstSlipAt,
DateTime? lastSlipAt,
```

Khong them role 6 loai, resource economy, XP, rarity, archetype trong V1.

### HabitLog

Can phan biet log cho bad habit.

```dart
enum HabitLogAction {
  completedGoodHabit,
  temptedBadHabit,
  resistedBadHabit,
  slippedBadHabit,
}
```

Field de xuat:

```dart
@Default(HabitLogAction.completedGoodHabit) HabitLogAction action,
```

Ly do: `completedCount` hien tai hop voi good habit, nhung khong dien ta ro "resisted" va "slipped".

---

## 9. UI V1

### Garden Screen

Man hinh chinh can tra loi 3 cau:

1. Vuon dang the nao?
2. O nao can chu y nhat?
3. Toi can lam gi tiep theo?

Thanh phan:

- Garden scene 5 o.
- 1 focus card: "Hom nay vuon can..."
- Bottom action sheet khi tap vao cay/sau.

Khong can tab rieng cho `Water`, `Light`, `Rest`, `Vitality` trong V1.

### Habit Detail Sheet

Good habit:

```text
Cay: Doc sach
Trang thai: Yeu
Viec can lam: Doc 10 phut truoc 22:00
Nut: Da tuoi cay
```

Bad habit:

```text
Sau: Luot mang dem
Trang thai: Dang lan
Hom nay ban the nao?
[Dang bi cam do] [Da vuot qua] [Hom nay truot]
```

---

## 10. Khong Lam Trong V1

Nhung thu nay bi loai khoi V1:

- XP.
- Level.
- Loot drop.
- Rare species collection.
- 6 habit roles.
- Garden archetypes.
- Weekly challenge.
- Boss challenge.
- Egg mechanic.
- Immunity tier.
- Resource economy: water/light/fertilizer.
- Momentum 14-day weighted number.
- Weather system phuc tap.
- 30+ plant species.
- Social/buddy/leaderboard.

Chi duoc dua lai neu co evidence rang V1 qua nhat sau khi test user.

---

## 11. Cau Hoi Can Test Bang Giay

Truoc khi code, test 4 cau:

1. Vuon 3 o, 5 o, 7 o: cai nao nhin yen nhat trong 2 giay?
2. User co hieu bad habit la "vung nguy co" truoc khi co slip khong?
3. User co hieu cay canh sau lam sau yeu di khong?
4. 3 trang thai cay/sau co du de nhan biet khong?

Test toi thieu voi 5 nguoi.

Ket qua can ghi lai:

- Ho noi gi sau 2 giay nhin man hinh?
- Ho co biet nen bam vao dau khong?
- Ho co thay bi phan xet khi co sau khong?
- Ho co muon quay lai ngay mai khong?

---

## 12. Definition Of Done Cho V1

V1 duoc coi la dung huong neu:

- User hieu trong 2 giay: cay nao tot, cay nao can cuu, sau nao nguy hiem.
- User biet viec tiep theo ma khong can doc tutorial.
- User khong bi mat progress vinh vien khi miss/slip.
- User thay good habit co the day bad habit lui di.
- App giup nho dung luc bang 1 reminder co y nghia, khong spam.

---

## 13. Tom Tat

V1 khong phai mot RPG habit.

V1 la mot khu vuon nho:

- Cay tot can cham.
- Sau xau can day lui.
- Cay gan sau co the lam sau yeu di.
- Moi thu co the hoi phuc.
- Moi ngay chi can biet mot viec quan trong nhat.

Neu V1 nay khong tao du cam giac, luc do moi them depth. Khong them depth truoc khi core loop duoc test.
