import 'package:floor/floor.dart';

import 'note_entity.dart';

@dao
abstract class NoteDao {
  @Query('SELECT * FROM NoteEntity ORDER BY updatedAt DESC, createdAt DESC')
  Stream<List<NoteEntity>> watchNotes();

  @Query('SELECT * FROM NoteEntity ORDER BY updatedAt DESC, createdAt DESC')
  Future<List<NoteEntity>> getAllNotes();

  @insert
  Future<int> insertNote(NoteEntity note);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertNotes(List<NoteEntity> notes);

  @update
  Future<void> updateNote(NoteEntity note);

  @delete
  Future<void> deleteNote(NoteEntity note);

  @Query('DELETE FROM NoteEntity')
  Future<void> deleteAllNotes();
}
