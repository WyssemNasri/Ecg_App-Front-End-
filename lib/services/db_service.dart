import 'dart:typed_data';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/ecg_history.dart';

class DBService {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'ecg_chat.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE history(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            image BLOB,
            prediction REAL,
            date TEXT
          )
        ''');
      },
    );
  }

  static Future<int> insertHistory(ECGHistory item) async {
    final db = await database;
    return await db.insert('history', {
      'image': item.imageBytes,
      'prediction': item.prediction,
      'date': item.date.toIso8601String(),
    });
  }

  static Future<List<ECGHistory>> getHistory() async {
    final db = await database;
    final maps = await db.query('history', orderBy: 'id DESC');

    return maps.map((map) {
      return ECGHistory(
        id: map['id'] as int,
        imageBytes: map['image'] as Uint8List,
        prediction: map['prediction'] as double,
        date: DateTime.parse(map['date'] as String),
      );
    }).toList();
  }

  static Future<void> deleteAll() async {
    final db = await database;
    await db.delete('history');
  }
}
