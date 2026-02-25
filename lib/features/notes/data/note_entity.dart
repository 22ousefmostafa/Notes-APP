import 'package:floor/floor.dart';

@entity
class NoteEntity {
  const NoteEntity({
    this.id,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    this.latitude,
    this.longitude,
    this.address,
    this.governorate,
  });

  @primaryKey
  final int? id;
  final String content;
  final int createdAt;
  final int updatedAt;
  final double? latitude;
  final double? longitude;
  final String? address;
  final String? governorate;

  DateTime get createdAtDate =>
      DateTime.fromMillisecondsSinceEpoch(createdAt);
  DateTime get updatedAtDate =>
      DateTime.fromMillisecondsSinceEpoch(updatedAt);

  bool get hasLocation =>
      (address?.trim().isNotEmpty ?? false) ||
      (governorate?.trim().isNotEmpty ?? false) ||
      (latitude != null && longitude != null);

  String get locationLabel {
    final parts = <String>[];

    final cleanAddress = _toNullableString(address);
    final cleanGovernorate = _toNullableString(governorate);

    if (cleanAddress != null) {
      parts.add(cleanAddress);
    }

    if (cleanGovernorate != null &&
        cleanGovernorate.toLowerCase() != cleanAddress?.toLowerCase()) {
      parts.add(cleanGovernorate);
    }

    if (parts.isNotEmpty) {
      return parts.join(' - ');
    }

    if (latitude != null && longitude != null) {
      return '${latitude!.toStringAsFixed(5)}, ${longitude!.toStringAsFixed(5)}';
    }

    return 'unavailable';
  }

  static const Object _unset = Object();

  NoteEntity copyWith({
    int? id,
    String? content,
    int? createdAt,
    int? updatedAt,
    Object? latitude = _unset,
    Object? longitude = _unset,
    Object? address = _unset,
    Object? governorate = _unset,
  }) {
    return NoteEntity(
      id: id ?? this.id,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      latitude: latitude == _unset ? this.latitude : latitude as double?,
      longitude: longitude == _unset ? this.longitude : longitude as double?,
      address: address == _unset ? this.address : address as String?,
      governorate: governorate == _unset
          ? this.governorate
          : governorate as String?,
    );
  }

  Map<String, Object?> toMap() {
    return <String, Object?>{
      'id': id,
      'content': content,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'governorate': governorate,
    };
  }

  factory NoteEntity.fromMap(Map<String, dynamic> map) {
    return NoteEntity(
      id: map['id'] as int?,
      content: map['content'] as String? ?? '',
      createdAt: map['createdAt'] as int? ?? 0,
      updatedAt: map['updatedAt'] as int? ?? 0,
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      address: _toNullableString(map['address']),
      governorate: _toNullableString(map['governorate']),
    );
  }

  static String? _toNullableString(Object? value) {
    final text = (value as String?)?.trim();
    if (text == null || text.isEmpty) {
      return null;
    }
    return text;
  }
}
