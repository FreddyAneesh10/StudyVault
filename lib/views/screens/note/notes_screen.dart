import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:study_vault/core/constants/app_colors.dart';
import 'package:study_vault/views/widgets/custom_app_bar_widget.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:study_vault/views/widgets/custom_dialg_widget.dart';

import '../../../core/constants/app_images.dart';
import '../../../core/utils/snack_bar_utils.dart';
import '../../../models/note_model.dart';
import '../../../core/routes/app_routes.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(
        title: Align(
          alignment: AlignmentDirectional.topStart,
          child: Row(
            children: [
              Image.asset(
                'assets/images/tool.png',
                height: 30,
                color: AppColors.yellow,
              ),
              SizedBox(width: 5),
              Text(
                "StudyVault",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.yellow,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        action: const Icon(Icons.search),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.yellow,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: AppColors.black, size: 30),
        onPressed: () {
          context.push(AppRoutes.addEditNoteScreen);
        },
      ),
      body: ValueListenableBuilder<Box<NoteModel>>(
        valueListenable: Hive.box<NoteModel>('notesBox').listenable(),
        builder: (context, box, _) {
          if (box.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.idea,
                    color: AppColors.white70,
                    height: 100,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Notes you add appear here",
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppColors.white70),
                  ),
                ],
              ),
            );
          }
          final notes = box.values.toList();
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
            child: MasonryGridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return GestureDetector(
                  onTap: () {
                    context.go(
                      AppRoutes.addEditNoteScreen,
                      extra: {'note': note, 'index': index},
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        Text(
                          note.subject,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          note.title,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          note.description,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.white70,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: IconButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (dialogContext) => CustomDialogWidget(
                                  title: "Delete Note",
                                  description:
                                      "Are you sure you want to delete this note?",
                                  confirmText: "Delete",
                                  onConfirm: () {
                                    box.deleteAt(index);
                                    SnackBarUtils.showSuccess(
                                      context,
                                      'Note deleted successfully',
                                    );
                                  },
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.delete_outline,
                              color: AppColors.white70,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
