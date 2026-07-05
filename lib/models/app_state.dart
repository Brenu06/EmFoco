import 'package:flutter/foundation.dart';
import 'task.dart';

class AppState extends ChangeNotifier {
  static final AppState _instance = AppState._internal();

  factory AppState() {
    return _instance;
  }

  AppState._internal() {
    _initializeSampleTasks();
  }

  final List<Task> _tasks = [];

  List<Task> get allTasks => _tasks;

  List<Task> get completedTasks => _tasks.where((task) => task.isDone).toList();

  List<Task> get pendingTasks => _tasks.where((task) => !task.isDone).toList();

  int get totalTasks => _tasks.length;

  int get completedCount => completedTasks.length;

  int get pendingCount => pendingTasks.length;

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void removeTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }

  void toggleTaskDone(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index].toggleDone();
      notifyListeners();
    }
  }

  void updateTask(Task updatedTask) {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      notifyListeners();
    }
  }

  void _initializeSampleTasks() {
    _tasks.addAll([
      Task(
        id: '1',
        title: 'Lavar roupa',
        description: 'Lavar e secar toda a roupa',
        date: '20/06/2026',
        isDone: true,
        isImportant: true,
      ),
      Task(
        id: '2',
        title: 'Estudar Banco de dados',
        description: 'Estudar capítulos 5 e 6 de SQL',
        date: '20/06/2026',
        isDone: true,
        isImportant: true,
      ),
      Task(
        id: '3',
        title: 'Estudar Python',
        description: 'Fazer exercícios de funções',
        date: '21/06/2026',
        isDone: false,
        isImportant: true,
      ),
      Task(
        id: '4',
        title: 'Limpar o quarto',
        description: 'Organizar e limpar',
        date: '22/06/2026',
        isDone: false,
        isImportant: false,
      ),
    ]);
  }
}
