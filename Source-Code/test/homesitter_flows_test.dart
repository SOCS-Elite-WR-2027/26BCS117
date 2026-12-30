import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/data/demo_data.dart';
import 'package:rainwater_calculator/models/models.dart';
import 'package:rainwater_calculator/services/access_control_service.dart';
import 'package:rainwater_calculator/services/application_service.dart';
import 'package:rainwater_calculator/services/assistant_service.dart';
import 'package:rainwater_calculator/services/auth_service.dart';
import 'package:rainwater_calculator/services/checklist_service.dart';
import 'package:rainwater_calculator/services/location_share_service.dart';
import 'package:rainwater_calculator/services/maintenance_service.dart';
import 'package:rainwater_calculator/services/matching_service.dart';
import 'package:rainwater_calculator/services/parcel_service.dart';
import 'package:rainwater_calculator/services/reminder_service.dart';
import 'package:rainwater_calculator/services/scheduling_service.dart';

void main() {
  test('password hashing is deterministic and not plaintext', () {
    final hash = AuthService.hashPassword('secret123');
    expect(hash, isNot('secret123'));
    expect(hash, AuthService.hashPassword('secret123'));
  });

  test('matching ranks open sits by approximate area and experience', () {
    final matches = MatchingService.rankSits(
      sitter: DemoData.users[1],
      sits: DemoData.sits,
      homes: DemoData.homes,
      neighbourhoodFilter: 'Oakridge',
    );
    expect(matches, isNotEmpty);
    expect(matches.first.score, greaterThan(0));
  });

  test('scheduling detects overlapping bookings', () {
    final conflict = SchedulingService.hasConflict(
      existing: DemoData.sits,
      start: DateTime(2027, 1, 2),
      end: DateTime(2027, 1, 4),
      sitterId: 'u-sitter-1',
    );
    expect(conflict, isTrue);
  });

  test('verified sitter can apply and only one sitter is accepted', () {
    final service = ApplicationService();
    final sit = DemoData.sits.last;
    final sitter = DemoData.users[1];
    final app = service.apply(sitter: sitter, sit: sit, message: 'Happy to help');
    final accepted = service.accept(sit: sit, application: app, allSits: DemoData.sits);
    expect(accepted.acceptedSitterId, sitter.id);
    expect(accepted.status, SitStatus.accepted);
  });

  test('private access details hidden from non-participants and public redaction', () {
    final home = DemoData.homes.first;
    final sit = DemoData.sits.first;
    final stranger = DemoData.users[2];
    expect(
      AccessControlService.canViewPrivateHomeDetails(
        viewer: stranger,
        home: home,
        sit: sit,
        now: DateTime(2026, 12, 31),
      ),
      isFalse,
    );
    expect(AccessControlService.redactForPublic(home).exactAddress, isEmpty);
  });

  test('checklist reminders prevent duplicates', () {
    final checklist = ChecklistService();
    final item = checklist.addTask(checklistId: 'cl-t', title: 'Water fern', category: 'Plant');
    final reminders = ReminderService();
    final at = DateTime(2026, 12, 30, 9, 0);
    expect(reminders.scheduleOnce(sitId: 's-1', item: item, userId: 'u-1', scheduledFor: at), isNotNull);
    expect(reminders.scheduleOnce(sitId: 's-1', item: item, userId: 'u-1', scheduledFor: at), isNull);
  });

  test('parcel log and maintenance reports work for accepted sitter', () {
    final sit = DemoData.sits.first;
    final sitter = DemoData.users[1];
    final parcels = ParcelService();
    final p = parcels.logParcel(sit: sit, sitter: sitter, note: 'Box received');
    expect(parcels.markCollected(p.id).collected, isTrue);

    final maint = MaintenanceService();
    final r = maint.createReport(sit: sit, sitter: sitter, category: 'Plumbing', description: 'Drip');
    expect(maint.updateStatus(r.id, ReportStatus.resolved).status, ReportStatus.resolved);
  });

  test('assistant directs urgent issues to owner/emergency contact', () {
    final reply = AssistantService.answerQuestion(
      question: 'There is a gas leak!',
      manual: DemoData.houseManuals.first,
      checklistItems: DemoData.checklistItems,
      emergencyContact: DemoData.homes.first.emergencyContact,
    );
    expect(reply.toLowerCase(), contains('urgent'));
  });

  test('location sharing requires consent and stops after sit ends', () {
    final loc = LocationShareService();
    final sit = DemoData.sits.first;
    final sitter = DemoData.users[1];
    final owner = DemoData.users.first;
    expect(
      () => loc.startSharing(
        sit: sit,
        sitter: sitter,
        explicitConsent: false,
        currentLabel: 'Oakridge',
        now: DateTime(2026, 12, 31),
      ),
      throwsStateError,
    );
    final session = loc.startSharing(
      sit: sit,
      sitter: sitter,
      explicitConsent: true,
      currentLabel: 'Oakridge',
      now: DateTime(2026, 12, 31),
    );
    expect(
      loc.canView(viewer: owner, session: session, sit: sit, now: DateTime(2026, 12, 31)),
      isTrue,
    );
    expect(
      loc.canView(viewer: owner, session: session, sit: sit, now: DateTime(2027, 1, 10)),
      isFalse,
    );
  });
}
