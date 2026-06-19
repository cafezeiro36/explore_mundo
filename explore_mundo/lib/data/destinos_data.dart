import '../models/destino.dart';

/// Lista de destinos exibida no aplicativo.
///
/// Em uma aplicação real esses dados viriam de uma API ou banco de dados;
/// aqui eles ficam fixos para focar na construção da interface (UI).
const List<Destino> destinos = [
  Destino(
    nome: 'Rio de Janeiro',
    local: 'Cristo Redentor, Brasil',
    imagem: 'assets/images/rio.jpg',
    estrelas: 4.8,
    avaliacoes: 1245,
    preco: 'R\$ 1.890',
    categoria: 'Cidade',
    descricao:
        'A Cidade Maravilhosa reúne praias famosas, o Pão de Açúcar e o '
        'Cristo Redentor, uma das Sete Maravilhas do Mundo Moderno. O pacote '
        'inclui passeio de teleférico, city tour por Copacabana e Ipanema e '
        'a subida ao Corcovado para apreciar a vista de 360 graus da cidade.',
  ),
  Destino(
    nome: 'Salvador',
    local: 'Pelourinho, Bahia',
    imagem: 'assets/images/salvador.jpg',
    estrelas: 4.7,
    avaliacoes: 982,
    preco: 'R\$ 1.450',
    categoria: 'Cidade',
    descricao:
        'A primeira capital do Brasil encanta com o casario colonial colorido '
        'do Pelourinho, a culinária baiana e o som dos tambores nas ruas. O '
        'roteiro inclui visita à Igreja do Bonfim, passeio pela Baía de Todos '
        'os Santos e degustação de acarajé e moqueca à beira-mar.',
  ),
  Destino(
    nome: 'Gramado',
    local: 'Serra Gaúcha, Rio Grande do Sul',
    imagem: 'assets/images/gramado.jpg',
    estrelas: 4.9,
    avaliacoes: 1530,
    preco: 'R\$ 2.100',
    categoria: 'Natureza',
    descricao:
        'No coração da Serra Gaúcha, Gramado oferece um clima europeu com '
        'arquitetura típica, chocolate artesanal e paisagens de montanha. O '
        'pacote contempla o Lago Negro, a Rua Coberta, vinícolas do Vale dos '
        'Vinhedos e, no inverno, a famosa decoração do Natal Luz.',
  ),
  Destino(
    nome: 'Fernando de Noronha',
    local: 'Morro Dois Irmãos, Pernambuco',
    imagem: 'assets/images/noronha.jpg',
    estrelas: 5.0,
    avaliacoes: 876,
    preco: 'R\$ 4.300',
    categoria: 'Praia',
    descricao:
        'Um arquipélago paradisíaco com águas cristalinas, vida marinha '
        'exuberante e algumas das praias mais bonitas do mundo. O roteiro '
        'inclui mergulho na Baía dos Porcos, passeio de barco para observar '
        'golfinhos e a trilha até o mirante do Morro Dois Irmãos.',
  ),
  Destino(
    nome: 'Paris',
    local: 'Torre Eiffel, França',
    imagem: 'assets/images/paris.jpg',
    estrelas: 4.6,
    avaliacoes: 2410,
    preco: 'R\$ 8.750',
    categoria: 'Internacional',
    descricao:
        'A Cidade Luz combina arte, gastronomia e romance em cada esquina. O '
        'pacote internacional inclui a subida à Torre Eiffel, visita guiada ao '
        'Museu do Louvre, passeio de barco pelo Rio Sena e tempo livre para '
        'explorar Montmartre e os cafés históricos da capital francesa.',
  ),
];
