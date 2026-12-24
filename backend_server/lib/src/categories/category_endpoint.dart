import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
class CategoryEndpoint extends Endpoint {
  Future<List<Category>> getCategories(Session session) async {
    var rows = await Category.db.find(session, where: (t) => t.active.equals(true), orderBy: (t) => t.name);
    if (rows.isEmpty) rows = await seedCategories(session);
    return rows;
  }
  Future<Category?> getCategoryById(Session session, int id) => Category.db.findById(session, id);
  Future<Category> addCategory(Session session, Category category) => Category.db.insertRow(session, category);
  Future<Category> updateCategory(Session session, Category category) => Category.db.updateRow(session, category);
  Future<bool> deleteCategory(Session session, int id) async { final x = await Category.db.findById(session, id); if (x == null) return false; await Category.db.deleteRow(session, x); return true; }
  Future<List<Category>> seedCategories(Session session) async {
    final existing = await Category.db.find(session); if (existing.isNotEmpty) return existing;
    return Category.db.insert(session, [
      Category(name:'Beach', imageUrl:null, description:'Beautiful beach destinations.', active:true),
      Category(name:'Mountain', imageUrl:null, description:'Mountain and adventure destinations.', active:true),
      Category(name:'Heritage', imageUrl:null, description:'Historic forts, palaces and cultural destinations.', active:true),
      Category(name:'Nature', imageUrl:null, description:'Natural and peaceful destinations.', active:true),
    ]);
  }
}
