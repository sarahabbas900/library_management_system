import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_management_system/core/injection.dart';
import 'package:library_management_system/features/author/presentation/cubit/author_cubit.dart';
import 'package:library_management_system/features/author/presentation/pages/authors_page.dart';
import 'package:library_management_system/features/author/presentation/pages/bottom_navigation.dart';
import 'package:library_management_system/features/book/presentation/cubit/book_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://eyyabwuzlxetboldkhzw.supabase.co',
    anonKey: 'sb_publishable_zu_T3_P2zdmIfNz1lMCisw_GkpaDA6c',
  );
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MultiBlocProvider(
        providers: [
          BlocProvider<AuthorCubit>(create: (context) => getIt<AuthorCubit>()),
          BlocProvider<BookCubit>(create: (context) => getIt<BookCubit>()),
        ],
        child: BottomNavigation(),
      ),
    );
  }
}
