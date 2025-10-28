// lib/screens/add_edit_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/buoy_reading.dart';
import '../providers/buoy_provider.dart';

class AddEditScreen extends StatefulWidget {
  static const routeName = '/add-edit-reading';

  const AddEditScreen({super.key});

  @override
  _AddEditScreenState createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // ตัวแปรสำหรับเก็บค่าจากฟอร์ม
  String _buoyId = 'WB-01'; // ค่าเริ่มต้น
  double _waterTemp = 0.0;
  double _waveHeight = 0.0;
  double _windSpeed = 0.0;

  void _saveForm() {
    final isValid = _formKey.currentState!.validate();
    if (!isValid) {
      return;
    }
    _formKey.currentState!.save(); // สั่งให้ onSaved ทำงาน

    final newReading = BuoyReading(
      // id จะถูกสร้างโดย DB
      buoyId: _buoyId,
      timestamp: DateTime.now(), // ใช้วันที่เวลาปัจจุบัน
      waterTemperature: _waterTemp,
      waveHeight: _waveHeight,
      windSpeed: _windSpeed,
    );

    // (Create)
    Provider.of<BuoyProvider>(context, listen: false).addReading(newReading);
    Navigator.of(context).pop(); // กลับไปหน้า Home
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Reading'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveForm,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                initialValue: _buoyId,
                decoration: const InputDecoration(labelText: 'Buoy ID'),
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please provide a Buoy ID.';
                  }
                  return null;
                },
                onSaved: (value) {
                  _buoyId = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Water Temperature (°C)'),
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                validator: (value) {
                   if (value == null || value.isEmpty) return 'Please enter a value.';
                   if (double.tryParse(value) == null) return 'Please enter a valid number.';
                   return null;
                },
                onSaved: (value) {
                  _waterTemp = double.parse(value!);
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Wave Height (m)'),
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                 validator: (value) {
                   if (value == null || value.isEmpty) return 'Please enter a value.';
                   if (double.tryParse(value) == null) return 'Please enter a valid number.';
                   return null;
                },
                onSaved: (value) {
                  _waveHeight = double.parse(value!);
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Wind Speed (km/h)'),
                textInputAction: TextInputAction.done,
                keyboardType: TextInputType.number,
                 validator: (value) {
                   if (value == null || value.isEmpty) return 'Please enter a value.';
                   if (double.tryParse(value) == null) return 'Please enter a valid number.';
                   return null;
                },
                onSaved: (value) {
                  _windSpeed = double.parse(value!);
                },
                onFieldSubmitted: (_) {
                  _saveForm(); // กด Done บนคีย์บอร์ดให้ Save เลย
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
