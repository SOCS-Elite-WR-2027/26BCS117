# HomeSitter — Home Management Plan

**HomeSitter** is a house-sitting exchange where travelling families can find trusted neighbours or sitters to care for plants and pets, receive parcels, follow checklists, receive photo updates, report home issues, and optionally swap homes.

## Core Goals

- **Trust & safety first**: Role-based access, non-government-ID sitter verification, private exact addresses and entry instructions, consent-based live location sharing, reporting/blocking, and emergency contacts during active sits.
- **Practical home care**: Digital house manuals, daily/one-time checklists, reminders, photo updates, parcel logs, and maintenance reports.
- **Smart coordination**: Calendar scheduling with conflict prevention, approximate-area search, explainable smart matching, per-sit messaging, and a grounded AI help assistant.
- **Community exchange**: Reviews and trust scores after sits, plus opt-in no-payment home swaps between verified families.

## Phases & Milestones

| Phase | Scope | Planned Commits |
| :--- | :--- | :--- |
| Phase 1: Foundation | Rules & plan, skeleton, data models, layout & navigation, demo data | 5 |
| Phase 2: Accounts & trust | Auth, user profiles, sitter verification | 3 |
| Phase 3: Homes & sits | Home profiles, sit scheduling & calendar, search & smart matching, applications, private access, digital house manual | 6 |
| Phase 4: Care during the sit | Checklist builder, tracking & reminders, photo updates, parcel log, maintenance reports, messaging & AI assistant, notifications, live location sharing | 8 |
| Phase 5: Trust & swaps | Reviews & trust score, home swaps, reporting/blocking & emergency contacts | 3 |
| Phase 6: Finish | Responsive polish & states, tests, final README | 3 |

## Privacy Principles

- Exact addresses, entry instructions, Wi-Fi details, and house manuals are visible only to the owner and the accepted sitter during the permitted sit window.
- Public search and matching use only approximate area/neighbourhood.
- Live location sharing is off by default, requires explicit sitter consent, has no history view, and stops automatically when the sit ends.
