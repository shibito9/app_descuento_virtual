import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._internal();

  static final DatabaseHelper instance = DatabaseHelper._internal();

  static Database? _database;

  static const String databaseName = 'app_descuento_virtual.db';
  static const int databaseVersion = 1;

  static const String tableDiscounts = 'discounts';

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, databaseName);

    return openDatabase(
      path,
      version: databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableDiscounts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        percentage REAL NOT NULL,
        category_id TEXT NOT NULL,
        store_name TEXT NOT NULL,
        image_url TEXT,
        coupon_code TEXT NOT NULL,
        expiration_date TEXT NOT NULL,
        is_favorite INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL
      )
    ''');

    await _insertSeedData(db);
  }

  Future<void> _insertSeedData(Database db) async {
    final now = DateTime.now();

    final seeds = [
      {
        'title': '50% OFF en Pizza',
        'description': 'Disfruta mitad de precio en cualquier pizza grande. Válido para delivery y salón.',
        'percentage': 50.0,
        'category_id': 'food',
        'store_name': 'Pizza Hot',
        'image_url': null,
        'coupon_code': 'PIZZA50',
        'expiration_date': now.add(const Duration(days: 15)).toIso8601String(),
        'is_favorite': 0,
        'created_at': now.toIso8601String(),
      },
      {
        'title': '20% en Cine y Streaming',
        'description': 'Descuento especial en planes de entretenimiento y películas seleccionadas.',
        'percentage': 20.0,
        'category_id': 'entertainment',
        'store_name': 'CineMax',
        'image_url': null,
        'coupon_code': 'CINE20',
        'expiration_date': now.add(const Duration(days: 10)).toIso8601String(),
        'is_favorite': 1,
        'created_at': now.toIso8601String(),
      },
      {
        'title': '30% en Tecnología',
        'description': 'Ahorra en accesorios, celulares y dispositivos seleccionados.',
        'percentage': 30.0,
        'category_id': 'tech',
        'store_name': 'Tech Store',
        'image_url': null,
        'coupon_code': 'TECH30',
        'expiration_date': now.add(const Duration(days: 20)).toIso8601String(),
        'is_favorite': 0,
        'created_at': now.toIso8601String(),
      },
    ];

    for (final seed in seeds) {
      await db.insert(tableDiscounts, seed);
    }
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}