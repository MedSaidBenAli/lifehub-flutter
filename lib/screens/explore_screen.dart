import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_task.dart';
import '../state/task_provider.dart';
import '../widgets/section_title.dart';
import '../widgets/task_card.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _priorityFilter = 'all';
  DateTime? _selectedDate;

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  List<AppTask> _applyFilters(List<AppTask> tasks) {
    final byPriority = _priorityFilter == 'all'
        ? tasks
        : tasks.where((t) => t.priority == _priorityFilter).toList();
    if (_selectedDate == null) return byPriority;
    return byPriority.where((t) => _isSameDay(t.dueDate, _selectedDate!)).toList();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, tasksProvider, _) {
        final tasks = tasksProvider.tasks;
        final filtered = _applyFilters(tasks);
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);

        List<AppTask> overdue = [];
        List<AppTask> todayTasks = [];
        List<AppTask> upcoming = [];

        if (_selectedDate == null) {
          for (final t in filtered) {
            final due = DateTime(t.dueDate.year, t.dueDate.month, t.dueDate.day);
            if (!t.isDone && due.isBefore(today)) {
              overdue.add(t);
            } else if (_isSameDay(due, today)) {
              todayTasks.add(t);
            } else if (due.isAfter(today)) {
              upcoming.add(t);
            }
          }
        } else {
          todayTasks = filtered;
        }

        return RefreshIndicator(
          onRefresh: () async {},
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Planning / Today',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                _selectedDate == null
                    ? 'Vue du jour, retard et a venir. Filtre par priorite ou date.'
                    : 'Taches du ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('Toutes'),
                    selected: _priorityFilter == 'all',
                    onSelected: (_) => setState(() => _priorityFilter = 'all'),
                  ),
                  ChoiceChip(
                    label: const Text('Haute'),
                    selected: _priorityFilter == 'high',
                    onSelected: (_) => setState(() => _priorityFilter = 'high'),
                  ),
                  ChoiceChip(
                    label: const Text('Normale'),
                    selected: _priorityFilter == 'normal',
                    onSelected: (_) => setState(() => _priorityFilter = 'normal'),
                  ),
                  ChoiceChip(
                    label: const Text('Basse'),
                    selected: _priorityFilter == 'low',
                    onSelected: (_) => setState(() => _priorityFilter = 'low'),
                  ),
                  FilterChip(
                    label: Text(
                      _selectedDate == null ? 'Filtrer par date' : 'Date choisie',
                    ),
                    selected: _selectedDate != null,
                    onSelected: (_) => _pickDate(),
                    onDeleted: _selectedDate == null
                        ? null
                        : () => setState(() => _selectedDate = null),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (_selectedDate != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionTitle(
                      title:
                          'Taches du ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                    ),
                    ...todayTasks.map((t) => TaskCard(task: t)),
                    if (todayTasks.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Text('Aucune tache a cette date.'),
                      ),
                  ],
                )
              else ...[
                const SectionTitle(title: 'Taches du jour'),
                if (todayTasks.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('Rien pour aujourd\'hui.'),
                  )
                else
                  ...todayTasks.map((t) => TaskCard(task: t)),
                const SizedBox(height: 12),
                const SectionTitle(title: 'Taches en retard'),
                if (overdue.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('Aucun retard.'),
                  )
                else
                  ...overdue.map((t) => TaskCard(task: t)),
                const SizedBox(height: 12),
                const SectionTitle(title: 'A venir'),
                if (upcoming.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('Rien a venir.'),
                  )
                else
                  ...upcoming.map((t) => TaskCard(task: t)),
              ],
            ],
          ),
        );
      },
    );
  }
}
