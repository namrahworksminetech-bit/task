import 'package:flutter/material.dart';
import 'todo_model.dart';
import 'todo_repository.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final _repo = TodoRepository();
  final _controller = TextEditingController();
  List<Todo> _todos = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final todos = await _repo.load();
    setState(() => _todos = todos);
  }

  void _add() {
    final title = _controller.text.trim();
    if (title.isEmpty) return;
    setState(() {
      _todos.add(Todo(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
      ));
      _controller.clear();
    });
    _repo.save(_todos);
  }

  void _toggle(int i) {
    setState(
        () => _todos[i] = _todos[i].copyWith(completed: !_todos[i].completed));
    _repo.save(_todos);
  }

  void _delete(int i) {
    setState(() => _todos.removeAt(i));
    _repo.save(_todos);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final doneCount = _todos.where((t) => t.completed).length;

    return Scaffold(
      appBar: AppBar(title: const Text('To-Do')),
      body: Column(
        children: [
          // Add bar.
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => _add(),
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      hintText: 'Add a task…',
                      prefixIcon: const Icon(Icons.edit_outlined),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  height: 48,
                  child: FilledButton(
                    onPressed: _add,
                    child: const Icon(Icons.add),
                  ),
                ),
              ],
            ),
          ),

          // Progress header.
          if (_todos.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '$doneCount of ${_todos.length} done',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ),
            ),

          // List / empty state.
          Expanded(
            child: _todos.isEmpty
                ? _EmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
                    itemCount: _todos.length,
                    itemBuilder: (_, i) {
                      final todo = _todos[i];
                      return Dismissible(
                        key: ValueKey(todo.id),
                        direction: DismissDirection.endToStart,
                        onDismissed: (_) => _delete(i),
                        background: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.only(right: 20),
                          alignment: Alignment.centerRight,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.errorContainer,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(Icons.delete_outline,
                                  color: theme.colorScheme.onErrorContainer),
                              const SizedBox(width: 6),
                              Text('Delete',
                                  style: TextStyle(
                                      color:
                                          theme.colorScheme.onErrorContainer)),
                            ],
                          ),
                        ),
                        child: Card(
                          elevation: 0,
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          color: theme.colorScheme.surfaceContainerHighest,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                          child: ListTile(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                            leading: Checkbox(
                              value: todo.completed,
                              shape: const CircleBorder(),
                              onChanged: (_) => _toggle(i),
                            ),
                            title: Text(
                              todo.title,
                              style: TextStyle(
                                decoration: todo.completed
                                    ? TextDecoration.lineThrough
                                    : null,
                                color: todo.completed
                                    ? theme.colorScheme.onSurfaceVariant
                                    : null,
                              ),
                            ),
                            onTap: () => _toggle(i),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.task_alt,
              size: 64, color: theme.colorScheme.outlineVariant),
          const SizedBox(height: 12),
          Text('No tasks yet',
              style: theme.textTheme.titleMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 4),
          Text('Add one above to get started.',
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}
