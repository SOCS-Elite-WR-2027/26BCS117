import '../models/models.dart';

/// Grounded local help assistant that answers only from the sit manual & checklist.
class AssistantService {
  static const _urgentKeywords = [
    'fire',
    'smoke',
    'gas',
    'leak',
    'flood',
    'injury',
    'emergency',
    'urgent',
    'locked out',
    'break-in',
  ];

  static String answerQuestion({
    required String question,
    required HouseManual? manual,
    required List<ChecklistItem> checklistItems,
    required String emergencyContact,
  }) {
    final q = question.trim().toLowerCase();
    if (_urgentKeywords.any(q.contains)) {
      return 'This sounds urgent or safety-related. Please contact the owner immediately'
          '${emergencyContact.isNotEmpty ? ' or call emergency contact: $emergencyContact' : ''}.';
    }

    if (manual != null) {
      if (q.contains('wifi') || q.contains('wi-fi') || q.contains('internet')) {
        return manual.wifiDetails.isNotEmpty
            ? manual.wifiDetails
            : 'I do not have Wi-Fi details in this sit manual. Please ask the owner.';
      }
      if (q.contains('rubbish') || q.contains('trash') || q.contains('bin') || q.contains('recycling')) {
        return manual.rubbishGuidance.isNotEmpty
            ? manual.rubbishGuidance
            : 'I do not have rubbish collection instructions in this sit manual. Please ask the owner.';
      }
      if (q.contains('plant') || q.contains('water') || q.contains('herb')) {
        return manual.plantRoutine.isNotEmpty
            ? manual.plantRoutine
            : 'I do not have plant care instructions in this sit manual. Please ask the owner.';
      }
      if (q.contains('pet') || q.contains('cat') || q.contains('dog') || q.contains('feed')) {
        return manual.petRoutine.isNotEmpty
            ? manual.petRoutine
            : 'I do not have pet care instructions in this sit manual. Please ask the owner.';
      }
      if (q.contains('appliance') || q.contains('coffee') || q.contains('kettle') || q.contains('oven')) {
        return manual.applianceInstructions.isNotEmpty
            ? manual.applianceInstructions
            : 'I do not have appliance instructions in this sit manual. Please ask the owner.';
      }
    }

    final matchingTask = checklistItems.where(
      (i) => q.split(' ').any((word) => word.length > 3 && i.title.toLowerCase().contains(word)),
    );
    if (matchingTask.isNotEmpty) {
      final t = matchingTask.first;
      return 'Checklist task "${t.title}" (${t.dueTime}): ${t.notes.isNotEmpty ? t.notes : 'No extra notes provided.'}';
    }

    return 'I do not know the answer from the information provided for this sit. Please message the owner directly.';
  }
}
