class TodoItem {
  String title;
  bool done;

  TodoItem({required this.title, this.done = false});

  Map<String, dynamic> toJson() {
    return {'title': title, 'done': done};
  }

  factory TodoItem.fromJson(Map<String, dynamic> json) {
    return TodoItem(
      title: json['title'] as String,
      done: json['done'] as bool? ?? false,
    );
  }
}