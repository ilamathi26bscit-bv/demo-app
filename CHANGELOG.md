# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [3b455f5] - 2026-12-31 15:32:56 IST

- **Progression**: `2139a10` --> `3a3ab93` --> `3b455f5`
- **Old Commit Hash**: `2139a10` (changelog commit: `3a3ab93`)
- **New Commit Hash**: `3b455f5`
- **Timestamp (IST)**: `2026-12-31 15:32:56 IST`
- **Commit Message**: `feat(bookmarks): add bookmark toggle and saved services screen`

### Progression Summary
Added BookmarkService backed by a reactive ValueNotifier<Set<String>> to save and remove frequently used government services.
Created BookmarksScreen displaying saved service cards with fees, quick remove buttons, and an empty state.
Wired bookmark toggle icons onto ServiceDetailScreen, a Saved services button on ServicesScreen, and replaced Scan QR with a Saved quick action on HomeScreen; added unit and widget tests.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [2139a10] - 2026-12-31 15:32:31 IST

- **Progression**: `27024c1` --> `2139a10`
- **Old Commit Hash**: `27024c1`
- **New Commit Hash**: `2139a10`
- **Timestamp (IST)**: `2026-12-31 15:32:31 IST`
- **Commit Message**: `feat(announcements): add newly announced government services and schemes section`

### Progression Summary
Added GovAnnouncement model, AnnouncementType enum, and kNewAnnouncements catalog covering 5 newly launched government schemes and fast-track services.
Created NewAnnouncementsScreen with NEW badges, filter chips (All, New Schemes, New Services), fee badges, announcement dates, and deadline labels.
Added a Newly Announced preview section on HomeScreen and a widget test verifying rendering and filtering.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [commit-40] - 2026-12-31 15:27:48 IST

- **Progression**: `62372f5` --> `7e49ba3` --> `commit-40`
- **Old Commit Hash**: `62372f5` (changelog commit: `7e49ba3`)
- **New Commit Hash**: `commit-40`
- **Timestamp (IST)**: `2026-12-31 15:27:48 IST`
- **Commit Message**: `feat(modes): add online and offline application process guide`

### Progression Summary
Created ApplicationModesCard widget with a segmented Online Mode / Offline Mode toggle explaining portal submission, OTP verification, digital payments, and e-Sevai/CSC/Taluk office counter procedures.
Integrated ApplicationModesCard into ServiceDetailScreen for every government service and updated widget tests to verify switching between Online and Offline modes.
Recorded as final app commit #40 so commit #41 is reserved for the release APK.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [62372f5] - 2026-12-31 15:27:02 IST

- **Progression**: `c5b5642` --> `4810d79` --> `62372f5`
- **Old Commit Hash**: `c5b5642` (changelog commit: `4810d79`)
- **New Commit Hash**: `62372f5`
- **Timestamp (IST)**: `2026-12-31 15:27:02 IST`
- **Commit Message**: `feat(checklist): add standalone pre-application document checklist`

### Progression Summary
Created DocumentChecklistScreen with an Essential Document Kit and category/service selector chips to prepare required documents for any of the 16 government services.
Reused RequiredDocumentsSection with a reset action, live readiness progress bar, and scanning tips card.
Wired a Document Checklist entry card onto HomeScreen and added widget tests verifying readiness tracking and reset.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [c5b5642] - 2026-12-31 15:26:13 IST

- **Progression**: `3f96366` --> `996ca8e` --> `c5b5642`
- **Old Commit Hash**: `3f96366` (changelog commit: `996ca8e`)
- **New Commit Hash**: `c5b5642`
- **Timestamp (IST)**: `2026-12-31 15:26:13 IST`
- **Commit Message**: `feat(dashboard): add application details and updates dashboard`

### Progression Summary
Created DashboardScreen displaying an overview hero banner with approval percentage bar, a 2x2 KPI metrics grid (Approved, Under Review, Pending Fee, Closing Soon), Application Details cards linking to the live tracker, Latest Updates from alerts, and Upcoming Deadlines.
Wired an Application Dashboard entry card onto HomeScreen below Track Application Status.
Added a widget test verifying KPI metrics, application details, and latest updates render properly.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [3f96366] - 2026-12-31 15:24:55 IST

- **Progression**: `627d5c6` --> `dfd7cae` --> `3f96366`
- **Old Commit Hash**: `627d5c6` (changelog commit: `dfd7cae`)
- **New Commit Hash**: `3f96366`
- **Timestamp (IST)**: `2026-12-31 15:24:55 IST`
- **Commit Message**: `feat(profile): add personal information management and edit profile screen`

### Progression Summary
Added UserProfile model, kProfileCategories, kDefaultUserProfile, initials helper, and email/phone validation helpers in user_profile.dart.
Created EditProfileScreen allowing users to update full name, email, mobile number, date of birth, district, address, and applicant category with inline validation.
Upgraded ProfileScreen with a blue-and-white avatar hero banner, Personal Information card, edit action button, and kept FAQs & Help and Help & Support shortcuts; added unit and widget tests.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [627d5c6] - 2026-12-31 15:23:46 IST

- **Progression**: `0358f79` --> `04ff9cb` --> `627d5c6`
- **Old Commit Hash**: `0358f79` (changelog commit: `04ff9cb`)
- **New Commit Hash**: `627d5c6`
- **Timestamp (IST)**: `2026-12-31 15:23:46 IST`
- **Commit Message**: `feat(links): add official government portal links and clean duplicate blocks`

### Progression Summary
Added officialPortalName and officialUrl fields to GovServiceItem for all 16 government services pointing to verified https:// government portals (NSP, TN e-Sevai, CRS, NCS, Skill India, TNPSC, NSAP, PM-JAY, PMAY, TNPDS, DigiLocker, Education Portal).
Created OfficialPortalCard widget displaying an Official badge, portal name, selectable URL, and one-tap Copy Official Link button using Clipboard.setData, integrated into ServiceDetailScreen.
Removed duplicate GovRequiredDocument/GovApplicationStep definitions and duplicate field blocks introduced earlier in service_category.dart, and verified zero errors across all Dart files with updated unit and widget tests.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [0358f79] - 2026-12-31 15:21:44 IST

- **Progression**: `7425fe1` --> `97919e1` --> `0358f79`
- **Old Commit Hash**: `7425fe1` (changelog commit: `97919e1`)
- **New Commit Hash**: `0358f79`
- **Timestamp (IST)**: `2026-12-31 15:21:44 IST`
- **Commit Message**: `feat(support): add Help & Support screen with contact channels and request form`

### Progression Summary
Created HelpSupportScreen with Toll-Free Helpline and Email Support contact cards, self-service shortcuts to FaqScreen and ApplicationStatusScreen, and an interactive Support Request form with validation and ticket ID confirmation.
Wired Help & Support into ProfileScreen and added a Need Assistance? footer card on HomeScreen.
Extended widget tests to verify form validation error handling and ticket ID generation on submission.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [7425fe1] - 2026-12-31 15:20:37 IST

- **Progression**: `d48e93e` --> `d5c5da3` --> `7425fe1`
- **Old Commit Hash**: `d48e93e` (changelog commit: `d5c5da3`)
- **New Commit Hash**: `7425fe1`
- **Timestamp (IST)**: `2026-12-31 15:20:37 IST`
- **Commit Message**: `feat(faq): add searchable FAQ section for government applications`

### Progression Summary
Added FaqItem model, kFaqCategories, kFaqItems (8 Q&As across General, Fees, Documents, Eligibility, and Tracking), and searchFaqs helper in faq_item.dart.
Created FaqScreen with FeeoraSearchBar, category filter chips, and expandable FAQ cards answering common government application questions.
Wired HomeScreen Support quick action and ProfileScreen FAQs & Help row to open FaqScreen, and added unit and widget tests.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [d48e93e] - 2026-12-31 15:17:06 IST

- **Progression**: `424e4c7` --> `dfb7132` --> `d48e93e`
- **Old Commit Hash**: `424e4c7` (changelog commit: `dfb7132`)
- **New Commit Hash**: `d48e93e`
- **Timestamp (IST)**: `2026-12-31 15:17:06 IST`
- **Commit Message**: `feat(deadlines): display important application deadlines and last dates`

### Progression Summary
Added ApplicationDeadline model, DeadlineUrgency enum, and kImportantDeadlines covering 6 key fee, scholarship, skill, exam, and housing last dates.
Created DeadlinesScreen with closing-soon summary banner, urgency filter chips (All, Closing Soon, Upcoming, Open), fee badges, and days-left indicators.
Added an Important Deadlines preview section on HomeScreen linking to DeadlinesScreen, plus widget tests.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [424e4c7] - 2026-12-31 15:16:34 IST

- **Progression**: `cc9af93` --> `ae3ecf0` --> `424e4c7`
- **Old Commit Hash**: `cc9af93` (changelog commit: `ae3ecf0`)
- **New Commit Hash**: `424e4c7`
- **Timestamp (IST)**: `2026-12-31 15:16:34 IST`
- **Commit Message**: `feat(status): add application status tracking screen and timeline`

### Progression Summary
Extended ApplicationRecord in application_record.dart with ApplicationTrackingStep milestones, lastUpdated, and remarks across all sample applications.
Created ApplicationStatusScreen with Application ID search, Approved/In Review/Pending count cards, status filter pills, and visual 4-stage tracking timelines.
Wired HomeScreen (Track Application Status banner) and SearchScreen application results directly into ApplicationStatusScreen, plus widget tests.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [cc9af93] - 2026-12-31 15:15:54 IST

- **Progression**: `6edb618` --> `2d99924` --> `cc9af93`
- **Old Commit Hash**: `6edb618` (changelog commit: `2d99924`)
- **New Commit Hash**: `cc9af93`
- **Timestamp (IST)**: `2026-12-31 15:15:54 IST`
- **Commit Message**: `feat(schemes): add government schemes section with detailed scheme info`

### Progression Summary
Added GovernmentScheme model and kGovernmentSchemes catalog covering 5 major public schemes (Education, Health, Jobs, Housing, Welfare) with ministry, benefits, eligibility, deadline, fee, and highlights.
Created SchemesScreen with category filter chips and SchemeDetailScreen displaying hero benefit card, overview, eligibility, deadline, fee badge, and bookmark action.
Added a Government Schemes highlight section on HomeScreen linking to SchemesScreen and SchemeDetailScreen, plus widget tests.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [6edb618] - 2026-12-31 15:15:10 IST

- **Progression**: `d873374` --> `6b4cc75` --> `6edb618`
- **Old Commit Hash**: `d873374` (changelog commit: `6b4cc75`)
- **New Commit Hash**: `6edb618`
- **Timestamp (IST)**: `2026-12-31 15:15:10 IST`
- **Commit Message**: `feat(notifications): add alert reminders screen and notification preferences`

### Progression Summary
Added FeeoraAlert model, AlertCategory/AlertPriority enums, and kInitialAlerts covering fee dues, scholarship deadlines, application payments, and scheme updates.
Created NotificationsScreen with unread summary banner, category/unread filter chips, tap-to-toggle read state, Mark all read action, and reminder preference toggles.
Wired the HomeScreen notification bell button to open NotificationsScreen and added unit and widget tests for alert reminders.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [d873374] - 2026-12-31 15:14:26 IST

- **Progression**: `33639ee` --> `373e86b` --> `d873374`
- **Old Commit Hash**: `33639ee` (changelog commit: `373e86b`)
- **New Commit Hash**: `d873374`
- **Timestamp (IST)**: `2026-12-31 15:14:26 IST`
- **Commit Message**: `feat(steps): add step-by-step application instructions for every service`

### Progression Summary
Added GovApplicationStep (title, description, estimatedTime) and populated 4 clear step-by-step application instructions for all 16 government services in service_category.dart.
Created ApplicationStepsSection timeline widget with numbered circular badges, connector lines, and estimated-time pills.
Integrated ApplicationStepsSection into ServiceDetailScreen below RequiredDocumentsSection and added unit and widget tests verifying the instructions render.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [33639ee] - 2026-12-31 15:10:06 IST

- **Progression**: `8122714` --> `75b45b7` --> `33639ee`
- **Old Commit Hash**: `8122714` (changelog commit: `75b45b7`)
- **New Commit Hash**: `33639ee`
- **Timestamp (IST)**: `2026-12-31 15:10:06 IST`
- **Commit Message**: `feat(documents): add required document checklists for every application`

### Progression Summary
Added GovRequiredDocument (name, note, isMandatory) and populated 3-5 realistic required documents for all 16 government services in service_category.dart, and extended searchGovServices to match document names.
Created interactive RequiredDocumentsSection widget with checkable tiles, Required/Optional badges, and a live readiness progress bar.
Integrated RequiredDocumentsSection into ServiceDetailScreen, added document counts to CategoryServicesScreen tiles, and added unit and widget tests for the checklist.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [8122714] - 2026-12-31 15:08:17 IST

- **Progression**: `94d9a3c` --> `1b5089b` --> `8122714`
- **Old Commit Hash**: `94d9a3c` (changelog commit: `1b5089b`)
- **New Commit Hash**: `8122714`
- **Timestamp (IST)**: `2026-12-31 15:08:17 IST`
- **Commit Message**: `feat(eligibility): add detailed eligibility criteria for every government application`

### Progression Summary
Added GovEligibilityDetails (targetGroup, ageLimit, incomeLimit, and 3-4 detailed criteria bullets) to all 16 government services in service_category.dart and extended searchGovServices to match eligibility text.
Created EligibilitySection widget and dedicated ServiceDetailScreen presenting the hero summary, Application Fee Breakdown, and detailed Eligibility Criteria in a readable layout.
Updated CategoryServicesScreen to preview age and income eligibility inline and wired CategoryServicesScreen, ServicesScreen search results, and SearchScreen results to open ServiceDetailScreen; updated unit and widget tests.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [94d9a3c] - 2026-12-31 15:06:31 IST

- **Progression**: `b8ed0a0` --> `65296fc` --> `94d9a3c`
- **Old Commit Hash**: `b8ed0a0` (changelog commit: `65296fc`)
- **New Commit Hash**: `94d9a3c`
- **Timestamp (IST)**: `2026-12-31 15:06:31 IST`
- **Commit Message**: `feat(fees): clearly display application fees and breakdown for every service`

### Progression Summary
Added numeric applicationFee metadata plus feeSummaryLabel, formattedFeeWithZero, and category feeRangeLabel helpers in GovServiceItem and GovServiceCategory.
Created a reusable FeeBadge widget and displayed explicit application fees and fee ranges across ServiceCategoryCard, ServicesScreen, SearchScreen, and CategoryServicesScreen.
Added a Fee Transparency note and an interactive fee breakdown bottom sheet (Application Fee, Portal Convenience Fee, Total Payable) on CategoryServicesScreen, plus unit and widget tests.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [b8ed0a0] - 2026-12-31 15:05:02 IST

- **Progression**: `523710e` --> `8709e6e` --> `b8ed0a0`
- **Old Commit Hash**: `523710e` (changelog commit: `8709e6e`)
- **New Commit Hash**: `b8ed0a0`
- **Timestamp (IST)**: `2026-12-31 15:05:02 IST`
- **Commit Message**: `feat(search): add search bar for government services and applications`

### Progression Summary
Added a reusable FeeoraSearchBar widget along with searchGovServices and searchApplications helpers to filter both government services and submitted application records.
Created ApplicationRecord model with sample Feeora application entries (APP-2026-1042, APP-2026-0987, APP-2026-1105, APP-2026-0912) and a dedicated SearchScreen with scope chips (All, Services, Applications), popular suggestions, and empty state.
Integrated the search bar onto HomeScreen (opening SearchScreen) and ServicesScreen (live inline filtering with matching application banner), and added unit and widget tests.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log, 2026-12-31__15-02-38.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [523710e] - 2026-12-31 15:00:36 IST

- **Progression**: `56aa45d` --> `54f3ae1` --> `523710e`
- **Old Commit Hash**: `56aa45d` (changelog commit: `54f3ae1`)
- **New Commit Hash**: `523710e`
- **Timestamp (IST)**: `2026-12-31 15:00:36 IST`
- **Commit Message**: `feat(services): add Education, Certificates, Jobs, and Welfare Schemes categories`

### Progression Summary
Added a structured government services model (GovServiceCategory, GovServiceItem) in Source-Code/lib/models/service_category.dart with four separate categories: Education, Certificates, Jobs, and Welfare Schemes (4 services each).
Built reusable ServiceCategoryCard widget, dedicated ServicesScreen with category filter chips, and CategoryServicesScreen displaying fee labels and processing times.
Wired a Services tab into the bottom NavigationBar, added a 2x2 Government Services grid to HomeScreen, and extended widget tests to verify category rendering and navigation.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [56aa45d] - 2026-12-31 14:52:50 IST

- **Progression**: `6594e7e` --> `56aa45d`
- **Old Commit Hash**: `6594e7e`
- **New Commit Hash**: `56aa45d`
- **Timestamp (IST)**: `2026-12-31 14:52:50 IST`
- **Commit Message**: `feat(home): polish responsive blue-and-white Feeora home page and navigation`

### Progression Summary
Polished the Feeora blue-and-white home page with a welcome banner, responsive centered layout for tablet/web widths, and interactive summary cards navigating to Fees and History.
Parameterized progress and academic year in HomeHeroCard so the progress bar and percentage label stay synchronized.
Improved QuickActionTile label scaling on compact phones, added subtle elevation to the bottom NavigationBar, and expanded widget tests for summary card navigation.

### Keylogger Report
Untracked log files (2026-12-31__13-02-28.log, 2026-12-31__14-37-34.log) exist in setup/keylogger/Windows/logs/.
Per repository privacy rules, keylogger log files were not staged, committed, or modified.
Their contents were not read during this commit workflow.

---

## [62b70b1] - 2026-12-31 13:25:30 IST

- **Progression**: `9942621` --> `62b70b1`
- **Old Commit Hash**: `9942621`
- **New Commit Hash**: `62b70b1`
- **Timestamp (IST)**: `2026-12-31 13:25:30 IST`
- **Commit Message**: `feat(home): create Feeora blue and white home page with simple navigation`

### Progression Summary
Replaced the starter RainWater template screens with a clean Feeora blue and white Material 3 theme (`AppTheme` and `FeeoraColors`) in `Source-Code/lib/theme/app_theme.dart`.
Added modular UI widgets (`FeeoraLogo`, `HomeHeroCard`, `QuickActionTile`, and `FeeListTile`) and built the new Feeora `HomeScreen` with balance visibility toggle, progress bar, quick actions, upcoming fees, and recent payments.
Wired up simple 4-tab bottom navigation (`Home`, `Fees`, `History`, `Profile`) inside `FeeoraApp`, removed unused template screens, and updated app metadata for Android and Web to Feeora.
Updated widget tests in `Source-Code/test/widget_test.dart` to verify the home screen, balance toggle, and tab switching.

### Keylogger Report
An untracked log file (`setup/keylogger/Windows/logs/2026-12-31__13-02-28.log`) exists in `setup/keylogger/Windows/logs/`.
Per repository rules in `setup/AGENTS.md`, the keylogger log file was not staged, committed, or modified.
Its contents were not read during this commit workflow.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
