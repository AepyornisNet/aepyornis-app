class RouteSegmentPoint {
  const RouteSegmentPoint({
    required this.lat,
    required this.lng,
    this.elevation,
    this.totalDistance,
  });

  final double lat;
  final double lng;
  final double? elevation;
  final double? totalDistance;

  factory RouteSegmentPoint.fromJson(Map<String, dynamic> json) {
    return RouteSegmentPoint(
      lat: (json['lat'] as num?)?.toDouble() ?? 0,
      lng: (json['lng'] as num?)?.toDouble() ?? 0,
      elevation: (json['elevation'] as num?)?.toDouble(),
      totalDistance: (json['total_distance'] as num?)?.toDouble(),
    );
  }
}

class CourseRecordInfo {
  const CourseRecordInfo({
    required this.workoutId,
    required this.workoutName,
    required this.profileId,
    required this.profileName,
    required this.duration,
    required this.speed,
  });

  final int workoutId;
  final String workoutName;
  final int profileId;
  final String profileName;
  final double duration;
  final double speed;

  factory CourseRecordInfo.fromJson(Map<String, dynamic> json) {
    return CourseRecordInfo(
      workoutId: (json['workout_id'] as num?)?.toInt() ?? 0,
      workoutName: (json['workout_name'] as String?) ?? '',
      profileId: (json['profile_id'] as num?)?.toInt() ?? 0,
      profileName: (json['profile_name'] as String?) ?? '',
      duration: (json['duration'] as num?)?.toDouble() ?? 0,
      speed: (json['speed'] as num?)?.toDouble() ?? 0,
    );
  }
}

class RouteSegmentStats {
  const RouteSegmentStats({
    required this.totalEfforts,
    required this.uniqueAthletes,
    required this.avgDuration,
    required this.avgSpeed,
    this.courseRecord,
  });

  final int totalEfforts;
  final int uniqueAthletes;
  final double avgDuration;
  final double avgSpeed;
  final CourseRecordInfo? courseRecord;

  factory RouteSegmentStats.fromJson(Map<String, dynamic> json) {
    final cr = json['course_record'];
    return RouteSegmentStats(
      totalEfforts: (json['total_efforts'] as num?)?.toInt() ?? 0,
      uniqueAthletes: (json['unique_athletes'] as num?)?.toInt() ?? 0,
      avgDuration: (json['avg_duration'] as num?)?.toDouble() ?? 0,
      avgSpeed: (json['avg_speed'] as num?)?.toDouble() ?? 0,
      courseRecord:
          cr is Map<String, dynamic> ? CourseRecordInfo.fromJson(cr) : null,
    );
  }
}

class RouteSegmentMatch {
  const RouteSegmentMatch({
    required this.workoutId,
    required this.workoutName,
    required this.distance,
    required this.duration,
    required this.averageSpeed,
    this.id,
    this.workoutDate,
    this.profileName,
    this.userName,
    this.routeSegmentId,
    this.segmentName,
    this.segmentCategory,
    this.startIndex,
    this.endIndex,
  });

  final int? id;
  final int workoutId;
  final String workoutName;
  final String? workoutDate;
  final String? profileName;
  final String? userName;
  final double distance;
  final double duration;
  final double averageSpeed;
  final int? routeSegmentId;
  final String? segmentName;
  final String? segmentCategory;
  final int? startIndex;
  final int? endIndex;

  factory RouteSegmentMatch.fromJson(Map<String, dynamic> json) {
    final seg = json['route_segment'];
    final segMap = seg is Map<String, dynamic> ? seg : null;
    return RouteSegmentMatch(
      id: (json['id'] as num?)?.toInt(),
      workoutId: (json['workout_id'] as num?)?.toInt() ?? 0,
      workoutName: (json['workout_name'] as String?) ?? '',
      workoutDate: json['workout_date'] as String?,
      profileName: json['profile_name'] as String?,
      userName: json['user_name'] as String?,
      distance: (json['distance'] as num?)?.toDouble() ?? 0,
      duration: (json['duration'] as num?)?.toDouble() ?? 0,
      averageSpeed: (json['average_speed'] as num?)?.toDouble() ?? 0,
      routeSegmentId: (json['route_segment_id'] as num?)?.toInt() ??
          (segMap?['id'] as num?)?.toInt(),
      segmentName: segMap?['name'] as String?,
      segmentCategory: segMap?['category'] as String?,
      startIndex: (json['start_index'] as num?)?.toInt(),
      endIndex: (json['end_index'] as num?)?.toInt(),
    );
  }
}

class RouteSegmentDetail {
  const RouteSegmentDetail({
    required this.id,
    required this.name,
    required this.visibility,
    required this.filename,
    required this.totalDistance,
    required this.minElevation,
    required this.maxElevation,
    required this.totalUp,
    required this.totalDown,
    required this.bidirectional,
    required this.circular,
    required this.matchCount,
    required this.likeCount,
    required this.hasLiked,
    required this.canEdit,
    required this.canDelete,
    this.publicUuid,
    this.profileName,
    this.profileUsername,
    this.profileHandle,
    this.profileAvatarUrl,
    this.notes,
    this.category,
    this.subcategory,
    this.tags = const [],
    this.estimatedDuration = 0,
    this.description,
    this.difficulty,
    this.addressString,
    this.isRemote = false,
    this.remoteIri,
    this.remoteUrl,
    this.previewImageUrl,
    this.repliesCount = 0,
    this.points = const [],
    this.stats,
  });

  final int id;
  final String? publicUuid;
  final String name;
  final String? profileName;
  final String? profileUsername;
  final String? profileHandle;
  final String? profileAvatarUrl;
  final String? notes;
  final String? category;
  final String? subcategory;
  final List<String> tags;
  final double estimatedDuration;
  final String visibility;
  final String? description;
  final String? difficulty;
  final String? addressString;
  final String filename;
  final double totalDistance;
  final double minElevation;
  final double maxElevation;
  final double totalUp;
  final double totalDown;
  final bool bidirectional;
  final bool circular;
  final bool isRemote;
  final String? remoteIri;
  final String? remoteUrl;
  final String? previewImageUrl;
  final int matchCount;
  final int likeCount;
  final int repliesCount;
  final bool hasLiked;
  final bool canEdit;
  final bool canDelete;
  final List<RouteSegmentPoint> points;
  final RouteSegmentStats? stats;

  RouteSegmentDetail copyWith({
    int? likeCount,
    bool? hasLiked,
    int? repliesCount,
  }) {
    return RouteSegmentDetail(
      id: id,
      publicUuid: publicUuid,
      name: name,
      profileName: profileName,
      profileUsername: profileUsername,
      profileHandle: profileHandle,
      profileAvatarUrl: profileAvatarUrl,
      notes: notes,
      category: category,
      subcategory: subcategory,
      tags: tags,
      estimatedDuration: estimatedDuration,
      visibility: visibility,
      description: description,
      difficulty: difficulty,
      addressString: addressString,
      filename: filename,
      totalDistance: totalDistance,
      minElevation: minElevation,
      maxElevation: maxElevation,
      totalUp: totalUp,
      totalDown: totalDown,
      bidirectional: bidirectional,
      circular: circular,
      isRemote: isRemote,
      remoteIri: remoteIri,
      remoteUrl: remoteUrl,
      previewImageUrl: previewImageUrl,
      matchCount: matchCount,
      likeCount: likeCount ?? this.likeCount,
      repliesCount: repliesCount ?? this.repliesCount,
      hasLiked: hasLiked ?? this.hasLiked,
      canEdit: canEdit,
      canDelete: canDelete,
      points: points,
      stats: stats,
    );
  }

  factory RouteSegmentDetail.fromJson(Map<String, dynamic> json) {
    final rawPoints = json['points'];
    final points = rawPoints is List
        ? rawPoints
            .whereType<Map<String, dynamic>>()
            .map(RouteSegmentPoint.fromJson)
            .toList()
        : const <RouteSegmentPoint>[];
    final rawStats = json['stats'];
    final rawTags = json['tags'];
    final tags = rawTags is List
        ? rawTags
            .map((e) => e?.toString().trim() ?? '')
            .where((s) => s.isNotEmpty)
            .toList()
        : const <String>[];
    final isRemote = json['is_remote'] == true;

    return RouteSegmentDetail(
      id: (json['id'] as num?)?.toInt() ?? 0,
      publicUuid: json['public_uuid'] as String?,
      name: (json['name'] as String?) ?? '',
      profileName: json['profile_name'] as String?,
      profileUsername: json['profile_username'] as String?,
      profileHandle: json['profile_handle'] as String?,
      profileAvatarUrl: json['profile_avatar_url'] as String?,
      notes: json['notes'] as String?,
      category: json['category'] as String?,
      subcategory: json['subcategory'] as String?,
      tags: tags,
      estimatedDuration: (json['estimated_duration'] as num?)?.toDouble() ?? 0,
      visibility: (json['visibility'] as String?) ?? '',
      description: json['description'] as String?,
      difficulty: json['difficulty'] as String?,
      addressString: json['address_string'] as String?,
      filename: (json['filename'] as String?) ?? '',
      totalDistance: (json['total_distance'] as num?)?.toDouble() ?? 0,
      minElevation: (json['min_elevation'] as num?)?.toDouble() ?? 0,
      maxElevation: (json['max_elevation'] as num?)?.toDouble() ?? 0,
      totalUp: (json['total_up'] as num?)?.toDouble() ?? 0,
      totalDown: (json['total_down'] as num?)?.toDouble() ?? 0,
      bidirectional: json['bidirectional'] == true,
      circular: json['circular'] == true,
      isRemote: isRemote,
      remoteIri: json['remote_iri'] as String?,
      remoteUrl: json['remote_url'] as String?,
      previewImageUrl: json['preview_image_url'] as String?,
      matchCount: (json['match_count'] as num?)?.toInt() ?? 0,
      likeCount: (json['like_count'] as num?)?.toInt() ?? 0,
      repliesCount:
          ((json['replies_count'] ?? json['reply_count']) as num?)?.toInt() ??
              0,
      hasLiked: json['has_liked'] == true,
      canEdit: !isRemote && json['can_edit'] == true,
      canDelete: !isRemote && json['can_delete'] == true,
      points: points,
      stats: rawStats is Map<String, dynamic>
          ? RouteSegmentStats.fromJson(rawStats)
          : null,
    );
  }
}
