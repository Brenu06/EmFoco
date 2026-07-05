import 'package:flutter/material.dart';
import '../shared/app_colors.dart';
import '../models/app_state.dart';
import '../models/task.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  late TextEditingController _titleController;
  late TextEditingController _dateController;
  late TextEditingController _descriptionController;
  bool _isImportant = true;
  final appState = AppState();

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _dateController = TextEditingController();
    _descriptionController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _dateController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _createTask() {
    if (_titleController.text.isNotEmpty && _dateController.text.isNotEmpty) {
      final newTask = Task(
        id: DateTime.now().toString(),
        title: _titleController.text,
        description: _descriptionController.text,
        date: _dateController.text,
        isDone: false,
        isImportant: _isImportant,
      );
      appState.addTask(newTask);
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, preencha todos os campos')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryPurple,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Criar tarefa', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Nome da tarefa', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'Estudar UI/UX',
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: AppColors.primaryPurple), borderRadius: BorderRadius.circular(10)),
                focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2), borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Data', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _dateController,
              decoration: InputDecoration(
                hintText: '01/07/2026',
                prefixIcon: const Icon(Icons.calendar_today, color: AppColors.primaryPurple),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: AppColors.primaryPurple), borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Descrição', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Tenho que estudar UI/UX por tal motivo...',
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: AppColors.primaryPurple), borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 10),
            CheckboxListTile(
              title: const Text('Importante', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              value: _isImportant,
              activeColor: AppColors.primaryPurple,
              onChanged: (val) {
                setState(() {
                  _isImportant = val ?? false;
                });
              },
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _createTask,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              ),
              child: const Text('Criar', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancelar', style: TextStyle(color: AppColors.primaryPurple, fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
