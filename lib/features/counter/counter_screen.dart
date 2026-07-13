import 'package:flutter/material.dart';
import 'counter_history.dart';

/// Uses setState — single self-contained screen, no shared state needed.
/// All history logic lives in CounterHistory, not here.
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  final _history = CounterHistory();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Spacer(),
            Text('${_history.value}', style: theme.textTheme.displayLarge),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FilledButton.tonal(
                  onPressed: () => setState(_history.decrement),
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 16),
                FilledButton(
                  onPressed: () => setState(_history.increment),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed:
                      _history.canUndo ? () => setState(_history.undo) : null,
                  icon: const Icon(Icons.undo),
                  label: const Text('Undo'),
                ),
                const SizedBox(width: 16),
                OutlinedButton.icon(
                  onPressed:
                      _history.canRedo ? () => setState(_history.redo) : null,
                  icon: const Icon(Icons.redo),
                  label: const Text('Redo'),
                ),
              ],
            ),
            const Spacer(),
            for (final entry in _history.recentLog)
              Text('• $entry', style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
