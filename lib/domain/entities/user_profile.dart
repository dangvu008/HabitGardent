import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String id,
    required String email,
    @Default('') String displayName,
    String? avatarUrl,
    @Default(0) int totalXp,
    @Default(1) int level,
    required DateTime createdAt,

    // ── Timezone & Day Reset (user-level defaults) ────────────────────────────
    /// IANA timezone string for the user (e.g. 'Asia/Ho_Chi_Minh').
    @Default('Asia/Ho_Chi_Minh') String ownerTimezone,
    /// Hour (0–23) at which the "day" resets. Default 0 = midnight.
    @Default(0) int dayResetHour,

    // ── Gamification ─────────────────────────────────────────────────────────
    /// Gardener rank title based on XP/level.
    @Default('Nguoi moi bat dau') String gardenerTitle,
    /// Overall consistency score across all habits (0–100).
    @Default(0) int consistencyScore,
    /// Number of shields remaining (protect streaks, resets weekly).
    @Default(1) int shieldsRemaining,
    /// Last date shields were refreshed (weekly reset).
    DateTime? lastShieldRefresh,

    // ── Life Happens (user-level tracking) ───────────────────────────────────
    /// Times "Life Happens" mode was activated this calendar year.
    @Default(0) int lifeHappensUsedThisYear,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}
