import 'package:flutter/material.dart';

import '../../core/services/database_service.dart';
import '../../data/repositories/inventory_repository.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {

  late InventoryRepository repository;

  @override
  void initState() {
    super.initState();

    repository = InventoryRepository(DatabaseService().db);
  }

  Color getExpiryColor(DateTime expiry) {

    final today = DateTime.now();
    final difference = expiry.difference(today).inDays;

    if (difference < 0) {
      return Colors.red;
    }

    if (difference <= 3) {
      return Colors.orange;
    }

    if (difference <= 7) {
      return Colors.yellow;
    }

    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Inventory"),
      ),

      body: FutureBuilder(
        future: repository.getInventoryItems(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final items = snapshot.data!;

          if (items.isEmpty) {
            return const Center(
              child: Text("No inventory items"),
            );
          }

          return ListView.builder(

            itemCount: items.length,

            itemBuilder: (context, index) {

              final item = items[index];

              return Card(

                child: ListTile(

                  title: Text(item.name),

                  subtitle: Text(
                    "Expires: ${item.expiryDate.toLocal()}",
                  ),

                  trailing: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: getExpiryColor(item.expiryDate),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}