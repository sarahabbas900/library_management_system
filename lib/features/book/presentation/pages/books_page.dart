import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:library_management_system/features/book/presentation/cubit/book_cubit.dart';
import 'package:library_management_system/features/book/presentation/cubit/book_state.dart';
import 'package:library_management_system/features/book/presentation/pages/add_new_book.dart';

class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNewBookPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Library Catalog',
              style: TextStyle(color: Colors.purple),
            ),
            const Text(
              'Internal Resources',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.search, color: Colors.purple),
          SizedBox(width: 16),
        ],
      ),
      body: BlocBuilder<BookCubit, BookState>(
        builder: (context, state) {
          if (state is BookLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is BookError) {
            return Center(
              child: Text(
                "Something went wrong ${state.message}",
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else if (state is BookLoaded) {
            final books = state.books;
            return ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),

                  child: ListTile(
                    title: Text(book.title),
                    subtitle: Text(
                      "${book.publishYear} - ${book.authorName ?? 'Unknown Author'}",
                    ),
                  ),
                );
              },
            );
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}
