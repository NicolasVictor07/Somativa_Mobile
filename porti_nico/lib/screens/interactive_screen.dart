import 'package:flutter/material.dart';

class InteractiveScreen extends StatefulWidget {
  const InteractiveScreen({super.key});

  @override
  State<InteractiveScreen> createState() => _InteractiveScreenState();
}

class _InteractiveScreenState extends State<InteractiveScreen> {
  final TextEditingController _horasController = TextEditingController();
  final TextEditingController _valorHoraController = TextEditingController();
  
  String _resultado = "Preencha os dados para calcular.";

  void _calcularOrcamento() {
    setState(() {
      try {
        double horas = double.parse(_horasController.text);
        double valorHora = double.parse(_valorHoraController.text);
        double total = horas * valorHora;
        _resultado = "O orçamento estimado é:\nR\$ ${total.toStringAsFixed(2)}";
      } catch (e) {
        _resultado = "Por favor, insira valores numéricos válidos.";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), 
      appBar: AppBar(
        title: const Text('Calculadora de Orçamento'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Simule o custo de um projeto comigo!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 30),
            
            
            TextField(
              controller: _horasController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white), 
              decoration: InputDecoration(
                labelText: 'Quantidade de horas estimadas',
                labelStyle: const TextStyle(color: Colors.white70),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blueAccent.withOpacity(0.5)),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            
            TextField(
              controller: _valorHoraController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white), 
              decoration: InputDecoration(
                labelText: 'Valor da sua hora (R\$)',
                labelStyle: const TextStyle(color: Colors.white70),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blueAccent.withOpacity(0.5)),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 30),
            
            
            ElevatedButton(
              onPressed: _calcularOrcamento,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Calcular Orçamento', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 40),
            
            
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E), 
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blueAccent, width: 1),
                boxShadow: [
                  BoxShadow(color: Colors.blueAccent.withOpacity(0.2), blurRadius: 10, spreadRadius: 2),
                ],
              ),
              child: Text(
                _resultado,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}