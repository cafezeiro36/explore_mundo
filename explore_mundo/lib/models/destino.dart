import 'package:flutter/material.dart';

/// Modelo que representa um destino de viagem oferecido pela agência.
///
/// Centralizar os dados em uma classe deixa o código mais organizado e
/// evita o aninhamento profundo de Widgets diretamente no layout.
class Destino {
  final String nome;
  final String local;
  final String imagem;
  final double estrelas;
  final int avaliacoes;
  final String preco;
  final String categoria;
  final String descricao;

  const Destino({
    required this.nome,
    required this.local,
    required this.imagem,
    required this.estrelas,
    required this.avaliacoes,
    required this.preco,
    required this.categoria,
    required this.descricao,
  });

  /// Permite buscar o destino comparando o termo digitado na pesquisa
  /// com o nome, o local ou a categoria (sem diferenciar maiúsculas).
  bool corresponde(String termo) {
    final t = termo.toLowerCase().trim();
    if (t.isEmpty) return true;
    return nome.toLowerCase().contains(t) ||
        local.toLowerCase().contains(t) ||
        categoria.toLowerCase().contains(t);
  }
}

/// Ícone associado a cada categoria, usado na interface.
IconData iconeCategoria(String categoria) {
  switch (categoria.toLowerCase()) {
    case 'praia':
      return Icons.beach_access;
    case 'cidade':
      return Icons.location_city;
    case 'natureza':
      return Icons.forest;
    case 'internacional':
      return Icons.public;
    default:
      return Icons.place;
  }
}
