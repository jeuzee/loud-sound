import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:loud_sound/state/likes/providers/has_liked_provider.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/views/constants/app_colors.dart';

class LikeIcon extends ConsumerWidget {
  const LikeIcon({
    super.key,
    required this.firebaseField,
    required this.itemId,
  });

  final String firebaseField;
  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasLiked = ref.watch(hasLikedProvider(firebaseField, itemId));
    final theme = ref.watch(themeProvider);

    return hasLiked.when(
      data: (hasLiked) => FaIcon(
        hasLiked ? FontAwesomeIcons.solidHeart : FontAwesomeIcons.heart,
        color: hasLiked
            ? AppColors.primaryColor
            : (theme.brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black),
      ),
      loading: () => const SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
      error: (_, _) => const FaIcon(FontAwesomeIcons.heart),
    );
  }
}
