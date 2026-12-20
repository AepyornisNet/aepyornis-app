import 'package:aepyornis_app/domain/models/user_summary/user_summary.dart';

class FollowingEntry {
  const FollowingEntry({
    required this.id,
    required this.state,
    required this.approved,
    this.approvedAt,
    this.createdAt = '',
    this.profile,
  });

  final int id;
  final String state; // 'pending' | 'approved' | 'rejected'
  final bool approved;
  final String? approvedAt;
  final String createdAt;
  final UserSummary? profile;

  bool get isPending => !approved && state == 'pending';

  factory FollowingEntry.fromJson(Map<String, dynamic> json) {
    final rawProfile = json['profile'];
    return FollowingEntry(
      id: (json['id'] as num?)?.toInt() ?? 0,
      state: (json['state'] as String?) ?? '',
      approved: json['approved'] == true,
      approvedAt: json['approved_at'] as String?,
      createdAt: (json['created_at'] as String?) ?? '',
      profile: rawProfile is Map<String, dynamic>
          ? UserSummary.fromJson(rawProfile)
          : null,
    );
  }
}
