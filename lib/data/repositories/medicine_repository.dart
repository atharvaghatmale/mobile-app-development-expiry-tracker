import 'package:drift/drift.dart';
import '../database/app_database.dart';

class MedicineRepository {

  final AppDatabase db;

  MedicineRepository(this.db);

  Future<void> addMedicine(
      String name,
      String purpose,
      String dosage,
      String doctor,
      DateTime expiry,
      String? imagePath,
      ) async {

    await db.into(db.medicines).insert(
      MedicinesCompanion.insert(
        name: name,
        purpose: Value(purpose),
        dosage: Value(dosage),
        doctorName: Value(doctor),
        expiryDate: expiry,
        prescriptionImage: Value(imagePath),
      ),
    );
  }

  Future<List<Medicine>> getMedicines() {
    return db.select(db.medicines).get();
  }

  Future<List<Medicine>> searchMedicine(String symptom) {

    return (db.select(db.medicines)
      ..where((tbl) => tbl.purpose.like('%$symptom%')))
        .get();
  }
}