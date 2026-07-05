import 'package:flutter/material.dart';
import '../shared/app_colors.dart';
import '../models/app_state.dart';
import 'home_screen.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key}) : super();

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final appState = AppState();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryPurple,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen())),
        ),
        title: const Text('EmFoco', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, child) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Progressos', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                const SizedBox(height: 16),
                
                Container(
                  height: 52,
                  decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(26)),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 3)]),
                    labelColor: AppColors.textDark,
                    unselectedLabelColor: AppColors.textGrey,
                    labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    tabs: const [Tab(text: 'Progresso'), Tab(text: 'Histórico')],
                  ),
                ),
                const SizedBox(height: 20),
                
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildProgressoTab(),
                      _buildHistoricoTab(),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressoTab() {
    final total = appState.totalTasks;
    final completed = appState.completedCount;
    final pending = appState.pendingCount;
    
    double progressPercent = total > 0 ? completed / total : 0;
    
    // Simular progresso semanal baseado no total
    final dailyProgress = [
      (completed * 0.85) / (total > 0 ? total : 1),
      (completed * 0.70) / (total > 0 ? total : 1),
      (completed * 0.80) / (total > 0 ? total : 1),
      (completed * 0.90) / (total > 0 ? total : 1),
      (completed * 0.60) / (total > 0 ? total : 1),
      (completed * 0.75) / (total > 0 ? total : 1),
      (completed * 0.65) / (total > 0 ? total : 1),
    ];
    
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Column(
          children: [
            // Progresso geral
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryPurple.withValues(alpha: 0.1), AppColors.primaryBlue.withValues(alpha: 0.1)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text('Progresso Geral', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  const SizedBox(height: 12),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 120,
                        height: 120,
                        child: CircularProgressIndicator(
                          value: progressPercent,
                          strokeWidth: 8,
                          backgroundColor: Colors.black.withValues(alpha: 0.08),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            completed == total ? AppColors.statusConcluida : AppColors.primaryPurple,
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            '${(progressPercent * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textDark),
                          ),
                          Text(
                            '$completed/$total',
                            style: const TextStyle(fontSize: 12, color: AppColors.textGrey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatItem('Concluídas', completed.toString(), AppColors.statusConcluida),
                      _buildStatItem('Pendentes', pending.toString(), AppColors.statusPendente),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            const Text('Progresso Semanal', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 12),
            
            // Progresso semanal
            _buildBarraDia('Seg', dailyProgress[0], _getCorProgresso(dailyProgress[0])),
            _buildBarraDia('Ter', dailyProgress[1], _getCorProgresso(dailyProgress[1])),
            _buildBarraDia('Qua', dailyProgress[2], _getCorProgresso(dailyProgress[2])),
            _buildBarraDia('Qui', dailyProgress[3], _getCorProgresso(dailyProgress[3])),
            _buildBarraDia('Sex', dailyProgress[4], _getCorProgresso(dailyProgress[4])),
            _buildBarraDia('Sáb', dailyProgress[5], _getCorProgresso(dailyProgress[5])),
            _buildBarraDia('Dom', dailyProgress[6], _getCorProgresso(dailyProgress[6])),
            
            const SizedBox(height: 16),
            Column(
              children: [
                _buildLegendaItem('Todas concluídas', AppColors.statusConcluida),
                const SizedBox(height: 4),
                _buildLegendaItem('Está na média', AppColors.statusMedia),
                const SizedBox(height: 4),
                _buildLegendaItem('Abaixo da média', AppColors.statusPendente),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.1),
          ),
          child: Text(
            value,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
      ],
    );
  }

  Color _getCorProgresso(double valor) {
    if (valor >= 0.85) return AppColors.statusConcluida;
    if (valor >= 0.60) return AppColors.statusMedia;
    return AppColors.statusPendente;
  }

  Widget _buildBarraDia(String dia, double porcentagem, Color cor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          SizedBox(width: 32, child: Text(dia, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textGrey, fontSize: 13))),
          const SizedBox(width: 10),
          Expanded(
            child: LinearProgressIndicator(
              value: porcentagem,
              backgroundColor: Colors.black.withValues(alpha: 0.04),
              color: cor,
              minHeight: 12,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendaItem(String texto, Color cor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: cor)),
        const SizedBox(width: 6),
        Text(texto, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textGrey)),
      ],
    );
  }

  Widget _buildHistoricoTab() {
    final completedTasks = appState.completedTasks;
    
    if (completedTasks.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.check_circle_outline, size: 60, color: AppColors.primaryPurple.withValues(alpha: 0.3)),
              const SizedBox(height: 16),
              const Text('Nenhuma tarefa concluída', style: TextStyle(color: AppColors.textGrey, fontSize: 14)),
            ],
          ),
        ),
      );
    }
    
    return ListView(
      children: completedTasks
          .map((task) => _buildHistoricoCard(task.title, task.date, task.description))
          .toList(),
    );
  }

  Widget _buildHistoricoCard(String titulo, String data, String descricao) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.01), blurRadius: 4)]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark, fontSize: 13))),
              Container(
                padding: const EdgeInsets.only(left: 8, right: 8, top: 2, bottom: 2),
                decoration: BoxDecoration(color: AppColors.statusConcluida.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
                child: const Text('Concluída', style: TextStyle(fontSize: 9, color: AppColors.statusConcluida, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          if (descricao.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(descricao, style: const TextStyle(fontSize: 11, color: AppColors.textGrey, fontStyle: FontStyle.italic), maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
          const SizedBox(height: 6),
          Text(data, style: const TextStyle(fontSize: 11, color: AppColors.textGrey, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
