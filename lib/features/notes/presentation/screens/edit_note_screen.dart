import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/note_entity.dart';
import '../../data/notes_repository.dart';

class EditNoteScreen extends StatefulWidget {
  const EditNoteScreen({
    super.key,
    required this.repository,
    required this.note,
  });

  final NotesRepository repository;
  final NoteEntity note;

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  late final TextEditingController _controller;
  final _formKey = GlobalKey<FormState>();
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.note.content);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _updateNote() async {
    if (_isSaving) return;
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    final text = _controller.text.trim();
    setState(() => _isSaving = true);
    try {
      await widget.repository.updateNote(widget.note, text);
      if (!mounted) return;
      Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _deleteNote() async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this note?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete != true) return;

    await widget.repository.deleteNote(widget.note);
    if (!mounted) return;
    Navigator.pop(context, widget.note);
  }

  Future<void> _openLocationOnMap() async {
    final latitude = widget.note.latitude;
    final longitude = widget.note.longitude;
    if (latitude == null || longitude == null) {
      _showMessage('No coordinates available for this note.');
      return;
    }

    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
    );

    final didLaunch = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
    if (!didLaunch) {
      _showMessage('Could not open map application.');
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Note')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _controller,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Note',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if ((value ?? '').trim().isEmpty) {
                    return 'Please enter note content';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              Text('Location: ${widget.note.locationLabel}'),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _openLocationOnMap,
                icon: const Icon(Icons.map_outlined),
                label: const Text('Open in Map'),
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: _isSaving ? null : _updateNote,
                child: _isSaving
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Update'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _deleteNote,
                child: const Text('Delete'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
