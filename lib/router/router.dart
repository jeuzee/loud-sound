import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/views/add_album/add_album.dart';
import 'package:loud_sound/views/add_album/add_track_to_album.dart';
import 'package:loud_sound/views/add_new_track/add_new_track.dart';
import 'package:loud_sound/views/add_to_playlist/add_to_playlist.dart';
import 'package:loud_sound/views/album_details/album_details_view.dart';
import 'package:loud_sound/views/auth_view.dart';
import 'package:loud_sound/views/playlist_details/playlist_details_view.dart';
import 'package:loud_sound/views/tabs/library/liked_albums_view.dart';
import 'package:loud_sound/views/tabs/library/liked_playlists_view.dart';
import 'package:loud_sound/views/tabs/library/your_albums_view.dart';
import 'package:loud_sound/views/tabs/library/your_likes_view.dart';
import 'package:loud_sound/views/tabs/library/your_playlists_view.dart';
import 'package:loud_sound/views/tabs/library/your_tracks_view.dart';
import 'package:loud_sound/views/track_details/track_details_view.dart';

/// The route configuration
final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const AuthView();
      },
    ),
    GoRoute(
      path: '/add-new-track',
      builder: (BuildContext context, GoRouterState state) {
        final fileToAdd = state.extra as File;
        return AddNewTrackView(fileToAdd: fileToAdd);
      },
    ),
    GoRoute(
      path: '/add-album',
      builder: (BuildContext context, GoRouterState state) {
        return AddAlbumView();
      },
    ),
    GoRoute(
      path: '/add-track-to-album',
      builder: (BuildContext context, GoRouterState state) {
        final fileToAdd = state.extra as File;
        return AddTrackToAlbumView(fileToAdd: fileToAdd);
      },
    ),
    GoRoute(
      path: '/album-details',
      builder: (BuildContext context, GoRouterState state) {
        final album = state.extra as Album;
        return AlbumDetailsView(album: album);
      },
    ),
    GoRoute(
      path: '/add-to-playlist',
      builder: (BuildContext context, GoRouterState state) {
        final track = state.extra as Track;
        return AddToPlaylistView(track: track);
      },
    ),
    GoRoute(
      path: '/playlist-details',
      builder: (BuildContext context, GoRouterState state) {
        final playlist = state.extra as Playlist;
        return PlaylistDetailsView(playlist: playlist);
      },
    ),
    GoRoute(
      path: '/track-details',
      builder: (BuildContext context, GoRouterState state) {
        final track = state.extra as Track;
        return TrackDetailsView(track: track);
      },
    ),
    GoRoute(
      path: '/your-likes',
      builder: (BuildContext context, GoRouterState state) {
        return YourLikesView();
      },
    ),
    GoRoute(
      path: '/liked-albums',
      builder: (BuildContext context, GoRouterState state) {
        return LikedAlbumsView();
      },
    ),
    GoRoute(
      path: '/liked-playlists',
      builder: (BuildContext context, GoRouterState state) {
        return LikedPlaylistsView();
      },
    ),
    GoRoute(
      path: '/your-tracks',
      builder: (BuildContext context, GoRouterState state) {
        return YourTracksView();
      },
    ),
    GoRoute(
      path: '/your-albums',
      builder: (BuildContext context, GoRouterState state) {
        return YourAlbumsView();
      },
    ),
    GoRoute(
      path: '/your-playlists',
      builder: (BuildContext context, GoRouterState state) {
        return YourPlaylistsView();
      },
    ),
  ],
);
