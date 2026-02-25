import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/notes/data/app_database.dart';
import 'features/notes/data/notes_repository.dart';
import 'features/notes/presentation/screens/notes_list_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = await $FloorAppDatabase
      .databaseBuilder('notes_app.db')
      .build();
  final repository = NotesRepository(dao: database.noteDao);
  await repository.initialize();

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository});

  final NotesRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes App',
      theme: AppTheme.darkTheme(),
      home: NotesListScreen(repository: repository),
    );
  }
}
