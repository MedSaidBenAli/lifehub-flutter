import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_router.dart';
import '../state/task_provider.dart';
import '../widgets/task_card.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, tasks, _) {
        if (tasks.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (tasks.error != null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Erreur Firestore: ${tasks.error}'),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, AppRouter.addTask),
                  child: const Text('Créer une première tâche'),
                ),
              ],
            ),
          );
        }
        if (tasks.tasks.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Aucune tâche enregistrée.'),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRouter.addTask),
                  child: const Text('Ajouter une tâche'),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: tasks.tasks.length,
          itemBuilder: (context, index) {
            return TaskCard(task: tasks.tasks[index]);
          },
        );
      },
    );
  }
}
