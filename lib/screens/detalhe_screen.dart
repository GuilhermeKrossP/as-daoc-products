import 'package:flutter/material.dart';
import '../models/item.dart';

class DetalheScreen extends StatefulWidget {
  final Item item;
  final bool favorito;
  final VoidCallback onFavoritoAlterado;

  const DetalheScreen({
    super.key,
    required this.item,
    required this.favorito,
    required this.onFavoritoAlterado,
  });

  @override
  State<DetalheScreen> createState() => _DetalheScreenState();
}

class _DetalheScreenState extends State<DetalheScreen> {
  final Color grafite = const Color(0xFF252D35);
  final Color azulPetroleo = const Color(0xFF267C80);
  final Color fundo = const Color(0xFFF2F4F5);

  late bool favoritoAtual;

  @override
  void initState() {
    super.initState();
    favoritoAtual = widget.favorito;
  }

  void alterarFavorito() {
    setState(() {
      favoritoAtual = !favoritoAtual;
    });

    widget.onFavoritoAlterado();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Scaffold(
      backgroundColor: fundo,
      appBar: AppBar(
        backgroundColor: grafite,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Detalhes do produto',
          style: TextStyle(fontSize: 18),
        ),
        actions: [
          IconButton(
            tooltip: favoritoAtual
                ? 'Remover dos favoritos'
                : 'Adicionar aos favoritos',
            icon: Icon(
              favoritoAtual
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: favoritoAtual
                  ? Colors.redAccent
                  : Colors.white,
            ),
            onPressed: alterarFavorito,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 300,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Colors.grey.shade200,
                ),
              ),
              child: Image.network(
                item.image,
                fit: BoxFit.contain,
                loadingBuilder: (
                    context,
                    child,
                    loadingProgress,
                    ) {
                  if (loadingProgress == null) {
                    return child;
                  }

                  return Center(
                    child: CircularProgressIndicator(
                      color: azulPetroleo,
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.image_not_supported,
                    size: 70,
                    color: Colors.grey,
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: azulPetroleo.withAlpha(25),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                item.category.toUpperCase(),
                style: TextStyle(
                  color: azulPetroleo,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                  letterSpacing: 1,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              item.title,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: grafite,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              'US\$ ${item.price.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 29,
                fontWeight: FontWeight.bold,
                color: azulPetroleo,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ...List.generate(5, (index) {
                  return Icon(
                    index < item.rating.round()
                        ? Icons.star
                        : Icons.star_border,
                    color: Colors.amber,
                    size: 23,
                  );
                }),
                const SizedBox(width: 8),
                Text(
                  item.rating.toStringAsFixed(1),
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: grafite,
                  ),
                ),
                const Text(
                  ' / 5,0',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 28),
            Text(
              'Descrição do produto',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: grafite,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                item.description,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.6,
                  color: grafite,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Icon(
                  Icons.qr_code,
                  color: azulPetroleo,
                ),
                const SizedBox(width: 8),
                Text(
                  'Código do produto: ${item.id}',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: alterarFavorito,
                icon: Icon(
                  favoritoAtual
                      ? Icons.favorite
                      : Icons.favorite_border,
                ),
                label: Text(
                  favoritoAtual
                      ? 'Remover dos favoritos'
                      : 'Adicionar aos favoritos',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: grafite,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}