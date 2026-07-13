/// Counter value history with undo/redo, capped at [maxHistory] steps.
/// Current value is always `_values[_index]`.
class CounterHistory {
  final int maxHistory;
  final List<int> _values = [0];
  final List<String> _log = [];
  int _index = 0;

  CounterHistory({this.maxHistory = 10});

  int get value => _values[_index];
  bool get canUndo => _index > 0;
  bool get canRedo => _index < _values.length - 1;

  /// Last 3 actions, newest first.
  List<String> get recentLog =>
      _log.reversed.take(3).toList();

  void increment() => _push(value + 1, 'Incremented to ${value + 1}');
  void decrement() => _push(value - 1, 'Decremented to ${value - 1}');

  void undo() {
    if (!canUndo) return;
    _index--;
    _log.add('Undo → $value');
  }

  void redo() {
    if (!canRedo) return;
    _index++;
    _log.add('Redo → $value');
  }

  void _push(int next, String label) {
    // Drop any redo branch, then add the new value.
    _values.removeRange(_index + 1, _values.length);
    _values.add(next);
    _index++;

    // Keep at most maxHistory undo steps.
    if (_values.length > maxHistory + 1) {
      _values.removeAt(0);
      _index--;
    }
    _log.add(label);
  }
}
