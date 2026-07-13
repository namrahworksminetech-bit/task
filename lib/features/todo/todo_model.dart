class Todo {
  final String id;
  final String title;
  final bool completed;

  const Todo({
    required this.id,
    required this.title,
    this.completed = false,
  });

  Todo copyWith({bool? completed}) => Todo(
        id: id,
        title: title,
        completed: completed ?? this.completed,
      );

  Map<String, dynamic> toJson() =>
      {'id': id, 'title': title, 'completed': completed};

  factory Todo.fromJson(Map<String, dynamic> json) => Todo(
        id: json['id'] as String,
        title: json['title'] as String,
        completed: json['completed'] as bool,
      );
}
