import 'package:flutter/material.dart';

/// Seção de Botões (Passo 6 do roteiro).
///
/// Cria uma [Row] com três colunas (ícone + texto) distribuídas com
/// [MainAxisAlignment.spaceEvenly]. Cada coluna é gerada pelo método
/// auxiliar [_buildButtonColumn] para evitar repetição de código.
class SecaoBotoes extends StatelessWidget {
  const SecaoBotoes({super.key});

  /// Método auxiliar que monta uma coluna de botão (ícone acima do rótulo).
  Column _buildButtonColumn(
    BuildContext context,
    Color color,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: color),
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Exibe uma mensagem simples confirmando a ação tocada pelo usuário.
  void _avisar(BuildContext context, String acao) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(acao),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.primary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(context, color, Icons.call, 'LIGAR',
            () => _avisar(context, 'Ligando para a agência...')),
        _buildButtonColumn(context, color, Icons.near_me, 'ROTA',
            () => _avisar(context, 'Abrindo a rota do destino...')),
        _buildButtonColumn(context, color, Icons.share, 'COMPARTILHAR',
            () => _avisar(context, 'Compartilhando o destino...')),
      ],
    );
  }
}
