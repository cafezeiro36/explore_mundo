import 'package:flutter/material.dart';

/// Seção de Texto (Passo 7 do roteiro).
///
/// Usa um [Container] com preenchimento e um [Text] com `softWrap: true`
/// para que a descrição quebre automaticamente em várias linhas.
class SecaoTexto extends StatelessWidget {
  final String texto;

  const SecaoTexto({super.key, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Text(
        texto,
        softWrap: true,
        style: const TextStyle(height: 1.5),
      ),
    );
  }
}
