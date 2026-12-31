import 'service_category.dart';

enum ApplicationStatus {
  approved,
  underReview,
  paymentPending,
}

class ApplicationRecord {
  const ApplicationRecord({
    required this.id,
    required this.title,
    required this.categoryId,
    required this.categoryLabel,
    required this.submittedDate,
    required this.status,
    required this.feeLabel,
  });

  final String id;
  final String title;
  final GovServiceCategoryId categoryId;
  final String categoryLabel;
  final String submittedDate;
  final ApplicationStatus status;
  final String feeLabel;

  String get statusLabel {
    switch (status) {
      case ApplicationStatus.approved:
        return 'Approved';
      case ApplicationStatus.underReview:
        return 'Under Review';
      case ApplicationStatus.paymentPending:
        return 'Payment Pending';
    }
  }
}

const List<ApplicationRecord> kSampleApplications = [
  ApplicationRecord(
    id: 'APP-2026-1042',
    title: 'Post-Matric Scholarship',
    categoryId: GovServiceCategoryId.education,
    categoryLabel: 'Education',
    submittedDate: '18 Dec 2026',
    status: ApplicationStatus.underReview,
    feeLabel: 'Free',
  ),
  ApplicationRecord(
    id: 'APP-2026-0987',
    title: 'Income Certificate',
    categoryId: GovServiceCategoryId.certificates,
    categoryLabel: 'Certificates',
    submittedDate: '04 Dec 2026',
    status: ApplicationStatus.approved,
    feeLabel: '₹60',
  ),
  ApplicationRecord(
    id: 'APP-2026-1105',
    title: 'Public Exam Applications',
    categoryId: GovServiceCategoryId.jobs,
    categoryLabel: 'Jobs',
    submittedDate: '27 Dec 2026',
    status: ApplicationStatus.paymentPending,
    feeLabel: '₹150',
  ),
  ApplicationRecord(
    id: 'APP-2026-0912',
    title: 'Health Insurance Card',
    categoryId: GovServiceCategoryId.welfare,
    categoryLabel: 'Welfare Schemes',
    submittedDate: '19 Nov 2026',
    status: ApplicationStatus.approved,
    feeLabel: 'Free',
  ),
];

List<ApplicationRecord> searchApplications(String query) {
  final normalized = query.trim().toLowerCase();
  if (normalized.isEmpty) {
    return List<ApplicationRecord>.of(kSampleApplications);
  }

  return kSampleApplications.where((app) {
    return app.id.toLowerCase().contains(normalized) ||
        app.title.toLowerCase().contains(normalized) ||
        app.categoryLabel.toLowerCase().contains(normalized) ||
        app.statusLabel.toLowerCase().contains(normalized) ||
        app.feeLabel.toLowerCase().contains(normalized);
  }).toList();
}
