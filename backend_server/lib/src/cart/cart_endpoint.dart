import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
class CartEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  String _uid(Session s){final id=s.authenticated?.userIdentifier;if(id==null)throw Exception('Authentication required.');return id;}
  Future<List<CartItem>> getCart(Session s)=>CartItem.db.find(s,where:(t)=>t.userId.equals(_uid(s)),orderBy:(t)=>t.createdAt,orderDescending:true);
  Future<CartItem> addToCart(Session s,int tourId,int quantity) async {final uid=_uid(s);if(quantity<1)throw Exception('Quantity must be at least 1.');final x=await CartItem.db.findFirstRow(s,where:(t)=>t.userId.equals(uid)&t.tourId.equals(tourId));if(x!=null){x.quantity+=quantity;return CartItem.db.updateRow(s,x);}return CartItem.db.insertRow(s,CartItem(userId:uid,tourId:tourId,quantity:quantity,createdAt:DateTime.now()));}
  Future<CartItem?> updateCartQuantity(Session s,int tourId,int quantity) async {final x=await CartItem.db.findFirstRow(s,where:(t)=>t.userId.equals(_uid(s))&t.tourId.equals(tourId));if(x==null)return null;if(quantity<=0){await CartItem.db.deleteRow(s,x);return null;}x.quantity=quantity;return CartItem.db.updateRow(s,x);}
  Future<bool> removeFromCart(Session s,int tourId) async {final x=await CartItem.db.findFirstRow(s,where:(t)=>t.userId.equals(_uid(s))&t.tourId.equals(tourId));if(x==null)return false;await CartItem.db.deleteRow(s,x);return true;}
  Future<void> clearCart(Session s) async {await CartItem.db.deleteWhere(s,where:(t)=>t.userId.equals(_uid(s)));}
  Future<double> getCartTotal(Session s) async {final items=await CartItem.db.find(s,where:(t)=>t.userId.equals(_uid(s)));double total=0;for(final i in items){final tour=await Tour.db.findById(s,i.tourId);if(tour!=null)total+=tour.price*i.quantity;}return total;}
}
