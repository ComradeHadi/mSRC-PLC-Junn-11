# PLC Session Validation — Changes

Client-side validations for the PLC **session** feature
(`validations.pdf` → "PLC Session Rules To Validate Client-Side") were added.
All changes are confined to `lib/plc/`.

## New file
- `lib/plc/plc_validation.dart` — single source of truth holding the contract
  enums and every PLC session rule. Exposes per-step validators (return the
  first error string, or `null`) and `validateSession` / `firstSessionError`
  for a whole-session check.

## Modified files
- `lib/plc/steps/step_1_general_info.dart` — delegates to
  `validateGeneralInfo`. Adds: start not in the future; end ≥ start; reporting
  period ≤ 31 days (inclusive); session date within the period; session number
  ≥ 1.
- `lib/plc/steps/step_3_focus_areas.dart` — focus-area slugs realigned to the
  API enum; selection capped at 5 in the UI; validation via
  `validateFocusAreas` (1–5 items, each from the enum).
  NOTE: the tile previously labelled "SEL & Wellness" (`sel_wellness`, not in
  the API enum) was remapped to "Classroom Management" (`classroom_management`).
- `lib/plc/steps/step_4_attendance.dart` — delegates to `validateAttendance`.
  Adds genuine required checks for `teachers_present`, `male_present`,
  `female_present` (previously empty fields coerced to 0 and slipped through).
- `lib/plc/steps/step_6_agreed_actions.dart` — adds the 10–5000 character bound
  on `agreed_actions`.
- `lib/plc/steps/step_7_siso.dart` — routed through `validateSiso`
  (behaviour unchanged: support required when a SISO was present).
- `lib/plc/steps/step_8_implementation.dart` — routed through
  `validateImplementation` (adds enum membership check on the status).
- `lib/plc/steps/plc_session_flow.dart` — `_submit()` now runs
  `firstSessionError()` as a final guard before sending, so an invalid payload
  can never reach `POST /api/v1/plc/sessions` — including when a saved draft is
  resumed and submitted directly.

## Scope note
Only the headteacher PLC session flow exists in this codebase. The SISO PLC
observation and lesson observation rule sets in `validations.pdf` have no
screens yet; when those are built, add matching validators to
`plc_validation.dart`.

## Run
```bash
flutter pub get
flutter analyze   # recommended
flutter run
```
