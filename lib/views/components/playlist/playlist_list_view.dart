import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/views/components/playlist/playlist_thumbnail_view.dart';

class PlaylistsListView extends ConsumerWidget {
  final Iterable<Playlist> playlists;

  const PlaylistsListView({super.key, required this.playlists});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      shrinkWrap: true,
      itemCount: playlists.length,
      itemBuilder: (context, index) {
        final playlist = playlists.elementAt(index);
        return Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 8),
          child: PlaylistThumbnailView(
            playlist: playlist,
            onTapped: () {
              context.push(
                '/playlist-details',
                extra: playlist,
              );
            },
          ),
        );
      },
    );
  }
}
