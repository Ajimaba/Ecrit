import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/note.dart';

class NotesProvider with ChangeNotifier {
  late Box<Note> _notesBox;
  List<Note> _notes = [];

  List<Note> get notes => _notes;

  Future<void> initialize() async {
    _notesBox = await Hive.openBox<Note>('notes');
    _loadNotes();
  }

  void _loadNotes() {
    _notes = _notesBox.values.toList();
    notifyListeners();
  }

  Future<void> addNote(Note note) async {
    await _notesBox.put(note.id, note);
    _loadNotes();
  }

  Future<void> updateNote(Note note) async {
    final index = _notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      _notes[index] = note;
      await _notesBox.put(note.id, note);
      notifyListeners();
    }
  }

  Future<void> deleteNote(String id) async {
    await _notesBox.delete(id);
    _loadNotes();
  }

  Future<void> reorderNotes(List<Note> reorderedNotes) async {
    // Clear the box and save the notes in the new order
    await _notesBox.clear();
    for (final note in reorderedNotes) {
      await _notesBox.put(note.id, note);
    }
    _notes = reorderedNotes;
    notifyListeners();
  }

  List<Note> searchNotes(String query) {
    if (query.isEmpty) {
      return _notes;
    }
    final lowercaseQuery = query.toLowerCase();
    return _notes.where((note) {
      return note.title.toLowerCase().contains(lowercaseQuery) ||
          note.content.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  @override
  void dispose() {
    _notesBox.close();
    super.dispose();
  }
}
