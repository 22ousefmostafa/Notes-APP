import 'package:intl/intl.dart';

import '../../data/note_entity.dart';

class NoteFormatters {
  static final DateFormat _dateFormatter = DateFormat('yyyy-MM-dd HH:mm');

  static String subtitle(NoteEntity note) {
    final date = _dateFormatter.format(note.updatedAtDate);
    return 'Updated: $date\nLocation: ${note.locationLabel}';
  }
}
