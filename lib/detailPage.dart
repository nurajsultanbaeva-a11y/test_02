import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final String title;
  final String description;

  const DetailPage({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              widget.description,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isFavorite ? Colors.green : Colors.blue,
                ),
                onPressed: () {
                  setState(() {
                    isFavorite = true;
                  });
                },
                child: Text(
                  isFavorite
                      ? 'Добавлено в избранное'
                      : 'Добавить в избранное',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}