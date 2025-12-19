class Event {
  final int id;
  final int zoneId;
  final DateTime startTime;
  final DateTime endTime;
  final String title;
  final bool isBookmarked;

  Event({
    required this.id,
    required this.zoneId,
    required this.startTime,
    required this.endTime,
    required this.title,
    this.isBookmarked = false,
  });

  Event copyWith({
    int? id,
    int? zoneId,
    DateTime? startTime,
    DateTime? endTime,
    String? title,
    bool? isBookmarked,
  }) {
    return Event(
      id: id ?? this.id,
      zoneId: zoneId ?? this.zoneId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      title: title ?? this.title,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }

  int get durationInMinutes => endTime.difference(startTime).inMinutes;
}
