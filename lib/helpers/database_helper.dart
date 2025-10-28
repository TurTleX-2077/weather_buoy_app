// lib/helpers/database_helper.dart
import 'package:sqflite/sqflite.dart' as sql;
import 'package:path/path.dart' as path;

class DatabaseHelper {
  static const String _tableName = 'buoy_readings';

  // ฟังก์ชันสร้างตาราง
  static Future<void> _createTables(sql.Database database) async {
    await database.execute("""
      CREATE TABLE $_tableName(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        buoyId TEXT NOT NULL,
        timestamp TEXT NOT NULL,
        waterTemperature REAL NOT NULL,
        waveHeight REAL NOT NULL,
        windSpeed REAL NOT NULL
      )
    """);
  }

  // ฟังก์ชันเปิดฐานข้อมูล
  static Future<sql.Database> db() async {
    final dbPath = await sql.getDatabasesPath();
    return sql.openDatabase(
      path.join(dbPath, 'weather_buoy.db'),
      version: 1,
      onCreate: (db, version) {
        return _createTables(db);
      },
    );
  }

  // Create
  static Future<int> createReading(Map<String, dynamic> data) async {
    final db = await DatabaseHelper.db();
    // ลบ 'id' ออกก่อน เพราะ DB จะสร้างให้เอง
    data.remove('id');
    final id = await db.insert(
      _tableName,
      data,
      conflictAlgorithm: sql.ConflictAlgorithm.replace,
    );
    return id;
  }

  // Read (All)
  static Future<List<Map<String, dynamic>>> getReadings() async {
    final db = await DatabaseHelper.db();
    return db.query(_tableName, orderBy: "timestamp DESC");
  }

  // Update (ตัวอย่าง - โจทย์ไม่ได้บังคับ แต่มีไว้ก็ดี)
  static Future<int> updateReading(int id, Map<String, dynamic> data) async {
    final db = await DatabaseHelper.db();
    final result = await db.update(
      _tableName,
      data,
      where: "id = ?",
      whereArgs: [id],
    );
    return result;
  }

  // Delete
  static Future<void> deleteReading(int id) async {
    final db = await DatabaseHelper.db();
    try {
      await db.delete(_tableName, where: "id = ?", whereArgs: [id]);
    } catch (err) {
      // นี่คือบรรทัดที่แสดง "avoid_print" ซึ่งเป็นแค่คำแนะนำ ไม่ใช่ Error
      print("Something went wrong when deleting an item: $err");
    }
  }
} // <-- นี่คือ '}' ที่อาจจะหายไป (ตัวปิดของ Class DatabaseHelper)
