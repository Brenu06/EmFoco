import 'package:flutter/material.dart';
import '../shared/app_colors.dart';
import '../models/app_state.dart';
import 'add_task_screen.dart';
import 'focus_screen.dart';
import 'stats_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final appState = AppState();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryPurple,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text('EmFoco', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          )
        ],
      ),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Dashboards', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                const SizedBox(height: 16),
                const Text('Concluídas', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textGrey)),
                const SizedBox(height: 12),
                
                appState.completedTasks.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20.0),
                          child: Text('Nenhuma tarefa concluída', style: TextStyle(color: AppColors.textGrey)),
                        ),
                      )
                    : GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        children: appState.completedTasks.map((task) => _buildTaskCard(task.title, 'Concluída', true, task.id)).toList(),
                      ),
                
                const SizedBox(height: 24),
                const Text('Pendentes', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textGrey)),
                const SizedBox(height: 12),
                
                appState.pendingTasks.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20.0),
                          child: Text('Nenhuma tarefa pendente', style: TextStyle(color: AppColors.textGrey)),
                        ),
                      )
                    : GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        children: appState.pendingTasks.map((task) => _buildTaskCard(task.title, 'Pendente', false, task.id)).toList(),
                      ),
                const SizedBox(height: 50), 
              ],
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const StatsScreen()));
        },
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Container(
          width: 56,
          height: 56,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.logoGradient,
            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3))],
          ),
          child: const Icon(Icons.bar_chart, color: Colors.white, size: 28),
        ),
      ),
      bottomNavigationBar: buildBottomNavBar(context, currentTab: 0),
    );
  }

  Widget _buildTaskCard(String title, String status, bool isDone, String taskId) {
    return GestureDetector(
      onTap: () {
        appState.toggleTaskDone(taskId);
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 3))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDone ? AppColors.statusConcluida : AppColors.statusPendente,
                  width: 2.5,
                ),
              ),
              child: Icon(
                isDone ? Icons.check : Icons.radio_button_unchecked,
                color: isDone ? AppColors.statusConcluida : AppColors.statusPendente,
                size: 24,
              ),
            ),
            const SizedBox(height: 10),
            Text(title, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textDark)),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.only(left: 10, right: 10, top: 3, bottom: 3),
              decoration: BoxDecoration(
                color: isDone ? AppColors.statusConcluida.withValues(alpha: 0.1) : AppColors.statusPendente.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                status,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isDone ? AppColors.statusConcluida : AppColors.statusPendente,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildBottomNavBar(BuildContext context, {required int currentTab}) {
  return BottomAppBar(
    shape: const CircularNotchedRectangle(),
    notchMargin: 6.0,
    child: SizedBox(
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: Icon(Icons.home, color: currentTab == 0 ? AppColors.primaryPurple : AppColors.textGrey, size: 26),
            onPressed: () {
              if (currentTab != 0) Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
            },
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: AppColors.textGrey, size: 26),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AddTaskScreen()));
            },
          ),
          const SizedBox(width: 32), 
          IconButton(
            icon: Icon(Icons.speed, color: currentTab == 1 ? AppColors.primaryPurple : AppColors.textGrey, size: 26),
            onPressed: () {
              if (currentTab != 1) Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const FocusScreen()));
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: AppColors.textGrey, size: 26),
            onPressed: () {},
          ),
        ],
      ),
    ),
  );
}
