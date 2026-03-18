import 'package:drift/drift.dart';

class Medicines extends Table {

  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();

  TextColumn get symptoms => text().nullable()();

  TextColumn get dosage => text().nullable()();

  TextColumn get doctorName => text().nullable()();

  TextColumn get prescriptionImage => text().nullable()();

  DateTimeColumn get expiryDate => dateTime().nullable()();

}