import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_management_system/core/injection.dart';
import 'package:library_management_system/features/author/presentation/cubit/author_cubit.dart';
import 'package:library_management_system/features/author/presentation/cubit/author_state.dart';
import 'package:library_management_system/features/book/presentation/cubit/book_cubit.dart';
import 'package:library_management_system/features/book/presentation/cubit/book_state.dart';

class AddNewBookPage extends StatefulWidget {
  const AddNewBookPage({super.key});

  @override
  State<AddNewBookPage> createState() => _AddNewBookPageState();
}

class _AddNewBookPageState extends State<AddNewBookPage> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedAuthorId;
  final _titleController = TextEditingController();
  final _yearController = TextEditingController();

  final AuthorCubit _authorCubit = getIt<AuthorCubit>();
  final BookCubit _bookCubit = getIt<BookCubit>();

  @override
  void initState() {
    super.initState();

    _authorCubit.getAuthors();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BookCubit, BookState>(
      bloc: _bookCubit, // use the same instance from getIt
      listener: (context, state) {
        if (state is BookSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Book added successfully!')),
          );
          Navigator.pop(context);
        } else if (state is BookError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Add New Book',
            style: TextStyle(color: Colors.purple),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---------- Book Title ----------
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Book Title"),
                    TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a book title';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // ---------- Author Dropdown ----------
                BlocBuilder<AuthorCubit, AuthorState>(
                  bloc: _authorCubit, // explicit cubit instance
                  builder: (context, state) {
                    if (state is AuthorLoading) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Author Dropdown"),
                          DropdownButtonFormField<String>(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                            items: [],
                            onChanged: null,
                            hint: Text('Loading authors...'),
                          ),
                        ],
                      );
                    } else if (state is AuthorLoaded) {
                      final authors = state.authors;

                      if (authors.isEmpty) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Author Dropdown"),
                            DropdownButtonFormField<String>(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                              ),
                              items: [],
                              onChanged: null,
                              hint: Text('No authors available'),
                            ),
                          ],
                        );
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Author Dropdown"),
                          DropdownButtonFormField<String>(
                            value: _selectedAuthorId,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                            items: authors.map((author) {
                              return DropdownMenuItem<String>(
                                value: author.id,
                                child: Text(author.name),
                              );
                            }).toList(),
                            onChanged: (newValue) {
                              setState(() {
                                _selectedAuthorId = newValue;
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please select an author';
                              }
                              return null;
                            },
                          ),
                        ],
                      );
                    } else {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Author Dropdown"),
                          DropdownButtonFormField<String>(
                            decoration: InputDecoration(
                              labelText: 'Author',
                              border: OutlineInputBorder(),
                            ),
                            items: [],
                            onChanged: null,
                            hint: Text('Select an author'),
                          ),
                        ],
                      );
                    }
                  },
                ),
                const SizedBox(height: 16),

                // ---------- Publish Year ----------
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Publish Year"),
                    TextFormField(
                      controller: _yearController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter the publish year';
                        }
                        if (int.tryParse(value) == null) {
                          return 'Please enter a valid year (e.g., 2024)';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // ---------- Save Button ----------
                ElevatedButton(
                  onPressed: () {
                    print(
                      '_selectedAuthorId before validation: $_selectedAuthorId',
                    );
                    // Validate the entire form
                    if (_formKey.currentState!.validate()) {
                      final title = _titleController.text.trim();
                      final year =
                          int.tryParse(_yearController.text.trim()) ?? 0;
                      final authorId = (_selectedAuthorId ?? '');

                      // Additional check for author (should already be validated)
                      // if (authorId == null) {
                      //   ScaffoldMessenger.of(context).showSnackBar(
                      //     const SnackBar(
                      //       content: Text('Please select an author'),
                      //     ),
                      //   );
                      //   return;
                      // }

                      // Call the addBook method on BookCubit
                      _bookCubit.addBook(title, authorId, year);
                      // Refresh books if
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    fixedSize: const Size(double.infinity, 40),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.save),
                      SizedBox(width: 8),
                      Text('Save Book'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
