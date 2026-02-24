import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:study_vault/controllers/note_controller.dart';
import 'package:study_vault/models/note_model.dart';
import 'package:study_vault/views/widgets/custom_text_field_widget.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/snack_bar_utils.dart';

class AddEditNoteScreen extends StatefulWidget {
  final NoteModel? note;
  final int? index;

  const AddEditNoteScreen({super.key, this.note, this.index});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  late final TextEditingController _subjectController;
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();

    _subjectController = TextEditingController(
      text: widget.note?.subject ?? '',
    );
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _descriptionController = TextEditingController(
      text: widget.note?.description ?? '',
    );
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _saveNote() {
    final noteController = Provider.of<NoteController>(context, listen: false);

    if (_subjectController.text.isEmpty || _titleController.text.isEmpty) {
      SnackBarUtils.showError(context, 'Subject and Title cannot be empty');
      return;
    }

    final newNote = NoteModel(
      subject: _subjectController.text,
      title: _titleController.text,
      description: _descriptionController.text,
      createdAt: DateTime.now(),
    );

    if (widget.note == null) {
      noteController.addNote(newNote);
      SnackBarUtils.showSuccess(context, 'Note added successfully');
    } else if (widget.index != null) {
      noteController.updateNote(widget.index!, newNote);
      SnackBarUtils.showSuccess(context, 'Note updated successfully');
    }

    if (context.mounted && context.canPop()) context.pop();
  }

  String _formatDate(DateTime date) {
    return DateFormat('dd MMMM yyyy • h:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.go(AppRoutes.notesScreen);
          },
        ),
        // title: Text(
        //   widget.note == null ? 'Add Note' : 'Edit Note',
        //   style: const TextStyle(color: AppColors.yellow),
        // ),
        actions: [
          TextButton(
            onPressed: _saveNote,
            child: Text(
              widget.note == null ? 'Save' : 'Update',
              style: TextStyle(color: AppColors.yellow, fontSize: 16),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (widget.note != null) ...[
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    _formatDate(widget.note!.createdAt),
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                  ),
                ),
              ),
            ],

            CustomTextFieldWidget(
              controller: _subjectController,
              hintText: 'Subject',
              fontSize: 25,
              hintTextSize: 25,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
            const SizedBox(height: 10),
            CustomTextFieldWidget(
              controller: _titleController,
              hintText: 'Title',
              fontSize: 20,
              hintTextSize: 20,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
            const SizedBox(height: 10),
            // Description field grows for multiline notes
            CustomTextFieldWidget(
              controller: _descriptionController,
              hintText: 'Note',
              fontSize: 15,
              hintTextSize: 15,
              keyboardType: TextInputType.multiline,
              // maxLines: null,
              // expands: true,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ],
        ),
      ),
    );
  }
}
