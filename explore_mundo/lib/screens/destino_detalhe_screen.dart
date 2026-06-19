import 'package:flutter/material.dart';
import '../models/destino.dart';
import '../widgets/secao_titulo.dart';
import '../widgets/secao_botoes.dart';
import '../widgets/secao_texto.dart';

/// Tela de detalhes de um destino.
///
/// Reproduz a estrutura final do Trabalho Prático (Passo 9): uma [ListView]
/// contendo a imagem do destino, a Seção de Título, a Seção de Botões e a
/// Seção de Texto. O uso de ListView garante a rolagem em telas menores.
class DestinoDetalheScreen extends StatelessWidget {
  final Destino destino;

  const DestinoDetalheScreen({super.key, required this.destino});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(destino.nome),
      ),
      body: ListView(
        children: [
          // Imagem principal do destino.
          Image.asset(
            destino.imagem,
            width: double.infinity,
            height: 240,
            fit: BoxFit.cover,
          ),
          // Passo 5 - Seção de Título.
          SecaoTitulo(destino: destino),
          const Divider(height: 1),
          const SizedBox(height: 8),
          // Passo 6 - Seção de Botões.
          const SecaoBotoes(),
          const SizedBox(height: 8),
          const Divider(height: 1),
          // Passo 7 - Seção de Texto.
          SecaoTexto(texto: destino.descricao),
        ],
      ),
      // Botão fixo para reservar o pacote.
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Reserva iniciada para ${destino.nome}!'),
                  ),
                );
              },
              icon: const Icon(Icons.flight_takeoff),
              label: Text('Reservar pacote  •  ${destino.preco}'),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
