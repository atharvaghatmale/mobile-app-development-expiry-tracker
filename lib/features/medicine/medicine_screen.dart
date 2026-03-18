import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../../core/services/database_service.dart';
import '../../data/repositories/medicine_repository.dart';

class MedicineScreen extends StatefulWidget {
  const MedicineScreen({super.key});

  @override
  State<MedicineScreen> createState() => _MedicineScreenState();
}

class _MedicineScreenState extends State<MedicineScreen> {

  final nameController = TextEditingController();
  final purposeController = TextEditingController();
  final dosageController = TextEditingController();
  final doctorController = TextEditingController();

  DateTime? expiryDate;

  File? imageFile;

  late MedicineRepository repository;

  @override
  void initState() {
    super.initState();
    repository = MedicineRepository(DatabaseService().db);
  }

  Future<void> pickImage() async {

    final picker = ImagePicker();

    final picked =
    await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        imageFile = File(picked.path);
      });
    }
  }

  Future<void> saveMedicine() async {

    if (expiryDate == null) return;

    await repository.addMedicine(
      nameController.text,
      purposeController.text,
      dosageController.text,
      doctorController.text,
      expiryDate!,
      imageFile?.path,
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Medicine Tracker"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(

          children: [

            TextField(
              controller: nameController,
              decoration:
              const InputDecoration(labelText: "Medicine Name"),
            ),

            TextField(
              controller: purposeController,
              decoration:
              const InputDecoration(labelText: "Purpose / Symptoms"),
            ),

            TextField(
              controller: dosageController,
              decoration:
              const InputDecoration(labelText: "Dosage"),
            ),

            TextField(
              controller: doctorController,
              decoration:
              const InputDecoration(labelText: "Doctor Name"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () async {

                DateTime? picked =
                await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2035),
                );

                setState(() {
                  expiryDate = picked;
                });

              },
              child: const Text("Select Expiry Date"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Upload Prescription"),
            ),

            if (imageFile != null)
              Image.file(imageFile!, height: 150),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveMedicine,
              child: const Text("Save Medicine"),
            )

          ],
        ),
      ),
    );
  }
}