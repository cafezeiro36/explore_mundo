# Explore Mundo 🌎

Aplicativo móvel desenvolvido em **Flutter** para a agência de viagens fictícia
**Explore Mundo**, como Trabalho Prático da disciplina **DGT2812 – Desenvolvimento
de Aplicativos Móveis com Flutter**.

O app permite que o usuário explore destinos, faça uma pesquisa rápida, consulte
pacotes e veja detalhes (avaliações, localização e descrição) de cada destino.

---

## ✨ Funcionalidades

- **Banner de Destaque** interativo, construído com o widget `Stack` (texto sobreposto à imagem).
- **Barra de Navegação** (AppBar + menu lateral *Drawer*) com as seções Destinos, Pacotes, Contato e Sobre nós.
- **Pesquisa Rápida** que filtra os destinos em tempo real por nome, local ou categoria.
- **Lista de destinos** rolável usando `ListView`, com cards visuais.
- **Tela de detalhes** com Seção de Título, Seção de Botões (Ligar / Rota / Compartilhar) e Seção de Texto.
- Navegação entre telas com `Navigator`.

---

## 🧩 Widgets aplicados

Conforme as microatividades da disciplina:

| Widget | Onde é usado |
|--------|--------------|
| `MaterialApp`, `Scaffold`, `AppBar` | Estrutura base do app (`main.dart`, telas) |
| `Text`, `Icon`, `Image` | Em todas as telas |
| `Row`, `Column`, `Expanded`, `Container` | Seções de título, botões e cards |
| `ListView` | Lista de destinos e tela de detalhes |
| `ListTile` | Menu lateral (Drawer) |
| `Stack` | Banner de destaque e selo de categoria no card |
| `TextField` | Barra de pesquisa |
| `Navigator` | Abertura da tela de detalhes |

---

## 📂 Estrutura do projeto

```
explore_mundo/
├── lib/
│   ├── main.dart                  # Ponto de entrada (MaterialApp + tema)
│   ├── models/
│   │   └── destino.dart           # Modelo de dados Destino
│   ├── data/
│   │   └── destinos_data.dart     # Lista de destinos
│   ├── screens/
│   │   ├── home_screen.dart       # Tela inicial
│   │   └── destino_detalhe_screen.dart  # Tela de detalhes
│   └── widgets/
│       ├── banner_destaque.dart   # Banner (Stack)
│       ├── barra_pesquisa.dart    # Campo de pesquisa
│       ├── destino_card.dart      # Card da lista
│       ├── secao_titulo.dart      # Seção de título (Passo 5)
│       ├── secao_botoes.dart      # Seção de botões (Passo 6)
│       └── secao_texto.dart       # Seção de texto (Passo 7)
├── assets/images/                 # Imagens dos destinos
├── test/
│   └── widget_test.dart           # Testes automatizados
├── docs/
│   └── documentacao.pdf           # Documentação do projeto
└── pubspec.yaml
```

---

## ▶️ Como executar

Pré-requisitos: **Flutter SDK** instalado e um emulador (Android/iOS) ou navegador.

```bash
# 1. Instalar as dependências
flutter pub get

# 2. Verificar o ambiente
flutter doctor

# 3. Executar o aplicativo
flutter run

# (Opcional) Rodar os testes
flutter test
```

---

## 🛠️ Tecnologias

- Flutter (Dart 3, Material 3)
- Null safety

---

## 👤 Autor

Trabalho Prático individual – DGT2812.
