import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explore_mundo/main.dart';

void main() {
  testWidgets('A tela inicial exibe o título e a barra de pesquisa',
      (WidgetTester tester) async {
    // Monta o aplicativo.
    await tester.pumpWidget(const ExploreMundoApp());

    // O nome do app deve aparecer na AppBar.
    expect(find.text('Explore Mundo'), findsWidgets);

    // A barra de pesquisa deve estar presente.
    expect(find.byType(TextField), findsOneWidget);

    // Pelo menos um destino deve ser exibido na lista.
    expect(find.text('Rio de Janeiro'), findsOneWidget);
  });

  testWidgets('A pesquisa filtra os destinos exibidos',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ExploreMundoApp());

    // Digita "Paris" no campo de pesquisa.
    await tester.enterText(find.byType(TextField), 'Paris');
    await tester.pump();

    // Apenas Paris deve permanecer; Rio de Janeiro deve sumir da lista.
    expect(find.text('Paris'), findsOneWidget);
    expect(find.text('Rio de Janeiro'), findsNothing);
  });
}
