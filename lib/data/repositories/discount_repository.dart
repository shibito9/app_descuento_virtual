import 'package:app_descuento_virtual/data/database/database_helper.dart';
import 'package:app_descuento_virtual/data/models/discount.dart';

abstract class IDiscountRepository {
  Future<List<Discount>> getAll();
  Future<List<Discount>> getByCategory(String categoryId);
  Future<List<Discount>> search(String query);
  Future<List<Discount>> getFavorites();
  Future<int> insert(Discount discount);
  Future<int> update(Discount discount);
  Future<int> delete(int id);
  Future<int> toggleFavorite(int id, bool isFavorite);
}

class DiscountRepository implements IDiscountRepository {
  final DatabaseHelper _databaseHelper;

  DiscountRepository(this._databaseHelper);

  @override
  Future<List<Discount>> getAll() async {
    final db = await _databaseHelper.database;

    final maps = await db.query(
      DatabaseHelper.tableDiscounts,
      orderBy: 'created_at DESC',
    );

    return maps.map((map) => Discount.fromMap(map)).toList();
  }

  @override
  Future<List<Discount>> getByCategory(String categoryId) async {
    final db = await _databaseHelper.database;

    final maps = await db.query(
      DatabaseHelper.tableDiscounts,
      where: 'category_id = ?',
      whereArgs: [categoryId],
      orderBy: 'created_at DESC',
    );

    return maps.map((map) => Discount.fromMap(map)).toList();
  }

  @override
  Future<List<Discount>> search(String query) async {
    final db = await _databaseHelper.database;

    final maps = await db.query(
      DatabaseHelper.tableDiscounts,
      where: 'title LIKE ? OR description LIKE ? OR store_name LIKE ?',
      whereArgs: [
        '%$query%',
        '%$query%',
        '%$query%',
      ],
      orderBy: 'created_at DESC',
    );

    return maps.map((map) => Discount.fromMap(map)).toList();
  }

  @override
  Future<List<Discount>> getFavorites() async {
    final db = await _databaseHelper.database;

    final maps = await db.query(
      DatabaseHelper.tableDiscounts,
      where: 'is_favorite = ?',
      whereArgs: [1],
      orderBy: 'created_at DESC',
    );

    return maps.map((map) => Discount.fromMap(map)).toList();
  }

  @override
  Future<int> insert(Discount discount) async {
    final db = await _databaseHelper.database;
    return db.insert(
      DatabaseHelper.tableDiscounts,
      discount.toMap()..remove('id'),
    );
  }

  @override
  Future<int> update(Discount discount) async {
    final db = await _databaseHelper.database;

    return db.update(
      DatabaseHelper.tableDiscounts,
      discount.toMap(),
      where: 'id = ?',
      whereArgs: [discount.id],
    );
  }

  @override
  Future<int> delete(int id) async {
    final db = await _databaseHelper.database;

    return db.delete(
      DatabaseHelper.tableDiscounts,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<int> toggleFavorite(int id, bool isFavorite) async {
    final db = await _databaseHelper.database;

    return db.update(
      DatabaseHelper.tableDiscounts,
      {
        'is_favorite': isFavorite ? 1 : 0,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}