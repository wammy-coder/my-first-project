import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
class WishlistEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  String _uid(Session s){final id=s.authenticated?.userIdentifier;if(id==null)throw Exception('Authentication required.');return id;}
  Future<List<WishlistItem>> getWishlist(Session s)=>WishlistItem.db.find(s,where:(t)=>t.userId.equals(_uid(s)),orderBy:(t)=>t.createdAt,orderDescending:true);
  Future<bool> isInWishlist(Session s,int tourId) async {final x=await WishlistItem.db.findFirstRow(s,where:(t)=>t.userId.equals(_uid(s))&t.tourId.equals(tourId));return x!=null;}
  Future<WishlistItem> addToWishlist(Session s,int tourId) async {final uid=_uid(s);final x=await WishlistItem.db.findFirstRow(s,where:(t)=>t.userId.equals(uid)&t.tourId.equals(tourId));if(x!=null)return x;return WishlistItem.db.insertRow(s,WishlistItem(userId:uid,tourId:tourId,createdAt:DateTime.now()));}
  Future<bool> removeFromWishlist(Session s,int tourId) async {final x=await WishlistItem.db.findFirstRow(s,where:(t)=>t.userId.equals(_uid(s))&t.tourId.equals(tourId));if(x==null)return false;await WishlistItem.db.deleteRow(s,x);return true;}
}
