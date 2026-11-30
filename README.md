# ExploraAPI

Aplicativo desenvolvido em Flutter para a disciplina de Análise de Sistemas, com o objetivo de consumir uma API pública e apresentar informações em formato de catálogo de produtos.

## Tecnologias utilizadas

- Flutter
- Dart
- API REST
- HTTP
- Material Design

## API utilizada

DummyJSON:
https://dummyjson.com/products?limit=10

A API fornece informações de produtos, como nome, imagem, categoria, descrição, preço e avaliação.

## Funcionalidades

- Listagem de 10 produtos consumidos da API.
- Exibição das imagens e informações dos produtos.
- Pesquisa por nome.
- Filtro por categoria.
- Sistema de favoritos.
- Tela de detalhes dos produtos.
- Exibição de preço, avaliação e descrição.
- Atualização da listagem.
- Tratamento de carregamento e erros da API.

## Organização do projeto

lib/
- main.dart
- models/
    - item.dart
- services/
    - api_service.dart
- screens/
    - lista_screen.dart
    - detalhe_screen.dart

## Como executar o projeto

1. Instale o Flutter e configure o Android Studio.
2. Abra a pasta do projeto.
3. Execute o comando:

   flutter pub get

4. Inicie o aplicativo com:

   flutter run

## Desenvolvedor

Projeto acadêmico desenvolvido por Guilherme Kross.