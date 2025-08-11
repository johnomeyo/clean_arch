import 'package:crud/faetures/posts/data/models/unicorn_model.dart';
import 'package:flutter/material.dart';

class UnicornDetailPage extends StatelessWidget {
  final Unicorn unicorn;

  const UnicornDetailPage({super.key, required this.unicorn, });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(unicorn.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Name: ${unicorn.name}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Color: ${unicorn.color}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              'ID: ${unicorn.id ?? 'N/A'}',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}