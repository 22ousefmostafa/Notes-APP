import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:notes_app/features/notes/data/note_dao.dart';
import 'package:notes_app/features/notes/data/note_entity.dart';
import 'package:notes_app/features/notes/data/notes_repository.dart';
import 'package:notes_app/main.dart';

class _InMemoryNoteDao implements NoteDao {
  final List<NoteEntity> _notes = [];
  final StreamController<List<NoteEntity>> _controller =
      StreamController<List<NoteEntity>>.broadcast();

  List<NoteEntity> _sorted() {
    final items = List<NoteEntity>.from(_notes);
    items.sort((a, b) {
      final byUpdated = b.updatedAt.compareTo(a.updatedAt);
      if (byUpdated != 0) return byUpdated;
      return b.createdAt.compareTo(a.createdAt);
    });
    return items;
  }

  void _emit() {
    _controller.add(_sorted());
  }

  @override
  Future<void> deleteAllNotes() async {
    _notes.clear();
    _emit();
  }

  @override
  Future<void> deleteNote(NoteEntity note) async {
    _notes.removeWhere((item) => item.id == note.id);
    _emit();
  }

  @override
  Future<List<NoteEntity>> getAllNotes() async => _sorted();

  @override
  Future<int> insertNote(NoteEntity note) async {
    final nextId = _notes.isEmpty
        ? 1
        : _notes
                .map((item) => item.id ?? 0)
                .reduce((current, next) => current > next ? current : next) +
            1;
    _notes.add(note.copyWith(id: note.id ?? nextId));
    _emit();
    return note.id ?? nextId;
  }

  @override
  Future<void> insertNotes(List<NoteEntity> notes) async {
    for (final note in notes) {
      _notes.removeWhere((item) => item.id == note.id);
      _notes.add(note);
    }
    _emit();
  }

  @override
  Future<void> updateNote(NoteEntity note) async {
    final index = _notes.indexWhere((item) => item.id == note.id);
    if (index == -1) return;
    _notes[index] = note;
    _emit();
  }

  @override
  Stream<List<NoteEntity>> watchNotes() async* {
    yield _sorted();
    yield* _controller.stream;
  }
}

void main() {
  testWidgets('Notes screen renders', (WidgetTester tester) async {
    final repository = NotesRepository(dao: _InMemoryNoteDao());
    await repository.initialize();

    await tester.pumpWidget(MyApp(repository: repository));
    await tester.pumpAndSettle();

    expect(find.text('All Notes'), findsOneWidget);
    expect(find.text('Add Note'), findsOneWidget);
  });
}
