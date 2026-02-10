import 'package:flutter/material.dart';
import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/constants/strings.dart';

class NoDataSection extends StatelessWidget {
  final String title;

  const NoDataSection({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Section(
      title: title,
      height: 50,
      child: Align(
        child: Text(
          Strings.couldntFindAnything,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[600],
          ),
        ),
      ),
    );
  }
}
