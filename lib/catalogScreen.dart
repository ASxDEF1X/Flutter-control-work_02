import 'package:flutter/material.dart';
import 'detailScreen.dart'; // Подключаем детальный экран для перехода

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Каталог'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          final String itemTitle = 'Item ${index + 1}';
          final String itemDescription = 'Описание элемента ${index + 1}';

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ListTile(
              leading: const Icon(Icons.shopping_bag, color: Colors.red),
              title: Text(itemTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(itemDescription),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      title: itemTitle,
                      description: '$itemDescription.',
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}