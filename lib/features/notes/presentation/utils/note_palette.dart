import 'package:flutter/material.dart';

import '../../data/note_entity.dart';

class NotePalette {
  static const List<Color> _colors = <Color>[
    Color(0xFF355C7D),
    Color(0xFF6C5B7B),
    Color(0xFFC06C84),
    Color(0xFFF67280),
    Color(0xFFF8B195),
    Color(0xFF2A9D8F),
    Color(0xFF3A86FF),
    Color(0xFF8338EC),
  ];

  static Color backgroundFor(NoteEntity note, int index) {
    final id = note.id ?? note.content.hashCode;
    final paletteIndex = (id + index).abs() % _colors.length;
    return Color.alphaBlend(Colors.white12, _colors[paletteIndex]);
  }

  static Color foregroundFor(Color background) {
    return background.computeLuminance() > 0.45 ? Colors.black : Colors.white;
  }
}
