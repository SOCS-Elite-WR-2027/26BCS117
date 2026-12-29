import '../models/models.dart';

/// Builds checklists and tracks task completion with timestamps.
class ChecklistService {
  final List<ChecklistItem> _items = [];

  List<ChecklistItem> itemsFor(String checklistId) =>
      _items.where((i) => i.checklistId == checklistId).toList();

  ChecklistItem addTask({
    required String checklistId,
    required String title,
    required String category,
    bool isDaily = false,
    String dueTime = '09:00',
    String notes = '',
  }) {
    final item = ChecklistItem(
      id: 'ci-${DateTime.now().microsecondsSinceEpoch}',
      checklistId: checklistId,
      title: title.trim(),
      category: category.trim(),
      isDaily: isDaily,
      dueTime: dueTime,
      notes: notes.trim(),
    );
    _items.add(item);
    return item;
  }

  ChecklistItem markCompleted(String itemId, {DateTime? at}) {
    final idx = _items.indexWhere((i) => i.id == itemId);
    if (idx == -1) throw StateError('Checklist item not found.');
    final old = _items[idx];
    final updated = ChecklistItem(
      id: old.id,
      checklistId: old.checklistId,
      title: old.title,
      category: old.category,
      isDaily: old.isDaily,
      dueTime: old.dueTime,
      notes: old.notes,
      completedAt: at ?? DateTime.now(),
    );
    _items[idx] = updated;
    return updated;
  }

  double progressFor(String checklistId) {
    final list = itemsFor(checklistId);
    if (list.isEmpty) return 0;
    final done = list.where((i) => i.isCompleted).length;
    return done / list.length;
  }
}
