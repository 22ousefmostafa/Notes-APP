import 'note_dao.dart';
import 'note_entity.dart';

class NotesRepository {
  NotesRepository({required NoteDao dao}) : _dao = dao;

  final NoteDao _dao;

  Future<void> initialize() async {}

  Stream<List<NoteEntity>> watchNotes() => _dao.watchNotes();

  Future<void> addNote(
    String content, {
    required double latitude,
    required double longitude,
    String? address,
    String? governorate,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await _dao.insertNote(
      NoteEntity(
        content: content.trim(),
        createdAt: now,
        updatedAt: now,
        latitude: latitude,
        longitude: longitude,
        address: address,
        governorate: governorate,
      ),
    );
  }

  Future<void> updateNote(NoteEntity current, String newContent) async {
    if (current.id == null) return;
    await _dao.updateNote(
      current.copyWith(
        content: newContent.trim(),
        updatedAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  Future<void> deleteNote(NoteEntity note) async {
    if (note.id == null) return;
    await _dao.deleteNote(note);
  }

  Future<void> deleteAllNotes() async {
    await _dao.deleteAllNotes();
  }

  Future<List<NoteEntity>> getNotesSnapshot() async => _dao.getAllNotes();

  Future<void> restoreNote(NoteEntity note) async {
    if (note.id == null) return;
    await _dao.insertNotes([note]);
  }

  Future<void> restoreAllNotes(List<NoteEntity> notes) async {
    final validNotes = notes.where((note) => note.id != null).toList();
    if (validNotes.isEmpty) return;
    await _dao.insertNotes(validNotes);
  }
}
