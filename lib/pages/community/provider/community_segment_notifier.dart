import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'community_segment_notifier.g.dart';

// which part of the Community tab is shown , kept while switching tabs
enum CommunitySegment { lostFound, adoption }

@Riverpod(keepAlive: true)
class CommunitySegmentNotifier extends _$CommunitySegmentNotifier {
  @override
  CommunitySegment build() => CommunitySegment.lostFound;

  void set(CommunitySegment segment) => state = segment;
}
