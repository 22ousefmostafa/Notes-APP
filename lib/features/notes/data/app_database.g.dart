// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  NoteDao? _noteDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `NoteEntity` (`id` INTEGER, `content` TEXT NOT NULL, `createdAt` INTEGER NOT NULL, `updatedAt` INTEGER NOT NULL, `latitude` REAL, `longitude` REAL, `address` TEXT, `governorate` TEXT, PRIMARY KEY (`id`))');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  NoteDao get noteDao {
    return _noteDaoInstance ??= _$NoteDao(database, changeListener);
  }
}

class _$NoteDao extends NoteDao {
  _$NoteDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database, changeListener),
        _noteEntityInsertionAdapter = InsertionAdapter(
            database,
            'NoteEntity',
            (NoteEntity item) => <String, Object?>{
                  'id': item.id,
                  'content': item.content,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'latitude': item.latitude,
                  'longitude': item.longitude,
                  'address': item.address,
                  'governorate': item.governorate
                },
            changeListener),
        _noteEntityUpdateAdapter = UpdateAdapter(
            database,
            'NoteEntity',
            ['id'],
            (NoteEntity item) => <String, Object?>{
                  'id': item.id,
                  'content': item.content,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'latitude': item.latitude,
                  'longitude': item.longitude,
                  'address': item.address,
                  'governorate': item.governorate
                },
            changeListener),
        _noteEntityDeletionAdapter = DeletionAdapter(
            database,
            'NoteEntity',
            ['id'],
            (NoteEntity item) => <String, Object?>{
                  'id': item.id,
                  'content': item.content,
                  'createdAt': item.createdAt,
                  'updatedAt': item.updatedAt,
                  'latitude': item.latitude,
                  'longitude': item.longitude,
                  'address': item.address,
                  'governorate': item.governorate
                },
            changeListener);

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<NoteEntity> _noteEntityInsertionAdapter;

  final UpdateAdapter<NoteEntity> _noteEntityUpdateAdapter;

  final DeletionAdapter<NoteEntity> _noteEntityDeletionAdapter;

  @override
  Stream<List<NoteEntity>> watchNotes() {
    return _queryAdapter.queryListStream(
        'SELECT * FROM NoteEntity ORDER BY updatedAt DESC, createdAt DESC',
        mapper: (Map<String, Object?> row) => NoteEntity(
            id: row['id'] as int?,
            content: row['content'] as String,
            createdAt: row['createdAt'] as int,
            updatedAt: row['updatedAt'] as int,
            latitude: row['latitude'] as double?,
            longitude: row['longitude'] as double?,
            address: row['address'] as String?,
            governorate: row['governorate'] as String?),
        queryableName: 'NoteEntity',
        isView: false);
  }

  @override
  Future<List<NoteEntity>> getAllNotes() async {
    return _queryAdapter.queryList(
        'SELECT * FROM NoteEntity ORDER BY updatedAt DESC, createdAt DESC',
        mapper: (Map<String, Object?> row) => NoteEntity(
            id: row['id'] as int?,
            content: row['content'] as String,
            createdAt: row['createdAt'] as int,
            updatedAt: row['updatedAt'] as int,
            latitude: row['latitude'] as double?,
            longitude: row['longitude'] as double?,
            address: row['address'] as String?,
            governorate: row['governorate'] as String?));
  }

  @override
  Future<void> deleteAllNotes() async {
    await _queryAdapter.queryNoReturn('DELETE FROM NoteEntity');
  }

  @override
  Future<int> insertNote(NoteEntity note) {
    return _noteEntityInsertionAdapter.insertAndReturnId(
        note, OnConflictStrategy.abort);
  }

  @override
  Future<void> insertNotes(List<NoteEntity> notes) async {
    await _noteEntityInsertionAdapter.insertList(
        notes, OnConflictStrategy.replace);
  }

  @override
  Future<void> updateNote(NoteEntity note) async {
    await _noteEntityUpdateAdapter.update(note, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteNote(NoteEntity note) async {
    await _noteEntityDeletionAdapter.delete(note);
  }
}
