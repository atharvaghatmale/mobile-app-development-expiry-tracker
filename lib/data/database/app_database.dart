import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

// Importing your table definitions
import 'tables/products_table.dart';
import 'tables/inventory_table.dart';
// Note: Ensure this file exists and contains the Medicines class,
// OR define the class directly in this file as shown below.

part 'app_database.g.dart';

// Step 49: Defining the Medicines Table
class Medicines extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get purpose => text().nullable()();
  TextColumn get dosage => text().nullable()();
  TextColumn get doctorName => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get expiryDate => dateTime()();
  TextColumn get prescriptionImage => text().nullable()();
}

// Step 50: Adding the Table to the Database
@DriftDatabase(
  tables: [
    Products,
    Inventory,
    Medicines, // Added Medicines here
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  // CRITICAL: Changed schemaVersion from 1 to 2 because we added a table.
  @override
  int get schemaVersion => 2;

  // This handles the update for users who already had the app installed
  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
      },
      onUpgrade: (m, from, to) async {
        if (from < 2) {
          // Create the new Medicines table if upgrading from version 1
          await m.createTable(medicines);
        }
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'expiry_tracker.db'));
    return NativeDatabase(file);
  });
}