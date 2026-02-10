import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/views/constants/strings.dart';

class LibraryView extends ConsumerWidget {
  const LibraryView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          minTileHeight: 50,
          onTap: () {
            context.push('/your-likes');
          },
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: theme.brightness == Brightness.dark
                ? Colors.white
                : Colors.black,
            size: 24,
          ),
          title: Text(
            textAlign: TextAlign.start,
            Strings.yourLikes,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: theme.brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ),

        ListTile(
          minTileHeight: 50,
          onTap: () {
            context.push('/liked-playlists');
          },
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: theme.brightness == Brightness.dark
                ? Colors.white
                : Colors.black,
            size: 24,
          ),
          title: Text(
            textAlign: TextAlign.start,
            Strings.playlists,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: theme.brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ),

        ListTile(
          minTileHeight: 50,
          onTap: () {
            context.push('/liked-albums');
          },
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: theme.brightness == Brightness.dark
                ? Colors.white
                : Colors.black,
            size: 24,
          ),
          title: Text(
            textAlign: TextAlign.start,
            Strings.albums,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: theme.brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ),

        ListTile(
          minTileHeight: 50,
          onTap: () {
            context.push('/your-tracks');
          },
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: theme.brightness == Brightness.dark
                ? Colors.white
                : Colors.black,
            size: 24,
          ),
          title: Text(
            textAlign: TextAlign.start,
            Strings.yourTracks,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: theme.brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ),

        ListTile(
          minTileHeight: 50,
          onTap: () {
            context.push('/your-albums');
          },
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: theme.brightness == Brightness.dark
                ? Colors.white
                : Colors.black,
            size: 24,
          ),
          title: Text(
            textAlign: TextAlign.start,
            Strings.yourAlbums,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: theme.brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ),

        ListTile(
          minTileHeight: 50,
          onTap: () {
            context.push('/your-playlists');
          },
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: theme.brightness == Brightness.dark
                ? Colors.white
                : Colors.black,
            size: 24,
          ),
          title: Text(
            textAlign: TextAlign.start,
            Strings.yourPlaylists,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: theme.brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}
