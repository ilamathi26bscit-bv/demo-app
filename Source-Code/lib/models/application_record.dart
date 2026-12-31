import 'service_category.dart';

enum ApplicationStatus {
  approved,
  underReview,
  paymentPending,
}

class ApplicationTrackingStep {
  const ApplicationTrackingStep({
    required this.label,
    required this.dateLabel,
    required this.completed,
    this.isCurrent = false,
  });

  final String label;
  final String dateLabel;
  final bool completed;
  final bool isCurrent;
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
    required this.lastUpdated,
    required this.remarks,
    required this.trackingSteps,
  });

  final String id;
  final String title;
  final GovServiceCategoryId categoryId;
  final String categoryLabel;
  final String submittedDate;
  final ApplicationStatus status;
  final String feeLabel;
  final String lastUpdated;
  final String remarks;
  final List<ApplicationTrackingStep> trackingSteps;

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
    lastUpdated: '29 Dec 2026',
    remarks: 'Institution verified your enrollment; awaiting district officer sign-off.',
    trackingSteps: [
      ApplicationTrackingStep(
        label: 'Submitted',
        dateLabel: '18 Dec 2026',
        completed: true,
      ),
      ApplicationTrackingStep(
        label: 'Documents Verified',
        dateLabel: '23 Dec 2026',
        completed: true,
      ),
      ApplicationTrackingStep(
        label: 'Officer Review',
        dateLabel: 'In progress',
        completed: false,
        isCurrent: true,
      ),
      ApplicationTrackingStep(
        label: 'Approved & Disbursed',
        dateLabel: 'Pending',
        completed: false,
      ),
    ],
  ),
  ApplicationRecord(
    id: 'APP-2026-0987',
    title: 'Income Certificate',
    categoryId: GovServiceCategoryId.certificates,
    categoryLabel: 'Certificates',
    submittedDate: '04 Dec 2026',
    status: ApplicationStatus.approved,
    feeLabel: '₹60',
    lastUpdated: '10 Dec 2026',
    remarks: 'Certificate digitally signed by Tahsildar and ready for download.',
    trackingSteps: [
      ApplicationTrackingStep(
        label: 'Submitted',
        dateLabel: '04 Dec 2026',
        completed: true,
      ),
      ApplicationTrackingStep(
        label: 'VAO Verification',
        dateLabel: '06 Dec 2026',
        completed: true,
      ),
      ApplicationTrackingStep(
        label: 'RI Review',
        dateLabel: '08 Dec 2026',
        completed: true,
      ),
      ApplicationTrackingStep(
        label: 'Approved',
        dateLabel: '10 Dec 2026',
        completed: true,
      ),
    ],
  ),
  ApplicationRecord(
    id: 'APP-2026-1105',
    title: 'Public Exam Applications',
    categoryId: GovServiceCategoryId.jobs,
    categoryLabel: 'Jobs',
    submittedDate: '27 Dec 2026',
    status: ApplicationStatus.paymentPending,
    feeLabel: '₹150',
    lastUpdated: '27 Dec 2026',
    remarks: 'Complete the ₹150 application fee to lock your exam center preference.',
    trackingSteps: [
      ApplicationTrackingStep(
        label: 'Form Drafted',
        dateLabel: '27 Dec 2026',
        completed: true,
      ),
      ApplicationTrackingStep(
        label: 'Fee Payment',
        dateLabel: 'Action required',
        completed: false,
        isCurrent: true,
      ),
      ApplicationTrackingStep(
        label: 'Scrutiny Check',
        dateLabel: 'Pending',
        completed: false,
      ),
      ApplicationTrackingStep(
        label: 'Hall Ticket Issued',
        dateLabel: 'Pending',
        completed: false,
      ),
    ],
  ),
  ApplicationRecord(
    id: 'APP-2026-0912',
    title: 'Health Insurance Card',
    categoryId: GovServiceCategoryId.welfare,
    categoryLabel: 'Welfare Schemes',
    submittedDate: '19 Nov 2026',
    status: ApplicationStatus.approved,
    feeLabel: 'Free',
    lastUpdated: '28 Nov 2026',
    remarks: 'All listed family members completed e-KYC. Digital QR card active.',
    trackingSteps: [
      ApplicationTrackingStep(
        label: 'Submitted',
        dateLabel: '19 Nov 2026',
        completed: true,
      ),
      ApplicationTrackingStep(
        label: 'Aadhaar e-KYC',
        dateLabel: '22 Nov 2026',
        completed: true,
      ),
      ApplicationTrackingStep(
        label: 'Eligibility Check',
        dateLabel: '25 Nov 2026',
        completed: true,
      ),
      ApplicationTrackingStep(
        label: 'Card Activated',
        dateLabel: '28 Nov 2026',
        completed: true,
      ),
    ],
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
