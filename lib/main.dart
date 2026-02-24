import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:study_vault/core/routes/app_go_router.dart';
import 'package:study_vault/core/theme/app_theme.dart';

import 'controllers/note_controller.dart';
import 'models/note_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>('notesBox');

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => NoteController())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Study Vault',
      theme: darkThemeData,
      themeMode: ThemeMode.dark,
      routerConfig: AppGoRouter.router,
    );
  }
}
