import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/article.dart';
import '../state/task_provider.dart';

class ExploreDetailScreen extends StatelessWidget {
  const ExploreDetailScreen({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Détail de l\'article')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: article.heroTag,
              child: Material(
                color: Colors.transparent,
                child: Text(
                  article.title,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.person, color: scheme.primary),
                const SizedBox(width: 8),
                Text(article.author),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: 1,
                  child: Text(
                    article.body,
                    style: const TextStyle(fontSize: 16, height: 1.4),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.add_task),
              label: const Text('Creer une tache depuis ce template'),
              onPressed: () async {
                final provider = context.read<TaskProvider>();
                try {
                  await provider.addTask(
                    title: article.title,
                    description: article.body,
                    dueDate: DateTime.now().add(const Duration(days: 3)),
                  );
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Tache creee a partir du template'),
                      ),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Erreur: $e')),
                    );
                  }
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
