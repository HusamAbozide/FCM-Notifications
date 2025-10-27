import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference groupsCollection =
      FirebaseFirestore.instance.collection('social_groups');

  Future<void> addGroup(String name, String type) async {
    await groupsCollection.add({
      'name': name,
      'type': type,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getGroupsStream() {
    return groupsCollection.orderBy('createdAt', descending: true).snapshots();
  }
}
