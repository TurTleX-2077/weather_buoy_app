// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './providers/buoy_provider.dart';
import './screens/home_screen.dart';
import './screens/add_edit_screen.dart';

void main() {
  runApp (const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => BuoyProvider(), // สร้าง Provider ที่นี่
      child: MaterialApp(
        title: 'Weather Buoy Tracker',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const HomeScreen(), // หน้าแรก
        routes: {
          AddEditScreen.routeName: (ctx) => const AddEditScreen(),
        },
      ),
    );
  }
}