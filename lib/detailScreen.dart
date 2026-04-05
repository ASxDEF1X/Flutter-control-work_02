import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  final String title;
  final String description;

  const DetailScreen({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isAddedToFavorites = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Добавлена кнопка "Назад"
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Возврат на предыдущий экран
          },
        ),
        title: Text(widget.title),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.description,
              style: const TextStyle(fontSize: 16),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _isAddedToFavorites = true;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isAddedToFavorites ? Colors.green : Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                // Обновленный child кнопки: иконка + текст
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Иконка сердечка меняется в зависимости от состояния
                    Icon(
                      _isAddedToFavorites ? Icons.favorite : Icons.favorite_border,
                      color: Colors.white, // Цвет иконки
                    ),
                    const SizedBox(width: 8), // Отступ между иконкой и текстом
                    Text(
                      _isAddedToFavorites ? 'Добавлено в избранное' : 'Добавить в избранное',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}