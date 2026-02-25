import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shake/shake.dart';

import '../../../../core/theme/app_theme.dart';
import '../../data/note_entity.dart';
import '../../data/notes_repository.dart';
import '../utils/note_formatters.dart';
import '../utils/note_palette.dart';
import '../widgets/note_card.dart';
import 'add_note_screen.dart';
import 'edit_note_screen.dart';

class NotesListScreen extends StatefulWidget {
  const NotesListScreen({super.key, required this.repository});

  final NotesRepository repository;

  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  ShakeDetector? _shakeDetector;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) return;

    _shakeDetector = ShakeDetector.autoStart(
      onPhoneShake: _confirmDeleteAllNotes,
      shakeSlopTimeMS: 700,
      shakeThresholdGravity: 2.8,
    );
  }

  @override
  void dispose() {
    _shakeDetector?.stopListening();
    super.dispose();
  }

  Future<void> _confirmDeleteAllNotes() async {
    if (!mounted) return;

    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete all notes?'),
          content: const Text('Shaking was detected. Delete everything?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete all'),
            ),
          ],
        );
      },
    );

    if (shouldDelete != true) return;

    final deletedNotes = await widget.repository.getNotesSnapshot();
    await widget.repository.deleteAllNotes();
    if (!mounted) return;

    _showUndoSnackBar(
      'All notes were deleted.',
      onUndo: () => widget.repository.restoreAllNotes(deletedNotes),
    );
  }

  Future<void> _openAddScreen() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => AddNoteScreen(repository: widget.repository),
      ),
    );
  }

  Future<void> _openEditScreen(NoteEntity note) async {
    final deletedNote = await Navigator.push<NoteEntity?>(
      context,
      MaterialPageRoute(
        builder: (_) => EditNoteScreen(
          repository: widget.repository,
          note: note,
        ),
      ),
    );

    if (!mounted || deletedNote == null) return;

    _showUndoSnackBar(
      'Note deleted.',
      onUndo: () => widget.repository.restoreNote(deletedNote),
    );
  }

  Future<void> _deleteSingleNote(NoteEntity note) async {
    await widget.repository.deleteNote(note);
    if (!mounted) return;

    _showUndoSnackBar(
      'Note deleted.',
      onUndo: () => widget.repository.restoreNote(note),
    );
  }

  void _showUndoSnackBar(
    String message, {
    required Future<void> Function() onUndo,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 5),
        content: Text(message),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => unawaited(onUndo()),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Notes'),
        actions: [
          IconButton(
            onPressed: _confirmDeleteAllNotes,
            icon: const Icon(Icons.delete_sweep_outlined),
            tooltip: 'Delete all',
          ),
        ],
      ),
      body: Container(
        decoration: AppTheme.notesBackgroundDecoration,
        child: StreamBuilder<List<NoteEntity>>(
          stream: widget.repository.watchNotes(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final notes = snapshot.data ?? const <NoteEntity>[];
            if (notes.isEmpty) {
              return const Center(
                child: Text('No notes yet.\nTap + to add one.'),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 96),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                final backgroundColor = NotePalette.backgroundFor(note, index);
                final foregroundColor = NotePalette.foregroundFor(
                  backgroundColor,
                );

                return NoteCard(
                  content: note.content,
                  subtitle: NoteFormatters.subtitle(note),
                  backgroundColor: backgroundColor,
                  foregroundColor: foregroundColor,
                  onTap: () => _openEditScreen(note),
                  onEdit: () => _openEditScreen(note),
                  onDelete: () => _deleteSingleNote(note),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add Note'),
      ),
    );
  }
}
