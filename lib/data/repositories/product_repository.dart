import 'package:drift/drift.dart';
import '../database/app_database.dart';

class ProductRepository {

  final AppDatabase db;

  ProductRepository(this.db);

  Future<int> addProduct(String name, String barcode) async {

    return await db.into(db.products).insert(
      ProductsCompanion.insert(
        name: name,
        barcode: Value(barcode),
      ),
    );
  }

  Future<List<Product>> getProducts() {
    return db.select(db.products).get();
  }

}