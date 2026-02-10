import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';

class TitleAndOwnerNameTexts extends ConsumerWidget {
  final String title;
  final String ownerName;
  final double? titleSize;
  final double? ownerSize;

  const TitleAndOwnerNameTexts({
    super.key,
    required this.title,
    required this.ownerName,
    this.titleSize = 14,
    this.ownerSize = 14,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: theme.brightness == Brightness.dark
                ? Colors.white
                : Colors.black,
            fontSize: titleSize,
          ),
        ),
        Text(ownerName, style: TextStyle(color: Colors.grey, fontSize: ownerSize)),
      ],
    );
  }
}
