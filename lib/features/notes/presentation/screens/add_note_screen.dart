import 'package:flutter/material.dart';

import '../../../../core/services/location_service.dart';
import '../../data/notes_repository.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key, required this.repository});

  final NotesRepository repository;

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  static const _locationRequiredMessage =
      'Location is required. Please enable GPS and permission.';

  final _controller = TextEditingController();
  final _locationService = LocationService();
  final _formKey = GlobalKey<FormState>();
  bool _isSaving = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    if (_isSaving) return;
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    final text = _controller.text.trim();

    setState(() => _isSaving = true);

    try {
      final location = await _locationService.tryGetLocation();
      if (location == null) {
        _showMessage(_locationRequiredMessage);
        return;
      }

      await widget.repository.addNote(
        text,
        latitude: location.latitude,
        longitude: location.longitude,
        address: location.address,
        governorate: location.governorate,
      );
      if (!mounted) return;
      Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Note')),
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
                  hintText: 'Write your note here...',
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
              const Text(
                'Location is required and will be attached automatically.',
              ),
              const SizedBox(height: 8),
              const Text(
                'Address and governorate will be saved automatically.',
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: _isSaving ? null : _saveNote,
                child: _isSaving
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
