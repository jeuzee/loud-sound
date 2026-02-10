import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TrackDateView extends StatelessWidget {
  final DateTime dateTime;

  const TrackDateView({super.key, required this.dateTime});

  @override
  Widget build(BuildContext context) {
    final formatter = DateFormat('d MMM, yyyy, h:mm a');
    return Padding(
      padding: const EdgeInsets.only(
        left: 8.0,
      ),
      child: Text(
        formatter.format(dateTime),
      ),
    );
  }
}
