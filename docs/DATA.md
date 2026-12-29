# HomeSitter Data Model

All entities are serialized as JSON and stored locally using `shared_preferences` (matching the template's persistence approach).

## Entities

| Model | Purpose | Privacy Notes |
| :--- | :--- | :--- |
| `User` | Owner, sitter, or both; profile, experience, verification status | Password stored as hash only; no government ID numbers stored |
| `Home` | Property profile, plants, pet care, parcel rules | `exactAddress`, `entryInstructions`, and `emergencyContact` hidden from public browse |
| `SitRequest` | Requested dates, tasks, status, accepted sitter | References `homeId` and `ownerId` |
| `Application` | Sitter application to an open sit | Visible to owner and applicant |
| `Checklist` | Task group for a specific sit | Visible to sit participants |
| `ChecklistItem` | Daily or one-time care task with due time & completion timestamp | Supports reminder scheduling |
| `Reminder` | In-app care reminder with `sent` flag to avoid duplicates | Scoped to sit participant |
| `PhotoUpdate` | Sitter timeline photo with caption | `metadataStripped` defaults to `true`; visible only to the two parties |
| `ParcelLog` | Received parcel record with optional photo & collected status | Notifies owner when logged |
| `MaintenanceReport` | Home issue report (`open`, `inProgress`, `resolved`) | Private to sit participants |
| `HouseManual` | Appliances, Wi-Fi, rubbish, plant & pet routines | Visible only to owner and accepted sitter during sit window |
| `Message` | Per-sit chat thread message | Visible only to sit participants |
| `Review` | Post-sit rating (1–5) and comment | One review per author per sit |
| `SwapOffer` | Opt-in no-payment swap between verified families | Requires both parties to accept |
| `LocationShareSession` | Consent-based, time-limited live location sharing | Off by default, no history stored, auto-stops when sit ends |
