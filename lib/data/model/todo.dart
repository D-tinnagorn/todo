class TodoModel {
  final String id;
  final String title;
  final bool completed;
  final DateTime createdAt; 

  TodoModel({
    required this.id,
    required this.title,
    required this.completed,
    required this.createdAt,
  });

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'],
      title: json['title'],
      completed: json['completed'],
      createdAt: DateTime.parse(json['createdAt']), 
    );
  }
}
