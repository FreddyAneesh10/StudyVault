import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/note_model.dart';

class NoteController extends ChangeNotifier {
  final Box<NoteModel> _box = Hive.box<NoteModel>('notesBox');

  List<NoteModel> get notes => _box.values.toList();

  void addNote(NoteModel note) {
    _box.add(note);
    notifyListeners();
  }

  void updateNote(int index, NoteModel note) {
    _box.putAt(index, note);
    notifyListeners();
  }

  void deleteNote(int index) {
    _box.deleteAt(index);
    notifyListeners();
  }
}