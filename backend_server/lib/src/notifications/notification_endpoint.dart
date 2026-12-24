import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
class NotificationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  String _uid(Session s){final id=s.authenticated?.userIdentifier;if(id==null)throw Exception('Authentication required.');return id;}
  Future<List<Notification>> getNotifications(Session s)=>Notification.db.find(s,where:(t)=>t.userId.equals(_uid(s)),orderBy:(t)=>t.createdAt,orderDescending:true);
  Future<int> getUnreadCount(Session s)=>Notification.db.count(s,where:(t)=>t.userId.equals(_uid(s))&t.isRead.equals(false));
  Future<bool> markAsRead(Session s,int id) async {final n=await Notification.db.findById(s,id);if(n==null||n.userId!=_uid(s))return false;n.isRead=true;await Notification.db.updateRow(s,n);return true;}
  Future<void> markAllAsRead(Session s) async {final rows=await Notification.db.find(s,where:(t)=>t.userId.equals(_uid(s))&t.isRead.equals(false));for(final n in rows){n.isRead=true;await Notification.db.updateRow(s,n);}}
}
