import 'package:flutter/material.dart';

class AppColors {
  // ✨ Cores Principais - Identidade Visual
  static const Color primaryPurple = Color(0xFFA855F7); // Roxo Principal - Botões de destaque, AppBars
  static const Color primaryBlue = Color(0xFF6366F1);   // Azul Principal - Elementos secundários, Degradê

  // 🎨 Degradê da Logo e Botões de Destaque
  static const LinearGradient logoGradient = LinearGradient(
    colors: [primaryPurple, primaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // 📊 Cores de Status e Legendas - Dashboard e Progresso
  static const Color statusConcluida = Color(0xFF6366F1);  // Azul - Tarefas concluídas / Média superior
  static const Color statusMedia = Color(0xFFC084FC);      // Roxo claro - Status na média
  static const Color statusPendente = Color(0xFFFCA5A5);   // Rosa/Vermelho pastel - Tarefas pendentes

  // 🏢 Cores de Fundo, Cards e Texto
  static const Color backgroundLight = Color(0xFFF8F9FA);  // Fundo do App - Cinza claro
  static const Color cardBackground = Color(0xFFFFFFFF);   // Fundo dos Cards - Branco puro
  static const Color textDark = Color(0xFF1E1E1E);         // Texto Principal - Preto fosco
  static const Color textGrey = Color(0xFF757575);         // Texto Secundário - Cinza neutro
}
