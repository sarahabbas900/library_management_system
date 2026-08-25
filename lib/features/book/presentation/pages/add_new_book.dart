import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_management_system/core/injection.dart';
import 'package:library_management_system/features/author/presentation/cubit/author_cubit.dart';
import 'package:library_management_system/features/author/presentation/cubit/author_state.dart';
import 'package:library_management_system/features/book/presentation/cubit/book_cubit.dart';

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
    // Load authors when the page opens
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
    // return BlocListener<BookCubit, BookState>(
    //   bloc: _bookCubit, // use the same instance from getIt
    //   listener: (context, state) {
    //     if (state is BookLoaded) {
    //       // When BookLoaded is emitted (after successful save + reload), show success
    //       ScaffoldMessenger.of(context).showSnackBar(
    //         const SnackBar(content: Text('Book added successfully!')),
    //       );
    //       Navigator.pop(context); // go back to previous screen
    //     } else if (state is BookError) {
    //       // Show error message
    //       ScaffoldMessenger.of(
    //         context,
    //       ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
    //     }
    //   },
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Book')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------- Book Title ----------
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Book Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a book title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // ---------- Author Dropdown ----------
              BlocBuilder<AuthorCubit, AuthorState>(
                bloc: _authorCubit, // explicit cubit instance
                builder: (context, state) {
                  if (state is AuthorLoading) {
                    return DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Author',
                        border: OutlineInputBorder(),
                      ),
                      items: [],
                      onChanged: null,
                      hint: Text('Loading authors...'),
                    );
                  } else if (state is AuthorLoaded) {
                    final authors = state.authors;

                    if (authors.isEmpty) {
                      return DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          labelText: 'Author',
                          border: OutlineInputBorder(),
                        ),
                        items: [],
                        onChanged: null,
                        hint: Text('No authors available'),
                      );
                    }
                    return DropdownButtonFormField<String>(
                      value: _selectedAuthorId,
                      decoration: const InputDecoration(
                        labelText: 'Author',
                        border: OutlineInputBorder(),
                      ),
                      items: authors.map((author) {
                        return DropdownMenuItem<String>(
                          value: author.id.toString(),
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
                    );
                  } else {
                    return DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Author',
                        border: OutlineInputBorder(),
                      ),
                      items: [],
                      onChanged: null,
                      hint: Text('Select an author'),
                    );
                  }
                },
              ),
              const SizedBox(height: 16),

              // ---------- Publish Year ----------
              TextFormField(
                controller: _yearController,
                decoration: const InputDecoration(
                  labelText: 'Publish Year',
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
                    final year = int.tryParse(_yearController.text.trim()) ?? 0;
                    final authorId = int.tryParse(_selectedAuthorId ?? '');

                    // Additional check for author (should already be validated)
                    if (authorId == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please select an author'),
                        ),
                      );
                      return;
                    }

                    // Call the addBook method on BookCubit
                    _bookCubit.addBook(title, authorId, year);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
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
    );
  }
}
