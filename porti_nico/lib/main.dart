import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/projects_screen.dart';
import 'screens/interactive_screen.dart';

void main() {
  runApp(const MeuPortfolioApp());
}

class MeuPortfolioApp extends StatelessWidget {
  const MeuPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfólio Digital Horizon',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const NavegacaoPrincipal(),
    );
  }
}

class NavegacaoPrincipal extends StatefulWidget {
  const NavegacaoPrincipal({super.key});

  @override
  State<NavegacaoPrincipal> createState() => _NavegacaoPrincipalState();
}

class _NavegacaoPrincipalState extends State<NavegacaoPrincipal> {
  int _indiceAtual = 0;

  
  final List<Widget> _telas = [
    const HomeScreen(),
    const ProjectsScreen(),
    const InteractiveScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _telas[_indiceAtual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceAtual,
        onTap: (index) {
          setState(() {
            _indiceAtual = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Sobre Mim'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Projetos'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Orçamento'),
        ],
      ),
    );
  }
}