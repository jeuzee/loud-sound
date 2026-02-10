import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';

class RichTwoPartTexts extends ConsumerWidget {
  final String leftPart;
  final String rightPart;

  const RichTwoPartTexts({
    super.key,
    required this.leftPart,
    required this.rightPart,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return RichText(
      text: TextSpan(
        style: TextStyle(
          color: theme.brightness == Brightness.dark
              ? Colors.white
              : Colors.black,
          height: 1.5,
        ),
        children: [
          TextSpan(
            text: leftPart,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(text: ' $rightPart'),
        ],
      ),
    );
  }
}
