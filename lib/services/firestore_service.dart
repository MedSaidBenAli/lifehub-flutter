import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/app_task.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _collection(String userId) {
    return _db.collection('users').doc(userId).collection('tasks');
  }

  Stream<List<AppTask>> tasksForUser(String userId) {
    return _collection(userId).orderBy('dueDate').snapshots().map(
          (snapshot) => snapshot.docs.map(AppTask.fromDoc).toList(),
        );
  }

  Future<void> addTask(AppTask task) async {
    await _collection(task.userId).add(task.toMap());
  }

  Future<void> updateTask(AppTask task) async {
    await _collection(task.userId).doc(task.id).update(task.toMap());
  }

  Future<void> toggleTask(AppTask task, bool isDone) async {
    await _collection(task.userId).doc(task.id).update({'isDone': isDone});
  }

  Future<void> deleteTask(AppTask task) async {
    await _collection(task.userId).doc(task.id).delete();
  }
}
