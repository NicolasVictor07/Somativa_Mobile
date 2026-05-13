import 'package:flutter/material.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> projetos = [
      {
        'titulo': 'App de Gestão de Tarefas',
        'descricao': 'Aplicativo desenvolvido em Flutter com persistência local.',
      },
      {
        'titulo': 'E-commerce UI',
        'descricao': 'Interface de loja virtual com foco em UX/UI e responsividade.',
      },
      {
        'titulo': 'API de Clientes',
        'descricao': 'Backend em Node.js para gerenciamento de usuários.',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF121212), 
      appBar: AppBar(
        title: const Text('Meus Projetos'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: projetos.length,
        itemBuilder: (context, index) {
          return Card(
            color: const Color(0xFF1E1E1E), 
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.blueAccent.withOpacity(0.3), width: 1), 
            ),
            child: ListTile(
              leading: const Icon(Icons.mobile_friendly, color: Colors.blueAccent, size: 30),
              title: Text(
                projetos[index]['titulo']!,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(
                projetos[index]['descricao']!,
                style: const TextStyle(color: Colors.white70),
              ),
            ),
          );
        },
      ),
    );
  }
}