import '../../domain/models/review.dart';
import '../shop_database.dart';

class ReviewRepository {
  final ShopDatabase _db;

  ReviewRepository(this._db);

  void create(Review review) {
    _db.db.execute(
      'INSERT INTO reviews(id, productId, userId, rating, comment, createdAt) VALUES(?, ?, ?, ?, ?, ?)',
      [review.id, review.productId, review.userId, review.rating, review.comment, review.createdAt.toIso8601String()],
    );
  }

  List<Review> getAll() {
    final rows = _db.db.select('SELECT * FROM reviews');
    return rows.map((row) => Review.fromMap(row)).toList();
  }

  Review? getById(String id) {
    final rows = _db.db.select('SELECT * FROM reviews WHERE id = ?', [id]);
    return rows.isNotEmpty ? Review.fromMap(rows.first) : null;
  }

  void update(Review review) {
    _db.db.execute(
      'UPDATE reviews SET rating = ?, comment = ? WHERE id = ?',
      [review.rating, review.comment, review.id],
    );
  }

  void delete(String id) {
    _db.db.execute('DELETE FROM reviews WHERE id = ?', [id]);
  }

  List<Review> getByProductId(String productId) {
    final rows = _db.db.select('SELECT * FROM reviews WHERE productId = ? ORDER BY createdAt DESC', [productId]);
    return rows.map((row) => Review.fromMap(row)).toList();
  }

  List<Review> getByUserId(String userId) {
    final rows = _db.db.select('SELECT * FROM reviews WHERE userId = ? ORDER BY createdAt DESC', [userId]);
    return rows.map((row) => Review.fromMap(row)).toList();
  }

  double getAverageRatingByProductId(String productId) {
    final rows = _db.db.select(
      'SELECT AVG(rating) as avgRating FROM reviews WHERE productId = ?',
      [productId],
    );
    final avg = rows.first['avgRating'];
    return avg is num ? avg.toDouble() : 0.0;
  }

  Map<int, int> getRatingDistributionByProductId(String productId) {
    final distribution = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
    final rows = _db.db.select(
      'SELECT rating, COUNT(*) as count FROM reviews WHERE productId = ? GROUP BY rating',
      [productId],
    );
    
    for (final row in rows) {
      final rating = row['rating'] as int;
      final count = row['count'] as int;
      distribution[rating] = count;
    }
    
    return distribution;
  }

  void deleteByProductId(String productId) {
    _db.db.execute('DELETE FROM reviews WHERE productId = ?', [productId]);
  }

  void deleteByUserId(String userId) {
    _db.db.execute('DELETE FROM reviews WHERE userId = ?', [userId]);
  }
}