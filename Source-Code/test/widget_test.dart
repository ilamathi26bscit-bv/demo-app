import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/models/application_deadline.dart';
import 'package:rainwater_calculator/models/application_record.dart';
import 'package:rainwater_calculator/models/faq_item.dart';
import 'package:rainwater_calculator/models/government_scheme.dart';
import 'package:rainwater_calculator/models/notification_alert.dart';
import 'package:rainwater_calculator/models/service_category.dart';
import 'package:rainwater_calculator/models/user_profile.dart';
import 'package:rainwater_calculator/services/bookmark_service.dart';
import 'package:rainwater_calculator/widgets/feeora_search_bar.dart';
import 'package:rainwater_calculator/widgets/service_category_card.dart';

void main() {
  testWidgets('Feeora home page and navigation render properly', (tester) async {
    await tester.pumpWidget(const FeeoraApp());

    expect(find.text('Feeora'), findsOneWidget);
    expect(find.text('Pending Balance'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Fees'), findsOneWidget);
    expect(find.text('History'), findsWidgets);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_off_outlined));
    await tester.pump();
    expect(find.text('₹ ••,•••'), findsWidgets);
  });

  testWidgets('Bottom navigation switches tabs cleanly', (tester) async {
    await tester.pumpWidget(const FeeoraApp());

    await tester.tap(find.text('Fees'));
    await tester.pumpAndSettle();
    expect(find.text('Tuition Fee — Term 2'), findsWidgets);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Feeora Student Account'), findsOneWidget);
  });

  testWidgets('Home summary cards navigate to Fees and History', (tester) async {
    await tester.pumpWidget(const FeeoraApp());

    expect(
      find.text('Welcome back! Stay on top of upcoming dues and receipts.'),
      findsOneWidget,
    );

    await tester.tap(find.text('2 Pending'));
    await tester.pumpAndSettle();
    expect(
      find.text('Detailed fee breakdowns and payment checkout will be added here.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('4 Receipts'));
    await tester.pumpAndSettle();
    expect(find.text('Library & Lab Fee'), findsWidgets);
  });

  testWidgets('Government service categories render and open detail view', (
    tester,
  ) async {
    await tester.pumpWidget(const FeeoraApp());

    expect(find.text('Government Services'), findsWidgets);
    expect(find.text('Education'), findsWidgets);
    expect(find.text('Certificates'), findsWidgets);
    expect(find.text('Jobs'), findsWidgets);
    expect(find.text('Welfare Schemes'), findsWidgets);

    await tester.tap(find.text('Services'));
    await tester.pumpAndSettle();
    expect(find.text('Browse by category'), findsOneWidget);

    await tester.tap(find.widgetWithText(ServiceCategoryCard, 'Certificates'));
    await tester.pumpAndSettle();
    expect(find.text('Available Services'), findsOneWidget);
    expect(find.text('Nativity & Residence Proof'), findsOneWidget);
  });

  test('Search helpers filter government services and applications', () {
    final incomeServices = searchGovServices('income');
    expect(incomeServices, isNotEmpty);
    expect(
      incomeServices.any((item) => item.service.title == 'Income Certificate'),
      isTrue,
    );

    final filteredByJobs = searchGovServices(
      'income',
      categoryFilter: GovServiceCategoryId.jobs,
    );
    expect(filteredByJobs, isEmpty);

    final appById = searchApplications('APP-2026-0987');
    expect(appById.length, 1);
    expect(appById.first.title, 'Income Certificate');
  });

  testWidgets('Home search bar opens SearchScreen and finds matches', (
    tester,
  ) async {
    await tester.pumpWidget(const FeeoraApp());

    await tester.tap(find.byType(FeeoraSearchBar));
    await tester.pumpAndSettle();

    expect(find.text('Search Feeora'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Income');
    await tester.pumpAndSettle();

    expect(find.text('Applications'), findsWidgets);
    expect(find.textContaining('APP-2026-0987'), findsOneWidget);
    expect(find.text('Income Certificate'), findsWidgets);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Popular searches'), findsOneWidget);
  });

  test('Every government service exposes explicit application fee info', () {
    for (final category in kGovServiceCategories) {
      expect(category.feeRangeLabel, isNotEmpty);
      for (final service in category.services) {
        expect(service.applicationFee, greaterThanOrEqualTo(0));
        expect(service.feeSummaryLabel, startsWith('Application Fee:'));
      }
    }

    expect(kGovServiceCategories[0].feeRangeLabel, 'Free – ₹450');
    expect(kGovServiceCategories[1].feeRangeLabel, '₹60 – ₹100');
  });

  test('Every government application has detailed eligibility criteria', () {
    for (final category in kGovServiceCategories) {
      for (final service in category.services) {
        final eligibility = service.eligibility;
        expect(eligibility.targetGroup, isNotEmpty);
        expect(eligibility.ageLimit, isNotEmpty);
        expect(eligibility.incomeLimit, isNotEmpty);
        expect(eligibility.criteria.length, greaterThanOrEqualTo(3));
      }
    }
  });

  testWidgets('Category detail screen opens fee and eligibility details', (
    tester,
  ) async {
    await tester.pumpWidget(const FeeoraApp());

    await tester.tap(find.text('Services'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ServiceCategoryCard, 'Certificates'));
    await tester.pumpAndSettle();

    expect(find.text('Application Fee'), findsWidgets);
    expect(find.text('Fee Transparency'), findsOneWidget);
    expect(find.text('₹60'), findsWidgets);

    await tester.tap(find.text('Income Certificate'));
    await tester.pumpAndSettle();

    expect(find.text('Portal Convenience Fee'), findsOneWidget);
    expect(find.text('Total Payable'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Eligibility Criteria'), 250);
    expect(find.text('Eligibility Criteria'), findsOneWidget);
    expect(find.text('Who can apply'), findsOneWidget);
    expect(find.text('Detailed Conditions'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Aadhaar Card'), 250);
    expect(find.text('Required Documents'), findsOneWidget);
    expect(find.text('0 / 4 ready'), findsOneWidget);

    await tester.ensureVisible(find.text('Aadhaar Card'));
    await tester.tap(find.text('Aadhaar Card'));
    await tester.pump();
    expect(find.text('1 / 4 ready'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('How to Apply'), 250);
    expect(find.text('How to Apply'), findsOneWidget);
    expect(find.text('4 steps'), findsOneWidget);
    expect(find.text('Verify Resident Profile'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Online & Offline Process'), 250);
    expect(find.text('Online & Offline Process'), findsOneWidget);
    await tester.tap(find.text('Offline Mode'));
    await tester.pump();
    expect(
      find.textContaining('Visit your nearest e-Sevai'),
      findsOneWidget,
    );

    await tester.scrollUntilVisible(
      find.text('Official Government Portal'),
      250,
    );
    expect(find.text('Official Government Portal'), findsOneWidget);
    expect(find.text('https://www.tnesevai.tn.gov.in'), findsOneWidget);
    expect(find.text('Copy Official Link'), findsOneWidget);
  });

  test('Every government application lists required documents', () {
    for (final category in kGovServiceCategories) {
      for (final service in category.services) {
        expect(service.requiredDocuments.length, greaterThanOrEqualTo(3));
        expect(
          service.requiredDocuments.any((doc) => doc.isMandatory),
          isTrue,
        );
        for (final doc in service.requiredDocuments) {
          expect(doc.name, isNotEmpty);
          expect(doc.note, isNotEmpty);
        }
      }
    }
  });

  test('Every government service provides step-by-step instructions', () {
    for (final category in kGovServiceCategories) {
      for (final service in category.services) {
        expect(service.applicationSteps.length, greaterThanOrEqualTo(4));
        for (final step in service.applicationSteps) {
          expect(step.title, isNotEmpty);
          expect(step.description, isNotEmpty);
        }
      }
    }
  });

  testWidgets('Notification bell opens Alerts & Reminders and marks read', (
    tester,
  ) async {
    expect(countUnreadAlerts(kInitialAlerts), 3);

    await tester.pumpWidget(const FeeoraApp());
    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();

    expect(find.text('Alerts & Reminders'), findsOneWidget);
    expect(find.text('3 unread reminders'), findsOneWidget);

    await tester.tap(find.text('Mark all read'));
    await tester.pump();
    expect(find.text('All caught up!'), findsOneWidget);
  });

  testWidgets('Government Schemes section opens SchemesScreen and details', (
    tester,
  ) async {
    expect(kGovernmentSchemes.length, greaterThanOrEqualTo(5));

    await tester.pumpWidget(const FeeoraApp());
    await tester.scrollUntilVisible(find.text('Government Schemes'), 250);
    expect(find.text('Government Schemes'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Discover Key Schemes'), findsOneWidget);

    await tester.tap(find.text('Post-Matric Scholarship Scheme'));
    await tester.pumpAndSettle();
    expect(find.text('Scheme Details'), findsOneWidget);
    expect(find.text('Scheme Highlights'), findsOneWidget);
  });

  testWidgets('Track Application Status screen shows tracking timeline', (
    tester,
  ) async {
    await tester.pumpWidget(const FeeoraApp());
    await tester.scrollUntilVisible(find.text('Track Application Status'), 200);
    await tester.tap(find.text('Track Application Status'));
    await tester.pumpAndSettle();

    expect(find.text('In Review'), findsOneWidget);
    expect(find.text('APP-2026-1042'), findsNothing);
    expect(find.textContaining('APP-2026-1042'), findsOneWidget);
    expect(find.text('Officer Review'), findsOneWidget);
  });

  testWidgets('Important Deadlines section opens DeadlinesScreen', (
    tester,
  ) async {
    expect(kImportantDeadlines.length, greaterThanOrEqualTo(6));

    await tester.pumpWidget(const FeeoraApp());
    await tester.scrollUntilVisible(find.text('Important Deadlines'), 250);
    expect(find.text('Important Deadlines'), findsOneWidget);

    await tester.tap(find.text('Last Date: 20 Jan 2027 • 20 days left'));
    await tester.pumpAndSettle();
    expect(find.text('Deadlines & Last Dates'), findsOneWidget);
    expect(find.textContaining('20 Jan 2027'), findsWidgets);
  });

  testWidgets('Support quick action opens FAQ section and expands answer', (
    tester,
  ) async {
    expect(searchFaqs('free', category: 'Fees'), isNotEmpty);

    await tester.pumpWidget(const FeeoraApp());
    await tester.tap(find.text('Support'));
    await tester.pumpAndSettle();

    expect(find.text('Frequently Asked Questions'), findsOneWidget);
    await tester.tap(find.text(kFaqItems.first.question));
    await tester.pumpAndSettle();
    expect(find.textContaining('Feeora organizes government services'), findsOneWidget);
  });

  testWidgets('Help & Support screen validates and submits a request', (
    tester,
  ) async {
    await tester.pumpWidget(const FeeoraApp());
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Help & Support'), 250);
    await tester.tap(find.text('Help & Support'));
    await tester.pumpAndSettle();
    expect(find.text('We are here to help'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Submit Request'), 250);
    await tester.tap(find.text('Submit Request'));
    await tester.pump();
    expect(
      find.text('Please describe your issue in at least 10 characters.'),
      findsOneWidget,
    );

    await tester.enterText(
      find.byType(TextField).last,
      'My scholarship receipt did not download after applying.',
    );
    await tester.tap(find.text('Submit Request'));
    await tester.pump();
    expect(find.textContaining('Ticket ID: SUP-2026-'), findsOneWidget);
  });

  test('Every government service includes an official https portal link', () {
    for (final category in kGovServiceCategories) {
      for (final service in category.services) {
        expect(service.officialPortalName, isNotEmpty);
        expect(service.officialUrl, startsWith('https://'));
      }
    }
  });

  testWidgets('Profile page allows editing personal information', (
    tester,
  ) async {
    expect(isValidProfileEmail('user@example.com'), isTrue);
    expect(isValidProfileEmail('bad-email'), isFalse);
    expect(isValidProfilePhone('9876543210'), isTrue);
    expect(isValidProfilePhone('12345'), isFalse);

    await tester.pumpWidget(const FeeoraApp());
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Personal Information'), findsOneWidget);
    expect(find.text(kDefaultUserProfile.fullName), findsOneWidget);

    await tester.tap(find.text('Edit Personal Information'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Ananya R');
    await tester.scrollUntilVisible(find.text('Save Changes'), 250);
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    expect(find.text('Ananya R'), findsOneWidget);
    expect(find.text('AR'), findsOneWidget);
  });

  testWidgets('Application Dashboard displays metrics, details, and updates', (
    tester,
  ) async {
    await tester.pumpWidget(const FeeoraApp());
    await tester.scrollUntilVisible(find.text('Application Dashboard'), 200);
    await tester.tap(find.text('Application Dashboard'));
    await tester.pumpAndSettle();

    expect(find.text('APPLICATIONS OVERVIEW'), findsOneWidget);
    expect(find.text('50% Approved'), findsOneWidget);
    expect(find.text('Application Details'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Latest Updates'), 250);
    expect(find.text('Latest Updates'), findsOneWidget);
  });

  testWidgets('Document Checklist screen tracks readiness and resets', (
    tester,
  ) async {
    await tester.pumpWidget(const FeeoraApp());
    await tester.scrollUntilVisible(find.text('Document Checklist'), 200);
    await tester.tap(find.text('Document Checklist'));
    await tester.pumpAndSettle();

    expect(find.text('Essential Document Kit'), findsOneWidget);
    expect(find.text('0 / 6 ready'), findsOneWidget);

    await tester.tap(find.text('Aadhaar Card (Identity & e-KYC)'));
    await tester.pump();
    expect(find.text('1 / 6 ready'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pump();
    expect(find.text('0 / 6 ready'), findsOneWidget);
  });

  testWidgets('Newly Announced section opens launches and filters by type', (
    tester,
  ) async {
    await tester.pumpWidget(const FeeoraApp());
    await tester.scrollUntilVisible(find.text('Newly Announced'), 250);
    expect(find.text('Newly Announced'), findsOneWidget);

    await tester.tap(find.text('Digital Merit Grant 2027'));
    await tester.pumpAndSettle();

    expect(find.text('Latest Government Launches'), findsOneWidget);
    expect(find.text('Same-Day e-Certificate Desk'), findsOneWidget);

    await tester.tap(find.text('New Schemes'));
    await tester.pump();
    expect(find.text('Same-Day e-Certificate Desk'), findsNothing);
    expect(find.text('Digital Merit Grant 2027'), findsOneWidget);
  });

  testWidgets('Bookmarks save and remove frequently used services', (
    tester,
  ) async {
    BookmarkService.reset(initial: <String>{'edu_scholarship'});
    expect(BookmarkService.isBookmarked('edu_scholarship'), isTrue);
    expect(BookmarkService.isBookmarked('cert_birth'), isFalse);

    BookmarkService.toggle('cert_birth');
    expect(BookmarkService.isBookmarked('cert_birth'), isTrue);

    await tester.pumpWidget(const FeeoraApp());
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Saved Services'), findsOneWidget);
    expect(find.text('2 Saved Services'), findsOneWidget);
    expect(find.text('Birth & Death Extract'), findsOneWidget);
  });
}
