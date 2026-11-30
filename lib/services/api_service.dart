
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/item.dart';

class ApiService {
  final String url = 'https://dummyjson.com/products?limit=10';

  Future<List<Item>> buscarProdutos() async {
    final resposta = await http.get(Uri.parse(url));

    if (resposta.statusCode == 200) {
      final dados = jsonDecode(resposta.body);

      final List produtos = dados['products'];

      return produtos.map((produto) {
        return Item.fromJson(produto);
      }).toList();
    } else {
      throw Exception('Erro ao carregar os produtos');
    }
  }
}
