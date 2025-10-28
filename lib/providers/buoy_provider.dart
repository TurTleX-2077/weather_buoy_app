// lib/providers/buoy_provider.dart
import 'package:flutter/material.dart';
import '../models/buoy_reading.dart';
import '../helpers/database_helper.dart';

class BuoyProvider with ChangeNotifier {
  List<BuoyReading> _items = [];

  List<BuoyReading> get items {
    return [..._items];
  }

  // (Create)
  Future<void> addReading(BuoyReading reading) async {
    final dataMap = reading.toMap();
    await DatabaseHelper.createReading(dataMap);
    await fetchAndSetReadings(); // โหลดใหม่หลังเพิ่ม
  }

  // (Read)
  Future<void> fetchAndSetReadings() async {
    final dataList = await DatabaseHelper.getReadings();
    _items = dataList.map((item) => BuoyReading.fromMap(item)).toList();
    notifyListeners(); // แจ้งเตือน UI ให้วาดใหม่
  }

  // (Delete)
  Future<void> deleteReading(int id) async {
    await DatabaseHelper.deleteReading(id);
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}
