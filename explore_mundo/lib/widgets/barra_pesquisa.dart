import 'package:flutter/material.dart';

/// Campo de Pesquisa Rápida.
///
/// Permite ao usuário filtrar os destinos digitando nome, local ou
/// categoria. A cada caractere digitado, o callback [onChanged] avisa
/// a tela principal para atualizar a lista.
class BarraPesquisa extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const BarraPesquisa({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: 'Para onde você quer ir?',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.grey[100],
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
