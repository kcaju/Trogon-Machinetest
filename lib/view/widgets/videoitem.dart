class VideoItem {
  final String title;
  final String description;
  final bool completed;
  final bool locked;

  VideoItem({
    required this.title,
    required this.description,
    this.completed = false,
    this.locked = false,
  });
}
