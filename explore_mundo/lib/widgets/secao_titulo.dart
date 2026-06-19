import 'package:flutter/material.dart';
import '../models/destino.dart';

/// Seção de Título (Passo 5 do roteiro).
///
/// Demonstra o uso de [Row], [Column], [Expanded] e [Container] para
/// organizar nome, localização e avaliação por estrelas em uma linha.
class SecaoTitulo extends StatelessWidget {
  final Destino destino;

  const SecaoTitulo({super.key, required this.destino});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          // Expanded faz a coluna ocupar todo o espaço restante da linha.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    destino.nome,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
                Text(
                  destino.local,
                  style: TextStyle(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.star,
            color: Colors.red[500],
          ),
          const SizedBox(width: 4),
          Text(destino.estrelas.toStringAsFixed(1)),
        ],
      ),
    );
  }
}
