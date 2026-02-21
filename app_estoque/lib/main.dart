import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() => runApp(const MeuApp());

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF005CAA), // Azul Moura
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF005CAA)),
        useMaterial3: true,
      ),
      home: const TelaEstoque(),
    );
  }
}

class TelaEstoque extends StatefulWidget {
  const TelaEstoque({super.key});

  @override
  State<TelaEstoque> createState() => _TelaEstoqueState();
}

class _TelaEstoqueState extends State<TelaEstoque> {
  List produtos = [];
  final String apiUrl = 'http://localhost:3000/produtos';

  @override
  void initState() {
    super.initState();
    buscarProdutos();
  }

  // LER (GET)
  Future<void> buscarProdutos() async {
    final resposta = await http.get(Uri.parse(apiUrl));
    if (resposta.statusCode == 200) {
      setState(() => produtos = json.decode(resposta.body));
    }
  }

  // DELETAR (DELETE)
  Future<void> deletarProduto(int id) async {
    await http.delete(Uri.parse('$apiUrl/$id'));
    buscarProdutos();
  }

  // CRIAR E ATUALIZAR (POST / PUT)
  Future<void> salvarProduto(int? id, String nome, int qtde) async {
    final headers = {'Content-Type': 'application/json'};
    final body = json.encode({'nome': nome, 'quantidade': qtde});

    if (id == null) {
      await http.post(Uri.parse(apiUrl), headers: headers, body: body);
    } else {
      await http.put(Uri.parse('$apiUrl/$id'), headers: headers, body: body);
    }
    buscarProdutos();
  }

  // FORMULÁRIO (Modal)
  void mostrarFormulario([Map? produto]) {
    final nomeController = TextEditingController(text: produto?['nome'] ?? '');
    final qtdeController = TextEditingController(text: produto?['quantidade']?.toString() ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: 20, left: 20, right: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(produto == null ? 'Nova Bateria' : 'Editar Bateria', 
                 style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(labelText: 'Nome', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: qtdeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Quantidade', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
              onPressed: () {
                salvarProduto(produto?['id'], nomeController.text, int.tryParse(qtdeController.text) ?? 0);
                Navigator.of(context).pop();
              },
              child: const Text('Salvar'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Estoque Moura 🔋', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF005CAA),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: produtos.length,
        itemBuilder: (context, index) {
          final prod = produtos[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              leading: const CircleAvatar(
                backgroundColor: Colors.greenAccent,
                child: Icon(Icons.battery_charging_full, color: Colors.black87),
              ),
              title: Text(prod['nome'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              subtitle: Text('Quantidade: ${prod['quantidade']}', style: TextStyle(color: Colors.grey[700])),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => mostrarFormulario(prod), // Chama Editar
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => deletarProduto(prod['id']), // Chama Deletar
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => mostrarFormulario(), // Chama Criar
        label: const Text('Adicionar'),
        icon: const Icon(Icons.add),
        backgroundColor: const Color(0xFF005CAA),
        foregroundColor: Colors.white,
      ),
    );
  }
}