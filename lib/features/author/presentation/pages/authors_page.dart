import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:library_management_system/features/author/presentation/cubit/author_cubit.dart';
import 'package:library_management_system/features/author/presentation/cubit/author_state.dart';

class AuthorsPage extends StatelessWidget {
  AuthorsPage({super.key});
  final AuthorCubit _cubit = GetIt.I.get<AuthorCubit>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 238, 235, 226),
      appBar: AppBar(
        title: Text("Authors", style: const TextStyle(color: Colors.purple)),
        actions: [const Icon(Icons.search, color: Colors.purple)],
      ),
      body: BlocBuilder<AuthorCubit, AuthorState>(
        bloc: _cubit,
        builder: (context, state) {
          if (state is AuthorLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is AuthorError) {
            return Center(
              child: Text(
                "Something went wrong ${state.message}",
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else if (state is AuthorLoaded) {
            final authors = state.authors;
            return ListView.builder(
              itemCount: authors.length,
              itemBuilder: (context, index) {
                final author = authors[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),

                  child: ListTile(
                    title: Text(author.name),
                    subtitle: Text("${author.bookCount} books"),
                  ),
                );
              },
            );
          } else {
            return const SizedBox();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              final controller = TextEditingController();
              return AlertDialog(
                title: const Text("Add Author"),
                content: TextField(
                  controller: controller,
                  decoration: const InputDecoration(hintText: "Author Name"),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      final value = controller.text.trim();
                      if (value.isNotEmpty) {
                        _cubit.addAuthor(value); // 👈 use the same cubit
                        Navigator.of(context).pop();
                      }
                    },
                    child: const Text("Add"),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text("Cancel"),
                  ),
                ],
              );
            },
          );
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}
