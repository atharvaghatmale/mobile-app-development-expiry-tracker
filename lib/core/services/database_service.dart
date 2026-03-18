import '../../data/database/app_database.dart';

class DatabaseService {

  static final DatabaseService _instance =
  DatabaseService._internal();

  factory DatabaseService() {
    return _instance;
  }

  DatabaseService._internal();

  final AppDatabase db = AppDatabase();

}