import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:loud_sound/state/auth/models/auth_result.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/track_upload/models/playlist_type.dart';
import 'package:loud_sound/typedef/cover_id.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:loud_sound/views/constants/strings.dart';

class FirebaseAuthenticationService {
  FirebaseAuthenticationService({FirebaseAuth? auth})
    : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  Future<AuthResult> signInWithGoogle({
    required String accessToken,
    required String idToken,
  }) async {
    final credential = GoogleAuthProvider.credential(
      accessToken: accessToken,
      idToken: idToken,
    );

    try {
      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      if (userCredential.additionalUserInfo!.isNewUser) {
        _createLikesPlaylist(
          coverId: "IkjwoDCBGL32VBLYE5oN",
          userId: userCredential.user!.uid,
          ownerName: userCredential.user!.displayName!,
        );
      }

      return AuthResult.success;
    } catch (e) {
      debugPrint("Error signing in with credential: $e");
      return AuthResult.failure;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }

  Future<void> _createLikesPlaylist({
    required CoverId coverId,
    required UserId userId,
    required String ownerName,
  }) async {
    try {
      final playlistRef = FirebaseFirestore.instance
          .collection(FirebaseCollectionName.playlists)
          .doc();

      Playlist playlist = Playlist(
        playlistId: playlistRef.id,
        userId: userId,
        coverId: coverId,
        playlistName: Strings.likes,
        createdAt: null,
        duration: 0,
        playlistType: PlaylistType.likes,
        isPrivate: true,
        ownerName: ownerName,
      );

      playlistRef.set(playlist.toJson());
    } catch (e) {
      debugPrint("error: ${e.toString()}");
    }
  }
}
