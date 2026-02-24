import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_vault/views/screens/auth/auth_screen.dart';
import 'package:study_vault/views/screens/note/add_edit_note_screen.dart';
import 'package:study_vault/views/screens/note/notes_screen.dart';
import 'package:study_vault/views/screens/note/splash_screen.dart';
import 'package:study_vault/models/note_model.dart';
import 'app_routes.dart';

class AppGoRouter {
  static bool isLoggedIn = false;
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splashScreen,
    routes: [
      GoRoute(
        path: AppRoutes.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.authScreen,
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: AppRoutes.notesScreen,
        builder: (context, state) => const NotesScreen(),
      ),
      GoRoute(
        path: AppRoutes.addEditNoteScreen,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;

          final NoteModel? note = extra != null
              ? extra['note'] as NoteModel?
              : null;
          final int? index = extra != null ? extra['index'] as int? : null;

          return AddEditNoteScreen(note: note, index: index);
        },
      ),
    ],
    errorBuilder: (context, state) =>
        const Scaffold(body: Center(child: Text('Route not found'))),
  );
}
