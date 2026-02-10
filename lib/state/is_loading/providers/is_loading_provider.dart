import 'package:loud_sound/state/albums/providers/delete_album_provider.dart';
import 'package:loud_sound/state/auth/providers/authentication_provider.dart';
import 'package:loud_sound/state/comments/providers/delete_comment_provider.dart';
import 'package:loud_sound/state/likes/providers/like_dislike_album_provider.dart';
import 'package:loud_sound/state/likes/providers/like_dislike_playlist_provider.dart';
import 'package:loud_sound/state/likes/providers/like_dislike_track_provider.dart';
import 'package:loud_sound/state/playlists/providers/add_track_to_playlist_provider.dart';
import 'package:loud_sound/state/playlists/providers/delete_playlist_provider.dart';
import 'package:loud_sound/state/playlists/providers/remove_track_from_playlist_provider.dart';
import 'package:loud_sound/state/track_upload/providers/album_upload_provider.dart';
import 'package:loud_sound/state/track_upload/providers/image_upload_provider.dart';
import 'package:loud_sound/state/track_upload/providers/playlist_upload_provider.dart';
import 'package:loud_sound/state/track_upload/providers/track_upload_provider.dart';
import 'package:loud_sound/state/tracks/providers/delete_track_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'is_loading_provider.g.dart';

@riverpod
bool isLoading(Ref ref) {
  final authProvider = ref.watch(authenticationProvider);
  final isImageUploading = ref.watch(imageUploadProvider);
  final isTrackUploading = ref.watch(trackUploadProvider);
  final isAlbumUploading = ref.watch(albumUploadProvider);
  final isPlaylistUploading = ref.watch(playlistUploadProvider);
  final isTrackUploadingToPlaylist = ref.watch(addTrackToPlaylistProvider);
  final isTrackRemovingFromPlaylist = ref.watch(
    removeTrackFromPlaylistProvider,
  );
  final isTrackLikedDisliked = ref.watch(
    likeDislikeTrackProvider,
  ); // not sure about this aga idk kuidas teistmoodi teha
  final isAlbumLikedDisliked = ref.watch(likeDislikeAlbumProvider);
  final isPlaylistLikedDisliked = ref.watch(likeDislikePlaylistProvider);
  final isDeletingComment = ref.watch(deleteCommentProvider);
  final isDeletingTrack = ref.watch(deleteTrackProvider);
  final isDeletingAlbum = ref.watch(deleteAlbumProvider);
  final isDeletingPlaylist = ref.watch(deletePlaylistProvider);

  return authProvider.isLoading ||
      isImageUploading ||
      isTrackUploading ||
      isAlbumUploading ||
      isPlaylistUploading ||
      isTrackUploadingToPlaylist ||
      isTrackRemovingFromPlaylist ||
      isTrackLikedDisliked ||
      isAlbumLikedDisliked ||
      isPlaylistLikedDisliked ||
      isDeletingComment ||
      isDeletingTrack ||
      isDeletingAlbum ||
      isDeletingPlaylist;
}
