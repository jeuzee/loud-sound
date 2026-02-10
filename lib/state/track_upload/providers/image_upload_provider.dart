import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/foundation.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/image_constants.dart';
import 'package:loud_sound/state/constants/supabase_constants.dart';
import 'package:loud_sound/state/covers/models/cover.dart';
import 'package:loud_sound/state/covers/models/cover_type.dart';
import 'package:loud_sound/state/track_upload/models/file_type.dart';
import 'package:loud_sound/typedef/cover_id.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:image/image.dart' as img;
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:uuid/uuid.dart';

part 'image_upload_provider.g.dart';

@riverpod
class ImageUpload extends _$ImageUpload {
  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<CoverId?> upload({required File file, required UserId userId}) async {
    isLoading = true;

    // Create a thumbnail from the image
    final fileAsImage = img.decodeImage(file.readAsBytesSync());
    if (fileAsImage == null) {
      isLoading = false;
      return null;
    }

    final thumbnail = img.copyResize(
      fileAsImage,
      width: ImageConstants.imageThumbnailWidthInt,
      height: ImageConstants.imageThumbnailHeightInt,
    );

    final thumbnailData = img.encodeJpg(thumbnail);
    Uint8List thumbnailUint8List = Uint8List.fromList(thumbnailData);

    // Generate a unique file name
    final fileName = const Uuid().v4();

    try {
      // Create reference for thumbnail
      final String thumbnailRefSupabase = await Supabase.instance.client.storage
          .from(SupabaseConstants.users)
          .uploadBinary(
            "/$userId/${SupabaseConstants.thumbnails}/$fileName.jpg",
            thumbnailUint8List,
          );
      String thumbnailUrl =
          SupabaseConstants.downloadUrl + thumbnailRefSupabase;

      // Create reference for image
      final String imageRefSupabase = await Supabase.instance.client.storage
          .from(SupabaseConstants.users)
          .upload("/$userId/${SupabaseConstants.images}/$fileName.jpg", file);

      String imageUrl = SupabaseConstants.downloadUrl + imageRefSupabase;

      final coverRef = FirebaseFirestore.instance
          .collection(FirebaseCollectionName.covers)
          .doc();

      // Create a new cover
      Cover cover = Cover(
        coverId: coverRef.id,
        userId: userId,
        fileUrl: imageUrl,
        aspectRatio: 1,
        fileType: FileType.image,
        fileName: fileName,
        createdAt: null,
        thumbnailUrl: thumbnailUrl,
        originalFileStorageId: imageRefSupabase,
        thumbnailStorageId: thumbnailRefSupabase,
        isDefault: false,
        coverType: CoverType.userAddedCover
      );

      coverRef.set(cover.toJson());

      return coverRef.id;
    } catch (e) {
      return null;
    } finally {
      isLoading = false;
    }
  }
}
