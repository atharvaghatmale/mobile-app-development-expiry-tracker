import 'package:flutter/material.dart';
import '../scanner/scanner_screen.dart';
import '../inventory/inventory_screen.dart';
import '../medicine/medicine_screen.dart';
import '../expiry/expiry_checker.dart';
import '../medicine/medicine_search_screen.dart';
import 'dashboard_stats.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Step 64: Add Stats Variables
  int totalProducts = 0;
  int expired = 0;
  int expiringSoon = 0;
  int medicinesCount = 0; // Renamed to avoid confusion with the class name

  final stats = DashboardStats();

  // Step 66: Call it in initState()
  @override
  void initState() {
    super.initState();
    loadStats();
    // This checks for expired items in the background on startup
    ExpiryChecker().checkExpiry();
  }

  // Step 65: Load Dashboard Data
  Future<void> loadStats() async {
    final total = await stats.totalProducts();
    final exp = await stats.expiredProducts();
    final soon = await stats.expiringSoon();
    final meds = await stats.totalMedicines();

    if (mounted) {
      setState(() {
        totalProducts = total;
        expired = exp;
        expiringSoon = soon;
        medicinesCount = meds;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expiry Tracker"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: loadStats, // Allow user to manually refresh stats
          )
        ],
      ),
      body: SingleChildScrollView( // Added scroll view so UI doesn't overflow
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Step 67: Dashboard Analytics UI
              const Text(
                "Analytics Summary",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              GridView.count(
                shrinkWrap: true, // Needed inside a Column
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 2.5,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: [
                  _buildStatCard("Total Products", totalProducts, Colors.blue),
                  _buildStatCard("Expired Items", expired, Colors.red),
                  _buildStatCard("Expiring Soon", expiringSoon, Colors.orange),
                  _buildStatCard("Medicines", medicinesCount, Colors.green),
                ],
              ),

              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 20),

              // Navigation Buttons
              ElevatedButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScannerScreen())),
                icon: const Icon(Icons.qr_code_scanner),
                label: const Text("Scan Product"),
              ),
              const SizedBox(height: 15),
              ElevatedButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const InventoryScreen())),
                icon: const Icon(Icons.inventory),
                label: const Text("View Inventory"),
              ),
              const SizedBox(height: 15),
              ElevatedButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MedicineScreen())),
                icon: const Icon(Icons.medical_services),
                label: const Text("Medicine Tracker"),
              ),
              const SizedBox(height: 15),
              ElevatedButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MedicineSearchScreen())),
                icon: const Icon(Icons.search),
                label: const Text("Search Medicine by Symptoms"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget to keep the code clean
  Widget _buildStatCard(String title, int count, Color color) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            Text(
              "$count",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }
}