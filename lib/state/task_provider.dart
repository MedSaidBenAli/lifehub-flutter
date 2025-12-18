import 'dart:async';

import 'package:flutter/material.dart';

import '../models/app_task.dart';
import '../services/firestore_service.dart';

class TaskProvider extends ChangeNotifier {
  TaskProvider({required this.firestoreService});

  final FirestoreService firestoreService;
  List<AppTask> tasks = [];
  bool loading = false;
  String? error;

  StreamSubscription<List<AppTask>>? _subscription;
  String? _userId;

  void attachToUser(String? userId) {
    if (_userId == userId) return;
    _subscription?.cancel();
    tasks = [];
    _userId = userId;
    if (userId == null) {
      notifyListeners();
      return;
    }
    loading = true;
    notifyListeners();
    _subscription = firestoreService.tasksForUser(userId).listen(
      (event) {
        tasks = event;
        loading = false;
        error = null;
        notifyListeners();
      },
      onError: (e) {
        loading = false;
        error = e.toString();
        notifyListeners();
      },
    );
  }

  Future<void> addTask({
    required String title,
    required String description,
    required DateTime dueDate,
    String priority = 'normal',
  }) async {
    if (_userId == null) {
      throw Exception('Aucun utilisateur connecté');
    }
    await firestoreService.addTask(
      AppTask(
        id: '',
        title: title,
        description: description,
        dueDate: dueDate,
        isDone: false,
        priority: priority,
        userId: _userId!,
      ),
    );
  }

  Future<void> toggleTask(AppTask task, bool isDone) async {
    await firestoreService.toggleTask(task, isDone);
  }

  Future<void> deleteTask(AppTask task) async {
    await firestoreService.deleteTask(task);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
