import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/playlists/providers/selected_playlists_provider.dart';
import 'package:loud_sound/views/add_to_playlist/add_to_playlist_playlist_thumbnail_view.dart';
import 'package:loud_sound/views/constants/strings.dart';

class AddToPlaylistPlaylistsListView extends ConsumerWidget {
  final Iterable<Playlist> playlists;

  const AddToPlaylistPlaylistsListView({super.key, required this.playlists});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    if (playlists.isEmpty) {
      return ListView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        itemCount: 1,
        itemBuilder: (context, index) {
          return Center(
            child: Text(Strings.youDontHaveAnyPlaylists, style: TextStyle(fontSize: 22, color: Colors.black),)
          );
        },
      );
    }
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: playlists.length,
      itemBuilder: (context, index) {
        final playlist = playlists.elementAt(index);
        final selectedPlaylists = ref.watch(selectedPlaylistsProvider);

        final isAdded = selectedPlaylists.contains(playlist.playlistId);

        return Padding(
          padding: EdgeInsets.zero,
          child: ListTile(
            onTap: () {
              ref.read(selectedPlaylistsProvider.notifier).toggle(playlist.playlistId);
            },
            title: AddToPlaylistPlaylistThumbnailView(
              playlist: playlist,
              added: isAdded,
            ),
          ),
        );
      },
    );
  }
}
