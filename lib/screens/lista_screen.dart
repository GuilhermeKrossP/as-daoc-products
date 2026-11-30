
import 'package:flutter/material.dart';
import '../models/item.dart';
import '../services/api_service.dart';
import 'detalhe_screen.dart';

class ListaScreen extends StatefulWidget {
  const ListaScreen({super.key});

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  late Future<List<Item>> futureProdutos;

  final Set<int> favoritos = {};

  String pesquisa = '';
  String categoriaSelecionada = 'Todas';
  bool mostrarFavoritos = false;

  final Color grafite = const Color(0xFF252D35);
  final Color azulPetroleo = const Color(0xFF267C80);
  final Color fundo = const Color(0xFFF2F4F5);

  @override
  void initState() {
    super.initState();
    futureProdutos = ApiService().buscarProdutos();
  }

  void atualizarLista() {
    setState(() {
      futureProdutos = ApiService().buscarProdutos();
    });
  }

  void alterarFavorito(int id) {
    setState(() {
      if (favoritos.contains(id)) {
        favoritos.remove(id);
      } else {
        favoritos.add(id);
      }
    });
  }

  void abrirDetalhes(Item produto) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetalheScreen(
          item: produto,
          favorito: favoritos.contains(produto.id),
          onFavoritoAlterado: () {
            alterarFavorito(produto.id);
          },
        ),
      ),
    );
  }

  String traduzirCategoria(String categoria) {
    switch (categoria.toLowerCase()) {
      case 'beauty':
        return 'Beleza';
      case 'fragrances':
        return 'Perfumes';
      case 'furniture':
        return 'Móveis';
      case 'groceries':
        return 'Mercado';
      default:
        return categoria;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fundo,
      appBar: AppBar(
        backgroundColor: grafite,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ExploraAPI',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            Text(
              'CATÁLOGO DE PRODUTOS',
              style: TextStyle(
                fontSize: 9,
                letterSpacing: 2,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Mostrar favoritos',
            icon: Icon(
              mostrarFavoritos
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: mostrarFavoritos
                  ? Colors.redAccent
                  : Colors.white,
            ),
            onPressed: () {
              setState(() {
                mostrarFavoritos = !mostrarFavoritos;
              });
            },
          ),
          IconButton(
            tooltip: 'Atualizar produtos',
            icon: const Icon(Icons.refresh),
            onPressed: atualizarLista,
          ),
          const SizedBox(width: 5),
        ],
      ),
      body: FutureBuilder<List<Item>>(
        future: futureProdutos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: azulPetroleo,
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.cloud_off,
                      size: 55,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Não foi possível carregar os produtos.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: atualizarLista,
                      child: const Text('Tentar novamente'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('Nenhum produto encontrado.'),
            );
          }

          final produtos = snapshot.data!;

          final categorias = produtos
              .map((produto) => produto.category)
              .toSet()
              .toList()
            ..sort();

          final produtosFiltrados = produtos.where((produto) {
            final correspondePesquisa = produto.title
                .toLowerCase()
                .contains(pesquisa.toLowerCase());

            final correspondeCategoria =
                categoriaSelecionada == 'Todas' ||
                    produto.category == categoriaSelecionada;

            final correspondeFavorito =
                !mostrarFavoritos ||
                    favoritos.contains(produto.id);

            return correspondePesquisa &&
                correspondeCategoria &&
                correspondeFavorito;
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
                child: TextField(
                  onChanged: (valor) {
                    setState(() {
                      pesquisa = valor;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Pesquisar produtos...',
                    hintStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: azulPetroleo,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 15,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(
                        color: Colors.grey.shade200,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(
                        color: azulPetroleo,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(
                height: 45,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    ChoiceChip(
                      label: const Text('Todas'),
                      selected: categoriaSelecionada == 'Todas',
                      selectedColor: azulPetroleo,
                      labelStyle: TextStyle(
                        color: categoriaSelecionada == 'Todas'
                            ? Colors.white
                            : grafite,
                      ),
                      onSelected: (selecionado) {
                        setState(() {
                          categoriaSelecionada = 'Todas';
                        });
                      },
                    ),
                    ...categorias.map((categoria) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: ChoiceChip(
                          label: Text(
                            traduzirCategoria(categoria),
                          ),
                          selected:
                          categoriaSelecionada == categoria,
                          selectedColor: azulPetroleo,
                          labelStyle: TextStyle(
                            color: categoriaSelecionada == categoria
                                ? Colors.white
                                : grafite,
                          ),
                          onSelected: (selecionado) {
                            setState(() {
                              categoriaSelecionada = categoria;
                            });
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      mostrarFavoritos ? 'Meus favoritos' : 'Produtos',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: grafite,
                      ),
                    ),
                    Text(
                      '${produtosFiltrados.length} encontrados',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              Expanded(
                child: produtosFiltrados.isEmpty
                    ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.inventory_2_outlined,
                        size: 55,
                        color: Colors.grey,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        mostrarFavoritos
                            ? 'Você ainda não tem favoritos.'
                            : 'Nenhum produto encontrado.',
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                )
                    : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(
                    14, 5, 14, 18,
                  ),
                  itemCount: produtosFiltrados.length,
                  itemBuilder: (context, index) {
                    final produto = produtosFiltrados[index];
                    final ehFavorito =
                    favoritos.contains(produto.id);

                    return Card(
                      color: Colors.white,
                      elevation: 1,
                      shadowColor: Colors.black12,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: Colors.grey.shade200,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => abrirDetalhes(produto),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              Container(
                                width: 95,
                                height: 105,
                                decoration: BoxDecoration(
                                  color: fundo,
                                  borderRadius:
                                  BorderRadius.circular(12),
                                ),
                                child: Image.network(
                                  produto.thumbnail,
                                  fit: BoxFit.contain,
                                  errorBuilder: (
                                      context,
                                      error,
                                      stackTrace,
                                      ) {
                                    return const Icon(
                                      Icons.image_not_supported,
                                      color: Colors.grey,
                                      size: 35,
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      produto.title,
                                      maxLines: 2,
                                      overflow:
                                      TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight:
                                        FontWeight.bold,
                                        color: grafite,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    Text(
                                      traduzirCategoria(
                                        produto.category,
                                      ),
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
                                    ),

                                    const SizedBox(height: 8),

                                    Text(
                                      'US\$ ${produto.price.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight:
                                        FontWeight.bold,
                                        color: azulPetroleo,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 17,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          produto.rating
                                              .toStringAsFixed(1),
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: grafite,
                                            fontWeight:
                                            FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              IconButton(
                                tooltip: ehFavorito
                                    ? 'Remover dos favoritos'
                                    : 'Adicionar aos favoritos',
                                icon: Icon(
                                  ehFavorito
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: ehFavorito
                                      ? Colors.redAccent
                                      : Colors.grey,
                                ),
                                onPressed: () {
                                  alterarFavorito(produto.id);
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
