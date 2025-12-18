import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../app_router.dart';
import '../models/app_task.dart';
import '../state/auth_provider.dart';
import '../state/task_provider.dart';
import '../widgets/hero_card.dart';
import '../widgets/section_title.dart';
import '../widgets/task_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TaskProvider>().tasks;
    final completed = tasks.where((t) => t.isDone).length;
    final user = context.watch<AuthProvider>().user;
    final now = DateTime.now();
    final today = tasks.where(
      (t) =>
          t.dueDate.year == now.year &&
          t.dueDate.month == now.month &&
          t.dueDate.day == now.day,
    );
    final overdue =
        tasks.where((t) => !t.isDone && t.dueDate.isBefore(DateTime(
              now.year,
              now.month,
              now.day,
            )));

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async {},
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Bonjour ${user?.email?.split('@').first ?? 'ami'} !',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            HeroCard(
              tag: 'hero-dashboard-profile',
              title: 'Profil et objectifs',
              subtitle: 'Consultez vos stats et mettez a jour votre profil',
              icon: Icons.person,
              onTap: () => Navigator.pushNamed(context, AppRouter.profile),
            ),
            const SizedBox(height: 16),
            _StatsRow(
              total: tasks.length,
              completed: completed,
              today: today.length,
              overdue: overdue.length,
            ),
            const SizedBox(height: 16),
            Lottie.network(
              'https://assets9.lottiefiles.com/packages/lf20_3vbOcw.json',
              height: 120,
              repeat: true,
            ),
            const SizedBox(height: 12),
            const SectionTitle(title: 'Taches recentes'),
            if (tasks.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Aucune tache pour le moment. Ajoutez-en une depuis l\'onglet Taches.',
                ),
              )
            else
              ...tasks.take(2).map((task) => TaskCard(task: task)),
            const SizedBox(height: 12),
            SectionTitle(
              title: 'Planning rapide',
              action: TextButton(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRouter.home, arguments: 1),
                child: const Text('Aller au planning'),
              ),
            ),
            const SizedBox(height: 6),
            _IdeaPreview(tasks: tasks),
          ],
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({
    required this.total,
    required this.completed,
    required this.today,
    required this.overdue,
  });

  final int total;
  final int completed;
  final int today;
  final int overdue;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        _StatCard(
          label: 'Tâches',
          value: '$total',
          color: scheme.primary,
        ),
        const SizedBox(width: 12),
        _StatCard(
          label: 'Terminées',
          value: '$completed',
          color: scheme.secondary,
        ),
        const SizedBox(width: 12),
        _StatCard(
          label: 'Aujourd\'hui',
          value: '$today',
          color: scheme.tertiary,
        ),
        const SizedBox(width: 12),
        _StatCard(
          label: 'En retard',
          value: '$overdue',
          color: Colors.redAccent,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IdeaPreview extends StatelessWidget {
  const _IdeaPreview({required this.tasks});

  final List<AppTask> tasks;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final todo = tasks.where((t) => !t.isDone).toList();
    final next = todo
        .where((t) =>
            t.dueDate.isAfter(DateTime(today.year, today.month, today.day)))
        .take(3)
        .toList();
    if (next.isEmpty) {
      return const Text('Aucune tache prochaine. Planifiez-en une !');
    }
    return Column(
      children: next
          .map(
            (t) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(t.title),
              subtitle: Text(
                '${t.dueDate.day}/${t.dueDate.month} - ${t.priority}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(
                context,
                AppRouter.taskDetail,
                arguments: t,
              ),
            ),
          )
          .toList(),
    );
  }
}
