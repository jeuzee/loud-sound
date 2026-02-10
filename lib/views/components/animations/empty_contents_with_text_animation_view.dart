import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/theme/theme_provider.dart' hide Theme;
import 'package:loud_sound/views/components/animations/empty_contents_animation_view.dart';

class EmptyContentsWithTextAnimationView extends ConsumerWidget {
  final String text;

  const EmptyContentsWithTextAnimationView({super.key, required this.text});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return Center(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(32.0),
            child: Text(
              text,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: theme.brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black,
              ),
            ),
          ),
          const EmptyContentsAnimationView(),
        ],
      ),
    );
  }
}
