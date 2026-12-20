class ActivityPubProfileSummary {
  const ActivityPubProfileSummary({
    required this.id,
    required this.username,
    required this.name,
    required this.handle,
    required this.actorUrl,
    this.actorIri,
    this.remoteUrl,
    this.bio = '',
    this.iconUrl = '',
    this.isExternal = false,
    this.isOwn = false,
    this.isFollowing = false,
    this.followStatus = 'none',
    this.isBlocked = false,
    this.isMuted = false,
    this.manuallyApprovesFollowers = false,
    this.postsCount = 0,
    this.followersCount = 0,
    this.followingCount = 0,
    this.memberSince,
  });

  final int id;
  final String username;
  final String name;
  final String handle;
  final String actorUrl;
  final String? actorIri;
  final String? remoteUrl;
  final String bio;
  final String iconUrl;
  final bool isExternal;
  final bool isOwn;
  final bool isFollowing;
  final String followStatus; // 'none' | 'pending' | 'approved'
  final bool isBlocked;
  final bool isMuted;
  final bool manuallyApprovesFollowers;
  final int postsCount;
  final int followersCount;
  final int followingCount;
  final String? memberSince;

  String get displayName => name.trim().isNotEmpty ? name.trim() : username;

  bool get isPendingFollow => followStatus == 'pending';
  bool get isApprovedFollow =>
      followStatus == 'approved' || (followStatus == 'none' && isFollowing);

  ActivityPubProfileSummary copyWith({
    bool? isFollowing,
    String? followStatus,
    bool? isBlocked,
    bool? isMuted,
    int? followersCount,
  }) {
    return ActivityPubProfileSummary(
      id: id,
      username: username,
      name: name,
      handle: handle,
      actorUrl: actorUrl,
      actorIri: actorIri,
      remoteUrl: remoteUrl,
      bio: bio,
      iconUrl: iconUrl,
      isExternal: isExternal,
      isOwn: isOwn,
      isFollowing: isFollowing ?? this.isFollowing,
      followStatus: followStatus ?? this.followStatus,
      isBlocked: isBlocked ?? this.isBlocked,
      isMuted: isMuted ?? this.isMuted,
      manuallyApprovesFollowers: manuallyApprovesFollowers,
      postsCount: postsCount,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount,
      memberSince: memberSince,
    );
  }

  factory ActivityPubProfileSummary.fromJson(Map<String, dynamic> json) {
    final isFollowing = json['is_following'] == true;
    final rawStatus = (json['follow_status'] as String?)?.trim() ?? '';
    final followStatus =
        rawStatus.isNotEmpty ? rawStatus : (isFollowing ? 'approved' : 'none');

    return ActivityPubProfileSummary(
      id: (json['id'] as num?)?.toInt() ?? 0,
      username: (json['username'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      handle: (json['handle'] as String?) ?? '',
      actorUrl: (json['actor_url'] as String?) ?? '',
      actorIri: json['actor_iri'] as String?,
      remoteUrl: json['remote_url'] as String?,
      bio: (json['bio'] as String?) ?? '',
      iconUrl: (json['icon_url'] as String?) ?? '',
      isExternal: json['is_external'] == true,
      isOwn: json['is_own'] == true,
      isFollowing: isFollowing,
      followStatus: followStatus,
      isBlocked: json['is_blocked'] == true,
      isMuted: json['is_muted'] == true,
      manuallyApprovesFollowers: json['manually_approves_followers'] == true,
      postsCount: (json['posts_count'] as num?)?.toInt() ?? 0,
      followersCount: (json['followers_count'] as num?)?.toInt() ?? 0,
      followingCount: (json['following_count'] as num?)?.toInt() ?? 0,
      memberSince: json['member_since'] as String?,
    );
  }
}
