import 'dart:async';
import 'dart:convert';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/user.dart';
import '../models/content.dart';
import '../models/journal.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'faith_compass.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id TEXT PRIMARY KEY,
        name TEXT,
        faithType TEXT,
        preferences TEXT 
      )
    ''');

    await db.execute('''
      CREATE TABLE contents(
        id TEXT PRIMARY KEY,
        title TEXT,
        body TEXT,
        contentType TEXT,
        source TEXT,
        tags TEXT,
        faithType TEXT,
        isFavorite INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE journals(
        id TEXT PRIMARY KEY,
        title TEXT,
        content TEXT,
        mood TEXT,
        createDate TEXT,
        modifiedDate TEXT,
        tags TEXT,
        faithType TEXT,
        relatedContentId TEXT,
        reflectionPrompts TEXT,
        reflectionAnswers TEXT
      )
    ''');
  }

  // User operations
  Future<int> insertUser(User user) async {
    final db = await database;
    return await db.insert('users', user.toMap());
  }

  Future<User?> getUser(String id) async {
    final db = await database;
    final maps = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return User.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateUser(User user) async {
    final db = await database;
    return await db.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  // Content operations
  Future<int> insertContent(Content content) async {
    final db = await database;
    return await db.insert('contents', content.toMap());
  }

  Future<List<Content>> getContents() async {
    final db = await database;
    final maps = await db.query('contents');
    return maps.map((map) => Content.fromMap(map)).toList();
  }

  Future<int> updateContent(Content content) async {
    final db = await database;
    return await db.update(
      'contents',
      content.toMap(),
      where: 'id = ?',
      whereArgs: [content.id],
    );
  }

  // Journal operations
  Future<int> insertJournal(Journal journal) async {
    final db = await database;
    return await db.insert('journals', journal.toMap());
  }

  Future<List<Journal>> getJournals() async {
    final db = await database;
    final maps = await db.query('journals', orderBy: 'createDate DESC');
    return maps.map((map) => Journal.fromMap(map)).toList();
  }

  Future<int> updateJournal(Journal journal) async {
    final db = await database;
    return await db.update(
      'journals',
      journal.toMap(),
      where: 'id = ?',
      whereArgs: [journal.id],
    );
  }

  Future<int> deleteJournal(String id) async {
    final db = await database;
    return await db.delete(
      'journals',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
