class Task {
  final String id;
  final String title;
  final String description;
  final String date;
  bool isDone;
  bool isImportant;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    this.isDone = false,
    this.isImportant = true,
  });

  void toggleDone() {
    isDone = !isDone;
  }

  void toggleImportant() {
    isImportant = !isImportant;
  }
}
