String formatDuration(int durationInSeconds) {
  final int minutes = durationInSeconds ~/ 60;
  final int seconds = durationInSeconds % 60;
  return "$minutes:${seconds.toString().padLeft(2, "0")}";
}