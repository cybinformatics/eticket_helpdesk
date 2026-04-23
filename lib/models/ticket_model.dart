class Ticket {
  final String id;
  final String title;
  final String description;
  String status; // 'open' | 'progress' | 'done'
  final String category;
  final String createdAt;
  String assignedTo;
  final List<String> comments;

  Ticket({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.category,
    required this.createdAt,
    required this.assignedTo,
    this.comments = const [],
  });
}
