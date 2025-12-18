import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_task.dart';
import '../state/task_provider.dart';

class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({super.key, required this.task});

  final AppTask task;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Détail de la tâche')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'task-${task.id}',
              child: Material(
                color: Colors.transparent,
                child: Text(
                  task.title,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  task.isDone ? Icons.check_circle : Icons.timelapse,
                  color: scheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  task.isDone ? 'Terminée' : 'En cours',
                  style: TextStyle(color: scheme.primary),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.flag, size: 18),
                const SizedBox(width: 8),
                Text(
                  task.priority == 'high'
                      ? 'Priorité haute'
                      : task.priority == 'low'
                          ? 'Priorité basse'
                          : 'Priorité normale',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Échéance : ${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}',
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  task.description,
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () =>
                        context.read<TaskProvider>().toggleTask(task, !task.isDone),
                    child: Text(task.isDone
                        ? 'Marquer en cours'
                        : 'Marquer terminé'),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    await context.read<TaskProvider>().deleteTask(task);
                    if (context.mounted) Navigator.pop(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
