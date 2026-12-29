import '../models/models.dart';

/// Fictional demo data for local development. No real addresses or people.
abstract final class DemoData {
  static final List<User> users = [
    const User(
      id: 'u-owner-1',
      name: 'Maya Patel',
      email: 'maya@example.test',
      passwordHash: 'demo_hash_maya',
      role: UserRole.both,
      bio: 'Travelling family with two indoor cats and a balcony herb garden.',
      neighbourhood: 'Oakridge East',
      plantExperience: 'Balcony herbs and succulents',
      petExperience: 'Cats and small dogs',
      availabilityNote: 'Available weekends in January',
      verificationStatus: VerificationStatus.verified,
    ),
    const User(
      id: 'u-sitter-1',
      name: 'Samira Chen',
      email: 'samira@example.test',
      passwordHash: 'demo_hash_samira',
      role: UserRole.sitter,
      bio: 'Neighbour who works remotely and loves caring for plants and pets.',
      neighbourhood: 'Oakridge East',
      plantExperience: 'Indoor plants, watering schedules, orchids',
      petExperience: '3 years caring for cats and dogs',
      availabilityNote: 'Available weekdays and weekends',
      verificationStatus: VerificationStatus.verified,
    ),
    const User(
      id: 'u-sitter-2',
      name: 'Liam Brooks',
      email: 'liam@example.test',
      passwordHash: 'demo_hash_liam',
      role: UserRole.sitter,
      bio: 'Quiet university student interested in local house sits.',
      neighbourhood: 'Maple Park',
      plantExperience: 'Basic houseplant watering',
      petExperience: 'Dogs',
      availabilityNote: 'Evenings and weekends',
      verificationStatus: VerificationStatus.pending,
    ),
    const User(
      id: 'u-admin-1',
      name: 'Admin User',
      email: 'admin@example.test',
      passwordHash: 'demo_hash_admin',
      role: UserRole.both,
      bio: 'Community safety and verification reviewer.',
      neighbourhood: 'Central District',
      verificationStatus: VerificationStatus.verified,
      isAdmin: true,
    ),
  ];

  static final List<Home> homes = [
    const Home(
      id: 'h-1',
      ownerId: 'u-owner-1',
      title: 'Sunny Apartment with Balcony Garden',
      approximateArea: 'Oakridge East (near Elm Park)',
      description: 'Bright two-bedroom apartment with indoor plants and two calm cats.',
      plantsInfo: 'Water balcony herbs every morning; mist ferns twice a week.',
      petCareNeeds: 'Feed Mochi & Pepper at 08:00 and 18:00; refresh water bowl daily.',
      parcelInstructions: 'Please hold small parcels inside the hallway console.',
      householdNotes: 'Quiet building after 22:00.',
      exactAddress: '101 Fictional Lane, Apt 4B, Demo City',
      entryInstructions: 'Demo lockbox code: 0000 (shared only during sit window).',
      emergencyContact: 'Neighbour Desk (Demo): 555-0100',
    ),
  ];

  static final List<SitRequest> sits = [
    SitRequest(
      id: 's-1',
      homeId: 'h-1',
      ownerId: 'u-owner-1',
      startDate: DateTime(2026, 12, 30),
      endDate: DateTime(2027, 1, 5),
      tasksSummary: 'Feed 2 cats twice daily, water balcony herbs, receive parcels.',
      requiredExperience: 'cats, plants',
      status: SitStatus.active,
      acceptedSitterId: 'u-sitter-1',
    ),
    SitRequest(
      id: 's-2',
      homeId: 'h-1',
      ownerId: 'u-owner-1',
      startDate: DateTime(2027, 1, 18),
      endDate: DateTime(2027, 1, 24),
      tasksSummary: 'Plant watering and parcel collection while away.',
      requiredExperience: 'plants',
      status: SitStatus.open,
    ),
  ];

  static final List<Checklist> checklists = [
    const Checklist(id: 'cl-1', sitId: 's-1', title: 'Daily Cat & Plant Care'),
  ];

  static final List<ChecklistItem> checklistItems = [
    ChecklistItem(
      id: 'ci-1',
      checklistId: 'cl-1',
      title: 'Feed Mochi & Pepper (morning)',
      category: 'Pet',
      isDaily: true,
      dueTime: '08:00',
      notes: 'Half pouch each plus fresh water.',
      completedAt: DateTime(2026, 12, 29, 8, 15),
    ),
    const ChecklistItem(
      id: 'ci-2',
      checklistId: 'cl-1',
      title: 'Water balcony herbs',
      category: 'Plant',
      isDaily: true,
      dueTime: '09:00',
      notes: 'Light watering for basil and mint.',
    ),
    const ChecklistItem(
      id: 'ci-3',
      checklistId: 'cl-1',
      title: 'Check hallway for parcels',
      category: 'Home',
      isDaily: true,
      dueTime: '17:30',
      notes: 'Log any deliveries in the Parcel Log.',
    ),
  ];

  static final List<Reminder> reminders = [
    Reminder(
      id: 'r-1',
      sitId: 's-1',
      itemId: 'ci-2',
      userId: 'u-sitter-1',
      title: 'Upcoming: Water balcony herbs (09:00)',
      scheduledFor: DateTime(2026, 12, 30, 8, 30),
    ),
  ];

  static final List<ParcelLog> parcels = [
    ParcelLog(
      id: 'p-1',
      sitId: 's-1',
      loggedBySitterId: 'u-sitter-1',
      receivedAt: DateTime(2026, 12, 29, 14, 20),
      note: 'Small cardboard box left by concierge; placed on hallway console.',
    ),
  ];

  static final List<MaintenanceReport> maintenanceReports = [
    MaintenanceReport(
      id: 'm-1',
      sitId: 's-1',
      reportedById: 'u-sitter-1',
      category: 'Plumbing',
      description: 'Slow drip under the kitchen sink; placed a small bowl underneath.',
      status: ReportStatus.open,
      createdAt: DateTime(2026, 12, 29, 16, 0),
    ),
  ];

  static final List<HouseManual> houseManuals = [
    const HouseManual(
      id: 'hm-1',
      sitId: 's-1',
      applianceInstructions: 'Kettle and coffee maker are on the left counter; unplug after use.',
      wifiDetails: 'Network: DemoHome-Guest (password shared locally during sit)',
      rubbishGuidance: 'Recycling goes out Tuesday evening; general waste Friday morning.',
      plantRoutine: 'Balcony herbs: water lightly every morning. Living room fern: mist Wed & Sun.',
      petRoutine: 'Cats eat at 08:00 and 18:00. Litter tray scooped every evening.',
      householdNotes: 'If anything urgent happens, message Maya or call the Neighbour Desk.',
    ),
  ];
}
