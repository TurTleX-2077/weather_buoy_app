// lib/models/buoy_reading.dart

class BuoyReading {
  final int? id; // id อาจเป็น null ได้ ถ้ายังไม่ถูกบันทึกลง DB
  final String buoyId;
  final DateTime timestamp;
  final double waterTemperature;
  final double waveHeight;
  final double windSpeed;

  BuoyReading({
    this.id,
    required this.buoyId,
    required this.timestamp,
    required this.waterTemperature,
    required this.waveHeight,
    required this.windSpeed,
  });

  // ฟังก์ชันแปลง Object เป็น Map เพื่อบันทึกลง DB
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'buoyId': buoyId,
      'timestamp': timestamp.toIso8601String(), // เก็บเวลาเป็น String
      'waterTemperature': waterTemperature,
      'waveHeight': waveHeight,
      'windSpeed': windSpeed,
    };
  }

  // ฟังก์ชันแปลง Map (จาก DB) กลับเป็น Object
  static BuoyReading fromMap(Map<String, dynamic> map) {
    return BuoyReading(
      id: map['id'] as int?,
      buoyId: map['buoyId'] as String,
      timestamp: DateTime.parse(
        map['timestamp'] as String,
      ), // แปลง String กลับเป็น DateTime
      waterTemperature: map['waterTemperature'] as double,
      waveHeight: map['waveHeight'] as double,
      windSpeed: map['windSpeed'] as double,
    );
  }
}
