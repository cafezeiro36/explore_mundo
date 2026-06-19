import 'package:flutter/material.dart';

/// Banner de Destaque da tela inicial.
///
/// Demonstra o uso do widget [Stack] (Microatividade 5), empilhando um
/// texto sobre a imagem. O banner é interativo: ao ser tocado, dispara
/// a ação recebida em [onTap].
class BannerDestaque extends StatelessWidget {
  final VoidCallback onTap;

  const BannerDestaque({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          // Camada de baixo: a imagem do banner.
          Image.asset(
            'assets/images/banner.jpg',
            width: double.infinity,
            height: 220,
            fit: BoxFit.cover,
          ),
          // Camada de cima: gradiente escuro para dar contraste ao texto.
          Container(
            width: double.infinity,
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.center,
                colors: [Colors.black54, Colors.transparent],
              ),
            ),
          ),
          // Camada de cima: texto posicionado sobre a imagem.
          Positioned(
            left: 24,
            bottom: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Ofertas em destaque',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Toque para explorar nossos destinos',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
