import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:loud_sound/views/components/album/album_thumbnail.dart';

class AlbumsListView extends ConsumerWidget {
  final Iterable<Album> albums;

  const AlbumsListView({super.key, required this.albums});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      shrinkWrap: true,
      itemCount: albums.length,
      itemBuilder: (context, index) {
        final album = albums.elementAt(index);
        return Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 8),
          child: AlbumThumbnailView(
            album: album,
            onTapped: () {
              context.push(
                '/album-details',
                extra: album,
              );
            },
          ),
        );
      },
    );
  }
}
