// HomeSitter data models for local JSON persistence via shared_preferences.

enum UserRole { owner, sitter, both }

enum VerificationStatus { unverified, pending, verified }

enum SitStatus { open, accepted, active, completed, cancelled }

enum ApplicationStatus { pending, accepted, declined }

enum ReportStatus { open, inProgress, resolved }

enum SwapStatus { pending, ownerAccepted, accepted, declined }

class User {
  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.passwordHash,
    required this.role,
    this.bio = '',
    this.neighbourhood = '',
    this.photoUrl = '',
    this.plantExperience = '',
    this.petExperience = '',
    this.availabilityNote = '',
    this.verificationStatus = VerificationStatus.unverified,
    this.isAdmin = false,
  });

  final String id;
  final String name;
  final String email;
  final String passwordHash;
  final UserRole role;
  final String bio;
  final String neighbourhood;
  final String photoUrl;
  final String plantExperience;
  final String petExperience;
  final String availabilityNote;
  final VerificationStatus verificationStatus;
  final bool isAdmin;

  User copyWith({
    String? name,
    UserRole? role,
    String? bio,
    String? neighbourhood,
    String? photoUrl,
    String? plantExperience,
    String? petExperience,
    String? availabilityNote,
    VerificationStatus? verificationStatus,
  }) =>
      User(
        id: id,
        name: name ?? this.name,
        email: email,
        passwordHash: passwordHash,
        role: role ?? this.role,
        bio: bio ?? this.bio,
        neighbourhood: neighbourhood ?? this.neighbourhood,
        photoUrl: photoUrl ?? this.photoUrl,
        plantExperience: plantExperience ?? this.plantExperience,
        petExperience: petExperience ?? this.petExperience,
        availabilityNote: availabilityNote ?? this.availabilityNote,
        verificationStatus: verificationStatus ?? this.verificationStatus,
        isAdmin: isAdmin,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'passwordHash': passwordHash,
        'role': role.name,
        'bio': bio,
        'neighbourhood': neighbourhood,
        'photoUrl': photoUrl,
        'plantExperience': plantExperience,
        'petExperience': petExperience,
        'availabilityNote': availabilityNote,
        'verificationStatus': verificationStatus.name,
        'isAdmin': isAdmin,
      };

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'] as String,
        name: json['name'] as String,
        email: json['email'] as String,
        passwordHash: json['passwordHash'] as String,
        role: UserRole.values.byName(json['role'] as String),
        bio: json['bio'] as String? ?? '',
        neighbourhood: json['neighbourhood'] as String? ?? '',
        photoUrl: json['photoUrl'] as String? ?? '',
        plantExperience: json['plantExperience'] as String? ?? '',
        petExperience: json['petExperience'] as String? ?? '',
        availabilityNote: json['availabilityNote'] as String? ?? '',
        verificationStatus: VerificationStatus.values
            .byName(json['verificationStatus'] as String? ?? 'unverified'),
        isAdmin: json['isAdmin'] as bool? ?? false,
      );
}

class Home {
  const Home({
    required this.id,
    required this.ownerId,
    required this.title,
    required this.approximateArea,
    required this.description,
    this.plantsInfo = '',
    this.petCareNeeds = '',
    this.parcelInstructions = '',
    this.householdNotes = '',
    this.photoUrls = const [],
    this.exactAddress = '',
    this.entryInstructions = '',
    this.emergencyContact = '',
  });

  final String id;
  final String ownerId;
  final String title;
  final String approximateArea;
  final String description;
  final String plantsInfo;
  final String petCareNeeds;
  final String parcelInstructions;
  final String householdNotes;
  final List<String> photoUrls;
  // Private fields: exposed only to owner and accepted sitter during sit window.
  final String exactAddress;
  final String entryInstructions;
  final String emergencyContact;

  Map<String, dynamic> toJson() => {
        'id': id,
        'ownerId': ownerId,
        'title': title,
        'approximateArea': approximateArea,
        'description': description,
        'plantsInfo': plantsInfo,
        'petCareNeeds': petCareNeeds,
        'parcelInstructions': parcelInstructions,
        'householdNotes': householdNotes,
        'photoUrls': photoUrls,
        'exactAddress': exactAddress,
        'entryInstructions': entryInstructions,
        'emergencyContact': emergencyContact,
      };

  factory Home.fromJson(Map<String, dynamic> json) => Home(
        id: json['id'] as String,
        ownerId: json['ownerId'] as String,
        title: json['title'] as String,
        approximateArea: json['approximateArea'] as String,
        description: json['description'] as String,
        plantsInfo: json['plantsInfo'] as String? ?? '',
        petCareNeeds: json['petCareNeeds'] as String? ?? '',
        parcelInstructions: json['parcelInstructions'] as String? ?? '',
        householdNotes: json['householdNotes'] as String? ?? '',
        photoUrls: List<String>.from(json['photoUrls'] as List? ?? []),
        exactAddress: json['exactAddress'] as String? ?? '',
        entryInstructions: json['entryInstructions'] as String? ?? '',
        emergencyContact: json['emergencyContact'] as String? ?? '',
      );
}

class SitRequest {
  const SitRequest({
    required this.id,
    required this.homeId,
    required this.ownerId,
    required this.startDate,
    required this.endDate,
    required this.tasksSummary,
    this.requiredExperience = '',
    this.status = SitStatus.open,
    this.acceptedSitterId,
  });

  final String id;
  final String homeId;
  final String ownerId;
  final DateTime startDate;
  final DateTime endDate;
  final String tasksSummary;
  final String requiredExperience;
  final SitStatus status;
  final String? acceptedSitterId;

  Map<String, dynamic> toJson() => {
        'id': id,
        'homeId': homeId,
        'ownerId': ownerId,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'tasksSummary': tasksSummary,
        'requiredExperience': requiredExperience,
        'status': status.name,
        'acceptedSitterId': acceptedSitterId,
      };

  factory SitRequest.fromJson(Map<String, dynamic> json) => SitRequest(
        id: json['id'] as String,
        homeId: json['homeId'] as String,
        ownerId: json['ownerId'] as String,
        startDate: DateTime.parse(json['startDate'] as String),
        endDate: DateTime.parse(json['endDate'] as String),
        tasksSummary: json['tasksSummary'] as String,
        requiredExperience: json['requiredExperience'] as String? ?? '',
        status: SitStatus.values.byName(json['status'] as String),
        acceptedSitterId: json['acceptedSitterId'] as String?,
      );
}

class Application {
  const Application({
    required this.id,
    required this.sitId,
    required this.sitterId,
    required this.message,
    this.status = ApplicationStatus.pending,
    required this.createdAt,
  });

  final String id;
  final String sitId;
  final String sitterId;
  final String message;
  final ApplicationStatus status;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sitId': sitId,
        'sitterId': sitterId,
        'message': message,
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Application.fromJson(Map<String, dynamic> json) => Application(
        id: json['id'] as String,
        sitId: json['sitId'] as String,
        sitterId: json['sitterId'] as String,
        message: json['message'] as String,
        status: ApplicationStatus.values.byName(json['status'] as String),
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}

class Checklist {
  const Checklist({required this.id, required this.sitId, required this.title});

  final String id;
  final String sitId;
  final String title;

  Map<String, dynamic> toJson() => {'id': id, 'sitId': sitId, 'title': title};

  factory Checklist.fromJson(Map<String, dynamic> json) => Checklist(
        id: json['id'] as String,
        sitId: json['sitId'] as String,
        title: json['title'] as String,
      );
}

class ChecklistItem {
  const ChecklistItem({
    required this.id,
    required this.checklistId,
    required this.title,
    required this.category,
    this.isDaily = false,
    this.dueTime = '09:00',
    this.notes = '',
    this.completedAt,
  });

  final String id;
  final String checklistId;
  final String title;
  final String category;
  final bool isDaily;
  final String dueTime;
  final String notes;
  final DateTime? completedAt;

  bool get isCompleted => completedAt != null;

  Map<String, dynamic> toJson() => {
        'id': id,
        'checklistId': checklistId,
        'title': title,
        'category': category,
        'isDaily': isDaily,
        'dueTime': dueTime,
        'notes': notes,
        'completedAt': completedAt?.toIso8601String(),
      };

  factory ChecklistItem.fromJson(Map<String, dynamic> json) => ChecklistItem(
        id: json['id'] as String,
        checklistId: json['checklistId'] as String,
        title: json['title'] as String,
        category: json['category'] as String,
        isDaily: json['isDaily'] as bool? ?? false,
        dueTime: json['dueTime'] as String? ?? '09:00',
        notes: json['notes'] as String? ?? '',
        completedAt: json['completedAt'] != null
            ? DateTime.parse(json['completedAt'] as String)
            : null,
      );
}

class Reminder {
  const Reminder({
    required this.id,
    required this.sitId,
    required this.itemId,
    required this.userId,
    required this.title,
    required this.scheduledFor,
    this.sent = false,
    this.dismissed = false,
  });

  final String id;
  final String sitId;
  final String itemId;
  final String userId;
  final String title;
  final DateTime scheduledFor;
  final bool sent;
  final bool dismissed;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sitId': sitId,
        'itemId': itemId,
        'userId': userId,
        'title': title,
        'scheduledFor': scheduledFor.toIso8601String(),
        'sent': sent,
        'dismissed': dismissed,
      };

  factory Reminder.fromJson(Map<String, dynamic> json) => Reminder(
        id: json['id'] as String,
        sitId: json['sitId'] as String,
        itemId: json['itemId'] as String,
        userId: json['userId'] as String,
        title: json['title'] as String,
        scheduledFor: DateTime.parse(json['scheduledFor'] as String),
        sent: json['sent'] as bool? ?? false,
        dismissed: json['dismissed'] as bool? ?? false,
      );
}

class PhotoUpdate {
  const PhotoUpdate({
    required this.id,
    required this.sitId,
    required this.sitterId,
    required this.caption,
    required this.fileRef,
    required this.createdAt,
    this.metadataStripped = true,
  });

  final String id;
  final String sitId;
  final String sitterId;
  final String caption;
  final String fileRef;
  final DateTime createdAt;
  final bool metadataStripped;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sitId': sitId,
        'sitterId': sitterId,
        'caption': caption,
        'fileRef': fileRef,
        'createdAt': createdAt.toIso8601String(),
        'metadataStripped': metadataStripped,
      };

  factory PhotoUpdate.fromJson(Map<String, dynamic> json) => PhotoUpdate(
        id: json['id'] as String,
        sitId: json['sitId'] as String,
        sitterId: json['sitterId'] as String,
        caption: json['caption'] as String,
        fileRef: json['fileRef'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
        metadataStripped: json['metadataStripped'] as bool? ?? true,
      );
}

class ParcelLog {
  const ParcelLog({
    required this.id,
    required this.sitId,
    required this.loggedBySitterId,
    required this.receivedAt,
    required this.note,
    this.photoRef = '',
    this.collected = false,
  });

  final String id;
  final String sitId;
  final String loggedBySitterId;
  final DateTime receivedAt;
  final String note;
  final String photoRef;
  final bool collected;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sitId': sitId,
        'loggedBySitterId': loggedBySitterId,
        'receivedAt': receivedAt.toIso8601String(),
        'note': note,
        'photoRef': photoRef,
        'collected': collected,
      };

  factory ParcelLog.fromJson(Map<String, dynamic> json) => ParcelLog(
        id: json['id'] as String,
        sitId: json['sitId'] as String,
        loggedBySitterId: json['loggedBySitterId'] as String,
        receivedAt: DateTime.parse(json['receivedAt'] as String),
        note: json['note'] as String,
        photoRef: json['photoRef'] as String? ?? '',
        collected: json['collected'] as bool? ?? false,
      );
}

class MaintenanceReport {
  const MaintenanceReport({
    required this.id,
    required this.sitId,
    required this.reportedById,
    required this.category,
    required this.description,
    this.photoRef = '',
    this.status = ReportStatus.open,
    required this.createdAt,
  });

  final String id;
  final String sitId;
  final String reportedById;
  final String category;
  final String description;
  final String photoRef;
  final ReportStatus status;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sitId': sitId,
        'reportedById': reportedById,
        'category': category,
        'description': description,
        'photoRef': photoRef,
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
      };

  factory MaintenanceReport.fromJson(Map<String, dynamic> json) =>
      MaintenanceReport(
        id: json['id'] as String,
        sitId: json['sitId'] as String,
        reportedById: json['reportedById'] as String,
        category: json['category'] as String,
        description: json['description'] as String,
        photoRef: json['photoRef'] as String? ?? '',
        status: ReportStatus.values.byName(json['status'] as String),
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}

class HouseManual {
  const HouseManual({
    required this.id,
    required this.sitId,
    this.applianceInstructions = '',
    this.wifiDetails = '',
    this.rubbishGuidance = '',
    this.plantRoutine = '',
    this.petRoutine = '',
    this.householdNotes = '',
  });

  final String id;
  final String sitId;
  final String applianceInstructions;
  final String wifiDetails;
  final String rubbishGuidance;
  final String plantRoutine;
  final String petRoutine;
  final String householdNotes;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sitId': sitId,
        'applianceInstructions': applianceInstructions,
        'wifiDetails': wifiDetails,
        'rubbishGuidance': rubbishGuidance,
        'plantRoutine': plantRoutine,
        'petRoutine': petRoutine,
        'householdNotes': householdNotes,
      };

  factory HouseManual.fromJson(Map<String, dynamic> json) => HouseManual(
        id: json['id'] as String,
        sitId: json['sitId'] as String,
        applianceInstructions: json['applianceInstructions'] as String? ?? '',
        wifiDetails: json['wifiDetails'] as String? ?? '',
        rubbishGuidance: json['rubbishGuidance'] as String? ?? '',
        plantRoutine: json['plantRoutine'] as String? ?? '',
        petRoutine: json['petRoutine'] as String? ?? '',
        householdNotes: json['householdNotes'] as String? ?? '',
      );
}

class Message {
  const Message({
    required this.id,
    required this.sitId,
    required this.senderId,
    required this.body,
    required this.sentAt,
  });

  final String id;
  final String sitId;
  final String senderId;
  final String body;
  final DateTime sentAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sitId': sitId,
        'senderId': senderId,
        'body': body,
        'sentAt': sentAt.toIso8601String(),
      };

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        id: json['id'] as String,
        sitId: json['sitId'] as String,
        senderId: json['senderId'] as String,
        body: json['body'] as String,
        sentAt: DateTime.parse(json['sentAt'] as String),
      );
}

class Review {
  const Review({
    required this.id,
    required this.sitId,
    required this.authorId,
    required this.targetUserId,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  final String id;
  final String sitId;
  final String authorId;
  final String targetUserId;
  final int rating;
  final String comment;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sitId': sitId,
        'authorId': authorId,
        'targetUserId': targetUserId,
        'rating': rating,
        'comment': comment,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Review.fromJson(Map<String, dynamic> json) => Review(
        id: json['id'] as String,
        sitId: json['sitId'] as String,
        authorId: json['authorId'] as String,
        targetUserId: json['targetUserId'] as String,
        rating: json['rating'] as int,
        comment: json['comment'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}

class SwapOffer {
  const SwapOffer({
    required this.id,
    required this.fromUserId,
    required this.toUserId,
    required this.datesSummary,
    this.status = SwapStatus.pending,
    this.fromAccepted = false,
    this.toAccepted = false,
  });

  final String id;
  final String fromUserId;
  final String toUserId;
  final String datesSummary;
  final SwapStatus status;
  final bool fromAccepted;
  final bool toAccepted;

  Map<String, dynamic> toJson() => {
        'id': id,
        'fromUserId': fromUserId,
        'toUserId': toUserId,
        'datesSummary': datesSummary,
        'status': status.name,
        'fromAccepted': fromAccepted,
        'toAccepted': toAccepted,
      };

  factory SwapOffer.fromJson(Map<String, dynamic> json) => SwapOffer(
        id: json['id'] as String,
        fromUserId: json['fromUserId'] as String,
        toUserId: json['toUserId'] as String,
        datesSummary: json['datesSummary'] as String,
        status: SwapStatus.values.byName(json['status'] as String),
        fromAccepted: json['fromAccepted'] as bool? ?? false,
        toAccepted: json['toAccepted'] as bool? ?? false,
      );
}

class LocationShareSession {
  const LocationShareSession({
    required this.id,
    required this.sitId,
    required this.sitterId,
    required this.ownerId,
    this.isActive = false,
    this.consentGiven = false,
    this.expiresAt,
    this.currentLabel = '',
  });

  final String id;
  final String sitId;
  final String sitterId;
  final String ownerId;
  final bool isActive;
  final bool consentGiven;
  final DateTime? expiresAt;
  // Current approximate area label only; no location history is persisted.
  final String currentLabel;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sitId': sitId,
        'sitterId': sitterId,
        'ownerId': ownerId,
        'isActive': isActive,
        'consentGiven': consentGiven,
        'expiresAt': expiresAt?.toIso8601String(),
        'currentLabel': currentLabel,
      };

  factory LocationShareSession.fromJson(Map<String, dynamic> json) =>
      LocationShareSession(
        id: json['id'] as String,
        sitId: json['sitId'] as String,
        sitterId: json['sitterId'] as String,
        ownerId: json['ownerId'] as String,
        isActive: json['isActive'] as bool? ?? false,
        consentGiven: json['consentGiven'] as bool? ?? false,
        expiresAt: json['expiresAt'] != null
            ? DateTime.parse(json['expiresAt'] as String)
            : null,
        currentLabel: json['currentLabel'] as String? ?? '',
      );
}
