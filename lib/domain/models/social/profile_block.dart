import 'package:aepyornis_app/domain/models/user_summary/user_summary.dart';

class ProfileBlock {
  const ProfileBlock({
    required this.id,
    required this.blockedProfileId,
    required this.blockType,
    this.createdAt = '',
    this.profile,
  });

  final int id;
  final int blockedProfileId;
  final String blockType; // 'block' | 'mute'
  final String createdAt;
  final UserSummary? profile;

  bool get isBlock => blockType == 'block';
  bool get isMute => blockType == 'mute';

  factory ProfileBlock.fromJson(Map<String, dynamic> json) {
    final rawProfile = json['profile'];
    return ProfileBlock(
      id: (json['id'] as num?)?.toInt() ?? 0,
      blockedProfileId: (json['blocked_profile_id'] as num?)?.toInt() ?? 0,
      blockType: (json['block_type'] as String?) ?? 'block',
      createdAt: (json['created_at'] as String?) ?? '',
      profile: rawProfile is Map<String, dynamic>
          ? UserSummary.fromJson(rawProfile)
          : null,
    );
  }
}
