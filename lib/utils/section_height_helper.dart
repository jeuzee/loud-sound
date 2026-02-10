import 'package:loud_sound/views/constants/section_type.dart';

double sectionHeightFor(int itemCount, SectionLayout layout) {
  const itemHeight = 100.0;
  if (itemCount == 0) return itemHeight;
  final maxItems = switch (layout) {
    SectionLayout.overview => 3,
    SectionLayout.albumDetails => 5,
    SectionLayout.playlistDetails => 5,
    SectionLayout.addToPlaylistView => 6.7,
    SectionLayout.yourLikes => 5.6,
    SectionLayout.yourTracks => 6.6,
    SectionLayout.likedAndYourAlbums => 6.6,
    SectionLayout.likedAndYourPlaylists => 6.6,
  };

  final visibleItems = itemCount.clamp(0, maxItems);
  return visibleItems * itemHeight;
}
