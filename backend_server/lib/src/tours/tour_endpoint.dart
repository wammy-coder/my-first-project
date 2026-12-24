import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class TourEndpoint extends Endpoint {
  Future<List<Tour>> getAllTours(Session session) async {
    var tours = await Tour.db.find(
      session,
      where: (t) => t.available.equals(true),
      orderBy: (t) => t.title,
    );

    if (tours.isEmpty) {
      tours = await _seedDefaultTours(session);
    }

    return tours;
  }

  Future<Tour?> getTourById(
    Session session,
    int id,
  ) async {
    return Tour.db.findById(session, id);
  }

  Future<List<Tour>> searchTours(
    Session session,
    String query,
  ) async {
    final q = query.trim();

    if (q.isEmpty) {
      return getAllTours(session);
    }

    return Tour.db.find(
      session,
      where: (t) =>
          t.available.equals(true) &
          (t.title.ilike('%$q%') |
              t.location.ilike('%$q%') |
              t.category.ilike('%$q%')),
      orderBy: (t) => t.title,
    );
  }

  Future<List<Tour>> getToursByCategory(
    Session session,
    String category,
  ) async {
    return Tour.db.find(
      session,
      where: (t) => t.available.equals(true) & t.category.ilike(category),
      orderBy: (t) => t.title,
    );
  }

  Future<Tour> addTour(
    Session session,
    Tour tour,
  ) async {
    return Tour.db.insertRow(
      session,
      tour,
    );
  }

  Future<Tour> updateTour(
    Session session,
    Tour tour,
  ) async {
    return Tour.db.updateRow(
      session,
      tour,
    );
  }

  Future<bool> deleteTour(
    Session session,
    int id,
  ) async {
    final tour = await Tour.db.findById(
      session,
      id,
    );

    if (tour == null) {
      return false;
    }

    await Tour.db.deleteRow(
      session,
      tour,
    );

    return true;
  }

  Future<List<Tour>> seedTours(
    Session session,
  ) async {
    return _seedDefaultTours(session);
  }

  Future<List<Tour>> _seedDefaultTours(
    Session session,
  ) async {
    final existing = await Tour.db.find(session);

    if (existing.isNotEmpty) {
      return existing;
    }

    final tours = [
      Tour(
        title: 'Goa Beach Trip',
        location: 'Goa',
        description: 'Relax on the beautiful beaches of Goa.',
        price: 7499,
        imageUrl: null,
        category: 'Beach',
        duration: '4 Days / 3 Nights',
        available: true,
      ),
      Tour(
        title: 'Manali Escape',
        location: 'Himachal Pradesh',
        description: 'Explore the mountains and valleys of Manali.',
        price: 8999,
        imageUrl: null,
        category: 'Mountain',
        duration: '5 Days / 4 Nights',
        available: true,
      ),
      Tour(
        title: 'Rajasthan Heritage',
        location: 'Rajasthan',
        description: 'Discover forts, palaces and royal Rajasthan.',
        price: 10999,
        imageUrl: null,
        category: 'Heritage',
        duration: '6 Days / 5 Nights',
        available: true,
      ),
      Tour(
        title: 'Kerala Backwaters',
        location: 'Kerala',
        description: 'Experience Kerala backwaters and natural beauty.',
        price: 9999,
        imageUrl: null,
        category: 'Nature',
        duration: '5 Days / 4 Nights',
        available: true,
      ),
      Tour(
        title: 'Kashmir Valley',
        location: 'Kashmir',
        description: 'Explore the beautiful valleys of Kashmir.',
        price: 11999,
        imageUrl: null,
        category: 'Mountain',
        duration: '6 Days / 5 Nights',
        available: true,
      ),
      Tour(
        title: 'Jaipur City Tour',
        location: 'Jaipur',
        description: 'Explore the historic Pink City of Jaipur.',
        price: 6499,
        imageUrl: null,
        category: 'Heritage',
        duration: '3 Days / 2 Nights',
        available: true,
      ),
    ];

    return Tour.db.insert(
      session,
      tours,
    );
  }
}
