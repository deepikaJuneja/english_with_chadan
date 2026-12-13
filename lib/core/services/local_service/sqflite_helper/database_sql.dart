import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class AppDataBase {
  AppDataBase._();
  static final AppDataBase db = AppDataBase._();
  Database? database;

  Future<Database> getDb() async {
    if (database != null) {
      return database!;
    } else {
      database = await createDb();
      return database!;
    }
  }

  Future<Database> createDb() async {
    Directory documentDirectory = await getApplicationDocumentsDirectory();
    var dbPath = join(documentDirectory.path);
    return openDatabase(
      join(dbPath, 'images.db'),
      onCreate: (db, version) {
        return db.execute('CREATE TABLE images(id TEXT PRIMARY KEY, url TEXT)');
      },
      version: 1,
    );
  }

  Future<void> insertMultipleImages(List<Map<String, String>> images) async {
    var db = await getDb();
    Batch batch = db
        .batch(); // Batch use karne se multiple inserts fast hote hain

    for (var img in images) {
      batch.insert("images", {
        "id": img["id"],
        "url": img["url"],
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit();
  }
}
