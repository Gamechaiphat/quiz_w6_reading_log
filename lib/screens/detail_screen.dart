import 'package:flutter/material.dart';

import '../models/book.dart';

/// Detail: shows one book and pops true when the user has finished it.
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(book.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('จำนวน ${book.pages} หน้า'),
          Text(book.finished ? 'สถานะ: จบเล่ม' : 'สถานะ: กำลังอ่าน'),
          const SizedBox(height: 24),
          FilledButton(
            // A finished book cannot be finished again, so the button is off.
            onPressed: book.finished
                ? null
                : () => Navigator.pop(context, true),
            child: const Text('อ่านจบแล้ว'),
          ),
        ],
      ),
    );
  }
}
