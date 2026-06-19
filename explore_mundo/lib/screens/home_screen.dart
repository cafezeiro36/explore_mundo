import 'package:flutter/material.dart';
import '../data/destinos_data.dart';
import '../models/destino.dart';
import '../widgets/banner_destaque.dart';
import '../widgets/barra_pesquisa.dart';
import '../widgets/destino_card.dart';
import 'destino_detalhe_screen.dart';

/// Tela inicial do aplicativo Explore Mundo.
///
/// É um [StatefulWidget] porque a lista de destinos muda conforme o texto
/// digitado na pesquisa. Reúne todos os requisitos da Contextualização:
/// Banner de Destaque, Barra de Navegação, Pesquisa Rápida e a lista de
/// destinos em uma [ListView].
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _termoBusca = '';

  /// Itens da barra de navegação superior.
  static const List<String> _itensNavegacao = [
    'Destinos',
    'Pacotes',
    'Contato',
    'Sobre nós',
  ];

  /// Lista filtrada de acordo com o termo digitado na pesquisa.
  List<Destino> get _destinosFiltrados =>
      destinos.where((d) => d.corresponde(_termoBusca)).toList();

  void _abrirDetalhe(Destino destino) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DestinoDetalheScreen(destino: destino),
      ),
    );
  }

  void _aoTocarBanner() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Explore todos os destinos abaixo!')),
    );
  }

  void _aoTocarMenu(String item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Seção "$item" selecionada')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtrados = _destinosFiltrados;

    return Scaffold(
      // Barra de Navegação superior (AppBar) com os links do app.
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.travel_explore),
            SizedBox(width: 8),
            Text('Explore Mundo'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            tooltip: 'Favoritos',
            onPressed: () => _aoTocarMenu('Favoritos'),
          ),
        ],
      ),
      // Menu lateral para telas pequenas (mesma navegação da AppBar).
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF1565C0)),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Explore Mundo',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            for (final item in _itensNavegacao)
              ListTile(
                leading: const Icon(Icons.chevron_right),
                title: Text(item),
                onTap: () {
                  Navigator.pop(context);
                  _aoTocarMenu(item);
                },
              ),
          ],
        ),
      ),
      body: ListView(
        children: [
          // Banner de Destaque (com Stack e interação por toque).
          BannerDestaque(onTap: _aoTocarBanner),
          // Pesquisa Rápida.
          BarraPesquisa(
            onChanged: (valor) => setState(() => _termoBusca = valor),
          ),
          // Título da lista.
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(
              _termoBusca.isEmpty
                  ? 'Destinos populares'
                  : 'Resultados (${filtrados.length})',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // Lista de destinos ou mensagem de "nada encontrado".
          if (filtrados.isEmpty)
            const Padding(
              padding: EdgeInsets.all(48),
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.search_off, size: 48, color: Colors.grey),
                    SizedBox(height: 12),
                    Text('Nenhum destino encontrado.'),
                  ],
                ),
              ),
            )
          else
            for (final destino in filtrados)
              DestinoCard(
                destino: destino,
                onTap: () => _abrirDetalhe(destino),
              ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
