import '../models/models.dart';

/// Schedules in-app plant, pet, and checklist reminders without duplicates.
class ReminderService {
  final List<Reminder> _reminders = [];
  bool remindersEnabled = true;

  List<Reminder> get reminders => List.unmodifiable(_reminders);

  Reminder? scheduleOnce({
    required String sitId,
    required ChecklistItem item,
    required String userId,
    required DateTime scheduledFor,
  }) {
    if (!remindersEnabled) return null;
    final exists = _reminders.any(
      (r) =>
          r.sitId == sitId &&
          r.itemId == item.id &&
          r.userId == userId &&
          r.scheduledFor == scheduledFor,
    );
    if (exists) return null;

    final reminder = Reminder(
      id: 'rem-${DateTime.now().microsecondsSinceEpoch}',
      sitId: sitId,
      itemId: item.id,
      userId: userId,
      title: 'Upcoming: ${item.title} (${item.dueTime})',
      scheduledFor: scheduledFor,
      sent: true,
    );
    _reminders.add(reminder);
    return reminder;
  }

  List<ChecklistItem> missedTasks(List<ChecklistItem> items) =>
      items.where((i) => !i.isCompleted).toList();
}
