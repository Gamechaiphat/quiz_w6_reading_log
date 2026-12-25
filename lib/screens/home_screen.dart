import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// Home: shows the reading log and owns the list of books.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // The only copy of the list. Other screens get or return a single Book.
  final List<Book> _books = [];

  Future<void> _openAdd() async {
    final newBook = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted) return;
    if (newBook == null) return; // Back was pressed
    setState(() => _books.add(newBook));
  }

  Future<void> _openDetail(Book book) async {
    final finished = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted) return;
    if (finished != true) return; // Back was pressed
    setState(() => book.finished = true);
  }

  @override
  Widget build(BuildContext context) {
    // Counted from the list on every build, so it can never be out of date.
    final finishedCount = _books.where((b) => b.finished).length;

    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text('อ่านจบ $finishedCount/${_books.length} เล่ม'),
          ),
          Expanded(
            child: _books.isEmpty
                ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                : ListView.builder(
                    // Room at the bottom so the FAB never covers the last row.
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: _books.length,
                    itemBuilder: (_, i) => _BookRow(
                      book: _books[i],
                      onTap: () => _openDetail(_books[i]),
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        tooltip: 'เพิ่มหนังสือ',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _BookRow extends StatelessWidget {
  const _BookRow({required this.book, required this.onTap});

  final Book book;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            CircleAvatar(child: Text('${book.pages}')),
            const SizedBox(width: 12),
            // Expanded limits the width, so a long title wraps.
            Expanded(
              child: Text(
                book.title,
                style: book.finished
                    ? const TextStyle(decoration: TextDecoration.lineThrough)
                    : null,
              ),
            ),
            const SizedBox(width: 12),
            Icon(book.finished ? Icons.check_circle : Icons.menu_book),
          ],
        ),
      ),
    );
  }
}
