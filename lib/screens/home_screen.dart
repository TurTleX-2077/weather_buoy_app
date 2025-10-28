
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../providers/buoy_provider.dart';
import './add_edit_screen.dart';

// 1. เปลี่ยนเป็น StatefulWidget
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 2. สร้างตัวแปรเก็บ Future ไว้
  late Future _fetchReadingsFuture;

  @override
  void initState() {
    // 3. สั่งให้ Future ทำงานแค่ครั้งเดียวตอนเปิดหน้า
    _fetchReadingsFuture = Provider.of<BuoyProvider>(
      context,
      listen: false,
    ).fetchAndSetReadings();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather Buoy Readings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.of(context).pushNamed(AddEditScreen.routeName);
            },
          ),
        ],
      ),
      body: FutureBuilder(
        // 4. ใช้ Future ที่เราเก็บไว้
        future: _fetchReadingsFuture,
        builder: (ctx, snapshot) =>
            snapshot.connectionState == ConnectionState.waiting
            ? const Center(child: CircularProgressIndicator())
            : Consumer<BuoyProvider>(
                child: const Center(child: Text('No readings added yet.')),
                builder: (ctx, buoyProvider, ch) => buoyProvider.items.isEmpty
                    ? ch!
                    : ListView.builder(
                        itemCount: buoyProvider.items.length,
                        itemBuilder: (ctx, i) {
                          final reading = buoyProvider.items[i];
                          return ListTile(
                            title: Text('Buoy ID: ${reading.buoyId}'),
                            subtitle: Text(
                              'Temp: ${reading.waterTemperature}°C | Wave: ${reading.waveHeight}m\n${DateFormat.yMd().add_Hm().format(reading.timestamp)}',
                            ),
                            isThreeLine: true,
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                Provider.of<BuoyProvider>(
                                  context,
                                  listen: false,
                                ).deleteReading(reading.id!);
                              },
                            ),
                          );
                        },
                      ),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.of(context).pushNamed(AddEditScreen.routeName);
        },
      ),
    );
  }
}
