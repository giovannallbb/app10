import 'package:flutter/material.dart';
import '../models/prato.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Prato prato = ModalRoute.of(context)!.settings.arguments as Prato;

    return Scaffold(
      appBar: AppBar(title: Text(prato.nome)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    ClipRRect( // Para arredondar os cantos da imagem maior
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        prato.imagem, // Usa a imagem do modelo
        width: double.infinity, // Ocupa toda a largura disponível
        height: 200,
        fit: BoxFit.cover,
      ),
    ),
    const SizedBox(height: 16),
    Text(
      prato.nome,
      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
    ),
    const SizedBox(height: 10),
    Text(
      'Preço: R\$ ${prato.preco.toStringAsFixed(2)}',
      style: const TextStyle(fontSize: 20),
    ),
    const SizedBox(height: 10),
    Text(
      prato.descricao,
      style: const TextStyle(fontSize: 16),
    ),
    const SizedBox(height: 20),
    ElevatedButton(
      onPressed: () => Navigator.pop(context),
      child: const Text('Voltar'),
            ),
          ],
        ),
      ),
    );
  }
}
