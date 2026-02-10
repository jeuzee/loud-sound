import 'dart:async';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:loud_sound/state/track_playing/models/play_button_state.dart';
import 'package:loud_sound/state/track_playing/models/repeat_button_state.dart';
import 'package:loud_sound/state/track_playing/models/track_playing_state.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'track_playing_provider.g.dart';

@riverpod
class TrackPlaying extends _$TrackPlaying {
  late final AudioPlayer _player;
  Duration? _lastPosition;
  Duration? _lastBuffered;
  Duration? _lastDuration;

  @override
  TrackPlayingState build() {
    _player = AudioPlayer();

    _init();

    ref.onDispose(_player.dispose);

    return TrackPlayingState.initial();
  }

  void play() {
    state = state.copyWith(playButtonState: PlayButtonState.playing);
    _player.play();
  }

  void pause() {
    state = state.copyWith(playButtonState: PlayButtonState.paused);
    _player.pause();
  }

  void setLoading() {
    state = state.copyWith(playButtonState: PlayButtonState.loading);
  }

  void _init() {
    _listenToPlayerState();
    _listenToPosition();
    _listenToBufferedPosition();
    _listenToDuration();
    _listenToSequenceState();
  }

  Future<void> setPlayerPlaylist(List<Track> tracks) async {
    if (tracks.isEmpty) return;
    try {
      setLoading();
      final playlist = tracks
          .map((t) => AudioSource.uri(Uri.parse(t.fileUrl), tag: t))
          .toList();

      await _player.setAudioSources(playlist);

      state = state.copyWith(
        playlist: tracks,
        currentTrack: tracks.first.trackId,
        albumId: tracks.first.albumId,
        playlistId: tracks.first.playlistId,
      );
      play();
    } catch (e) {
      debugPrint("Error setting and playing playlist: $e");
    }
  }

  Future<void> playTrack(Track track) async {
    if (track.trackId == state.currentTrack) {
      play();
      return;
    }

    try {
      setLoading();
      await _player.setAudioSource(
        AudioSource.uri(Uri.parse(track.fileUrl), tag: track),
      );

      state = state.copyWith(
        playlist: [track],
        currentTrack: track.trackId,
        albumId: track.albumId,
        playlistId: track.playlistId,
      );

      play();
    } catch (e) {
      debugPrint("Error playing track: $e");
    }
  }

  void _listenToPlayerState() {
    _player.playerStateStream.listen((playerState) async {
      final processing = playerState.processingState;
      PlayButtonState nextState;

      if (processing == ProcessingState.loading ||
          processing == ProcessingState.buffering) {
        nextState = PlayButtonState.loading;
      } else if (processing == ProcessingState.completed) {
        nextState = PlayButtonState.paused;
        await _player.pause();
        await _player.seek(Duration.zero);
      } else if (playerState.playing) {
        nextState = PlayButtonState.playing;
      } else {
        nextState = PlayButtonState.paused;
      }

      if (state.playButtonState != nextState) {
        state = state.copyWith(playButtonState: nextState);
      }
    });
  }

  void _listenToPosition() {
    _player.positionStream.listen((position) {
      if (_lastPosition == null ||
          (position - _lastPosition!).inMilliseconds.abs() > 250) {
        _lastPosition = position;
        state = state.copyWith(
          progress: state.progress.copyWith(current: position),
        );
      }
    });
  }

  void _listenToBufferedPosition() {
    _player.bufferedPositionStream.listen((buffered) {
      if (_lastBuffered == null ||
          (buffered - _lastBuffered!).inMilliseconds.abs() > 500) {
        _lastBuffered = buffered;
        state = state.copyWith(
          progress: state.progress.copyWith(buffered: buffered),
        );
      }
    });
  }

  void _listenToDuration() {
    _player.durationStream.listen((duration) {
      if (duration == null) return;
      if (_lastDuration != duration) {
        _lastDuration = duration;
        state = state.copyWith(
          progress: state.progress.copyWith(total: duration),
        );
      }
    });
  }

  void _listenToSequenceState() {
    _player.sequenceStateStream.listen((sequence) {
      final current = sequence.currentSource;
      final playlist = sequence.effectiveSequence;
      if (playlist.isEmpty || current == null) {
        state = state.copyWith(
          currentTrack: null,
          albumId: null,
          playlistId: null,
          isFirst: true,
          isLast: true,
          isShuffleEnabled: sequence.shuffleModeEnabled,
        );
        return;
      }
      final track = current.tag as Track;
      state = state.copyWith(
        currentTrack: track.trackId,
        albumId: track.albumId,
        playlistId: track.playlistId,
        isShuffleEnabled: sequence.shuffleModeEnabled,
        isFirst: playlist.first == current,
        isLast: playlist.last == current,
      );
    });
  }

  void seek(Duration position) => _player.seek(position);

  void toggle() {
    state.playButtonState == PlayButtonState.playing ? pause() : play();
  }

  Future<void> next() async => await _player.seekToNext();

  Future<void> previous() async => await _player.seekToPrevious();

  Future<void> toggleShuffle() async {
    final enable = !_player.shuffleModeEnabled;
    if (enable) await _player.shuffle();
    await _player.setShuffleModeEnabled(enable);
  }

  Future<void> onRepeatButtonPressed() async {
    switch (state.repeatButtonState) {
      case RepeatButtonState.off:
        state = state.copyWith(repeatButtonState: RepeatButtonState.repeatSong);
        await _player.setLoopMode(LoopMode.one);
        break;
      case RepeatButtonState.repeatSong:
        state = state.copyWith(
          repeatButtonState: RepeatButtonState.repeatPlaylist,
        );
        await _player.setLoopMode(LoopMode.all);
        break;
      case RepeatButtonState.repeatPlaylist:
        state = state.copyWith(repeatButtonState: RepeatButtonState.off);
        await _player.setLoopMode(LoopMode.off);
        break;
    }
  }
}
