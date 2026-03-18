import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../product/add_product_screen.dart';
import '../../core/services/barcode_api_service.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  final api = BarcodeApiService();
  bool scannedOnce = false;
  String barcode = "Scan a barcode";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan Product"),
      ),
      body: Column(
        children: [

          Expanded(
            flex: 4,
            child: MobileScanner(
              onDetect: (barcodeCapture) async {

                final List<Barcode> barcodes = barcodeCapture.barcodes;

                for (final code in barcodes) {

                  if (scannedOnce) return;

                  scannedOnce = true;

                  final scanned = code.rawValue ?? "";

                  String? productName = await api.getProductName(scanned);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddProductScreen(
                        barcode: scanned,
                        productName: productName,
                      ),
                    ),
                  );
                }
              },
            ),
          ),

          Expanded(
            child: Center(
              child: Text(
                barcode,
                style: const TextStyle(fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}