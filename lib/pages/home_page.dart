import 'package:app10/models/prato.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Prato> pratos = [
    Prato(
      nome: 'Pizza',
      preco: 25.0,
      descricao: 'Deliciosa pizza de queijo',
      imagem: 'assets/images/pizza.jpg', // Caminho da imagem
    ),
    Prato(
      nome: 'Hambúrguer',
      preco: 20.0,
      descricao: 'Hambúrguer artesanal',
      imagem: 'assets/images/hambueguer.jpg', // Caminho da imagem
    ),
    Prato(
      nome: 'Salada',
      preco: 15.0,
      descricao: 'Salada fresca e saudável',
      imagem: 'assets/images/salada.jpg', // Caminho da imagem
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cardápio')),
      body: ListView.builder(
        itemCount: pratos.length,
        itemBuilder: (context, index) {
          final prato = pratos[index];
          return ListTile(
            leading: Image.asset(
              prato.imagem
            ),
            title: Text(prato.nome),
            subtitle: Text('R\$ ${prato.preco.toStringAsFixed(2)}'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.pushNamed(
                context,
                '/details',
                arguments: prato, // Passa o prato para a próxima tela
              );
            },
          );
        },
      ),
    );
  }
}
