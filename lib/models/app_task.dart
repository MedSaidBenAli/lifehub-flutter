import 'package:cloud_firestore/cloud_firestore.dart';

class AppTask {
  AppTask({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.isDone,
    required this.priority,
    required this.userId,
  });

  final String id;
  final String title;
  final String description;
  final DateTime dueDate;
  final bool isDone;
  final String priority; // low, normal, high
  final String userId;

  factory AppTask.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return AppTask(
      id: doc.id,
      title: data['title'] as String? ?? '',
      description: data['description'] as String? ?? '',
      dueDate: (data['dueDate'] as Timestamp).toDate(),
      isDone: data['isDone'] as bool? ?? false,
      priority: data['priority'] as String? ?? 'normal',
      userId: data['userId'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'dueDate': Timestamp.fromDate(dueDate),
      'isDone': isDone,
      'priority': priority,
      'userId': userId,
    };
  }

  AppTask copyWith({
    String? title,
    String? description,
    DateTime? dueDate,
    bool? isDone,
    String? priority,
  }) {
    return AppTask(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      isDone: isDone ?? this.isDone,
      priority: priority ?? this.priority,
      userId: userId,
    );
  }
}
