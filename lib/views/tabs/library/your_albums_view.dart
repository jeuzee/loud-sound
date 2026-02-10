import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/albums/providers/user_albums_provider.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/utils/section_height_helper.dart';
import 'package:loud_sound/views/components/album/album_list_view.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/player/player.dart';
import 'package:loud_sound/views/components/section/no_data_section.dart';
import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/constants/section_type.dart';
import 'package:loud_sound/views/constants/strings.dart';

class YourAlbumsView extends ConsumerWidget {
  const YourAlbumsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(userIdProvider);
    final userAlbums = ref.watch(userAlbumsProvider(userId!));

    return userAlbums.when(
      data: (userAlbums) {
        return Stack(
          children: [
            Scaffold(
              appBar: AppBar(title: const Text(Strings.yourAlbums)),
              body: Column(
                children: [
                  Expanded(
                    child: userAlbums.isNotEmpty
                        ? Section(
                            title: Strings.yourAlbums,
                            height: sectionHeightFor(
                              userAlbums.length,
                              SectionLayout.likedAndYourAlbums,
                            ),
                            child: AlbumsListView(albums: userAlbums),
                          )
                        : NoDataSection(title: Strings.yourAlbums),
                  ),
                  const Align(
                    heightFactor: 0.8,
                    alignment: Alignment.bottomCenter,
                    child: Player(),
                  ),
                ],
              ),
            ),
          ],
        );
      },
      error: (error, stackTrace) {
        return Center(
          child: SizedBox(
            width: 75,
            height: 75,
            child: const ErrorAnimationView(),
          ),
        );
      },
      loading: () {
        return Center(
          child: SizedBox(
            width: 75,
            height: 75,
            child: const CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
    );
  }
}
