import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/constants/image_constants.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:loud_sound/views/components/cover/cover_thumbnail.dart';
import 'package:loud_sound/views/components/modals/album_options_bottom_sheet.dart';
import 'package:loud_sound/views/components/texts/title_and_owner_name_texts.dart';

class AlbumThumbnailView extends ConsumerWidget {
  final Album album;
  final VoidCallback onTapped;

  const AlbumThumbnailView({
    super.key,
    required this.album,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: onTapped,
      child: Row(
        children: [
          CoverThumbnail(
            coverId: album.coverId,
            height: ImageConstants.imageThumbnailHeightDouble,
            width: ImageConstants.imageThumbnailWidthDouble,
          ),
          SizedBox(width: 8),
          Expanded(
            child: TitleAndOwnerNameTexts(
              title: album.albumName,
              ownerName: album.ownerName,
            ),
          ),
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (_) {
                  return AlbumOptionsBottomSheet(album: album);
                },
              );
            },
            icon: Icon(Icons.more_vert),
          ),
        ],
      ),
    );
  }
}
