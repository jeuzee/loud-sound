import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/track_playing/models/play_button_state.dart';
import 'package:loud_sound/state/track_playing/providers/track_playing_provider.dart';
import 'package:loud_sound/typedef/playlist_id.dart';
import 'package:loud_sound/typedef/track_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'increment_streams_count_provider.g.dart';

@riverpod
class IncrementStreamsCount extends _$IncrementStreamsCount {
  Timer? _timer;
  bool _hasStarted = false;
  String? _currentTrackId;

  @override
  void build() {
    ref.listen(trackPlayingProvider, (prev, next) {
      final trackId = next.currentTrack;
      final playlistId = next.playlistId;

      if (_currentTrackId != trackId) {
        _reset();
        _currentTrackId = trackId;
      }

      if (trackId == null) return;

      final prevState = prev?.playButtonState;
      final nextState = next.playButtonState;

      if (!_hasStarted &&
          nextState == PlayButtonState.playing &&
          prevState != PlayButtonState.playing) {
        _startTimer(trackId, playlistId);
        _hasStarted = true;
      }

      if (nextState == PlayButtonState.paused) {
        _cancelTimer();
      }
    });

    ref.onDispose(() {
      _reset();
    });
    ref.keepAlive();
  }

  void _startTimer(TrackId trackId, PlaylistId? playlistId) {
    if (_timer != null) return;

    _timer = Timer(const Duration(seconds: 10), () async {
      try {
        await FirebaseFirestore.instance
            .collection(FirebaseCollectionName.tracks)
            .doc(trackId)
            .update({FirebaseFieldName.streams: FieldValue.increment(1)});

        if (playlistId != null) {
          await FirebaseFirestore.instance
              .collection(FirebaseCollectionName.playlists)
              .doc(playlistId)
              .collection(FirebaseCollectionName.playlistTracks)
              .doc(trackId)
              .update({FirebaseFieldName.streams: FieldValue.increment(1)});
        }

      } catch (e) {
        debugPrint('Error incrementing streams count: $e');
      } finally {
        _timer = null;
      }
    });
  }

  void _reset() {
    _cancelTimer();
    _currentTrackId = null;
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
    _hasStarted = false;
  }
}
