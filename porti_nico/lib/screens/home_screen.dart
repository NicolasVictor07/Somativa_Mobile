import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final List<String> _minhasFotos = [
    'lib/assets/20250821_ruasmidia_01642.jpg',
    'lib/assets/20250822_ruasmidia_04190.jpg',
    'lib/assets/20250823_ruasmidia_01159.jpg',      
  ];
  
  // Variável que guarda qual foto está aparecendo no momento (começa no 0)
  int _indiceFotoAtual = 0;

  // Método para mudar a foto
  void _trocarFoto() {
    setState(() {
      // Isso faz o índice pular para o próximo, e se chegar no final, volta pro zero.
      _indiceFotoAtual = (_indiceFotoAtual + 1) % _minhasFotos.length;
    });
  }

  // Método para abrir links das redes sociais
  Future<void> _abrirLink(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Não foi possível abrir $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), 
      appBar: AppBar(
        title: const Text('Digital Horizon'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              
              // EFEITO FOTO MAIOR E RETANGULAR
              Container(
                height: 350, // Aumentei um pouco para valorizar a foto inteira
                width: double.infinity, // Largura ocupando a tela toda (com margens)
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20), // Bordas arredondadas
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.3),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                  image: DecorationImage(
                    // Aqui ele puxa a foto da lista usando o índice atual
                    image: AssetImage(_minhasFotos[_indiceFotoAtual]), 
                    fit: BoxFit.contain, 
                  ),
                ),
              ),
              
              const SizedBox(height: 15),

              // BOTÃO PARA TROCAR A FOTO
              ElevatedButton.icon(
                onPressed: _trocarFoto,
                icon: const Icon(Icons.photo_library),
                label: const Text('Trocar Foto'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade900,
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.blueAccent),
                ),
              ),
              
              const SizedBox(height: 30),
              
              const Text(
                'Yae, eu sou o Nicolas Victor!',
                style: TextStyle(
                  fontSize: 26, 
                  fontWeight: FontWeight.bold,
                  color: Colors.white, 
                ),
              ),
              const SizedBox(height: 15),
              
              
              const Text(
                'Atleta da Seleção Brasileira de Beach Handball adulta com apenas 19 anos, '
                'fui o melhor do Brasil 5 vezes durante minha fase juvenil.\n\n'
                'Além das quadras e das areias, sou Desenvolvedor Mobile Júnior apaixonado '
                'por criar soluções inovadoras e preparado para os desafios da Digital Horizon!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16, 
                  color: Colors.white70, 
                  height: 1.5,
                ), 
              ),
              const SizedBox(height: 40),
              
              const Text(
                'Minhas Redes', 
                style: TextStyle(
                  fontWeight: FontWeight.bold, 
                  fontSize: 18,
                  color: Colors.blueAccent, 
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 15),
              
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _abrirLink('https://github.com/NicolasVictor07'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent, 
                      foregroundColor: Colors.white, 
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(Icons.code),
                    label: const Text('GitHub'),
                  ),
                  const SizedBox(width: 15),
                  
                  ElevatedButton.icon(
                    onPressed: () => _abrirLink('https://www.linkedin.com/in/nicolas-victor-ferreira-pereira-563a6a363/'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent, 
                      foregroundColor: Colors.blueAccent, 
                      shadowColor: Colors.transparent,
                      side: const BorderSide(color: Colors.blueAccent, width: 2), 
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(Icons.business),
                    label: const Text('LinkedIn'),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}