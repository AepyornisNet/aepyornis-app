import 'package:flutter_test/flutter_test.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_detail.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_map.dart';

void main() {
  group('RouteSegment AP & metadata', () {
    test('forces canEdit and canDelete to false for remote segments', () {
      final seg = RouteSegmentDetail.fromJson({
        'id': 88,
        'public_uuid': 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee',
        'name': 'Alpine Pass',
        'profile_name': 'Wanderer User',
        'profile_handle': '@trail@wanderer.example',
        'subcategory': 'gravel',
        'tags': ['alpine', 'scenic'],
        'estimated_duration': 5400,
        'visibility': 'public',
        'filename': 'pass.gpx',
        'total_distance': 24000,
        'min_elevation': 900,
        'max_elevation': 1850,
        'total_up': 950,
        'total_down': 120,
        'bidirectional': false,
        'circular': false,
        'is_remote': true,
        'remote_url': 'https://wanderer.example/trails/alpine-pass',
        'preview_image_url': '/api/v2/route-segments/88/preview?v=123',
        'match_count': 4,
        'like_count': 7,
        'replies_count': 2,
        'has_liked': true,
        'can_edit': true,
        'can_delete': true,
        'points': [
          {'lat': 47.0, 'lng': 11.0, 'elevation': 900.0, 'total_distance': 0.0},
          {
            'lat': 47.1,
            'lng': 11.1,
            'elevation': 1200.0,
            'total_distance': 5000.0
          },
        ],
      });

      expect(seg.isRemote, isTrue);
      expect(seg.canEdit, isFalse);
      expect(seg.canDelete, isFalse);
      expect(seg.subcategory, 'gravel');
      expect(seg.tags, ['alpine', 'scenic']);
      expect(seg.estimatedDuration, 5400);
      expect(seg.repliesCount, 2);
      expect(seg.previewImageUrl, '/api/v2/route-segments/88/preview?v=123');
      expect(seg.points.last.elevation, 1200.0);
      expect(seg.points.last.totalDistance, 5000.0);
    });

    test('RouteSegmentFilterParams serializes handle parameter', () {
      const params = RouteSegmentFilterParams(handle: '@alice@example.com');
      expect(params.hasActiveFilters, isTrue);
      expect(params.toQueryParameters(), {'handle': '@alice@example.com'});
    });
  });
}
