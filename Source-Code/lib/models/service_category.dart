import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum GovServiceCategoryId {
  education,
  certificates,
  jobs,
  welfare,
}

class GovServiceItem {
  const GovServiceItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.feeLabel,
    required this.applicationFee,
    required this.processingTime,
    required this.icon,
  });

  final String id;
  final String title;
  final String subtitle;
  final String feeLabel;
  final int applicationFee;
  final String processingTime;
  final IconData icon;

  bool get isFreeFee => applicationFee == 0;

  String get formattedFeeWithZero =>
      isFreeFee ? 'Free (₹0)' : '₹$applicationFee';

  String get feeSummaryLabel =>
      isFreeFee ? 'Application Fee: Free (₹0)' : 'Application Fee: ₹$applicationFee';
}

class GovServiceCategory {
  const GovServiceCategory({
    required this.id,
    required this.title,
    required this.shortLabel,
    required this.description,
    required this.icon,
    required this.accentColor,
    required this.accentSoftColor,
    required this.darkAccentColor,
    required this.darkAccentSoftColor,
    required this.services,
  });

  final GovServiceCategoryId id;
  final String title;
  final String shortLabel;
  final String description;
  final IconData icon;
  final Color accentColor;
  final Color accentSoftColor;
  final Color darkAccentColor;
  final Color darkAccentSoftColor;
  final List<GovServiceItem> services;

  String get feeRangeLabel {
    if (services.isEmpty) {
      return 'Free';
    }
    var minFee = services.first.applicationFee;
    var maxFee = services.first.applicationFee;
    for (final service in services) {
      if (service.applicationFee < minFee) {
        minFee = service.applicationFee;
      }
      if (service.applicationFee > maxFee) {
        maxFee = service.applicationFee;
      }
    }
    if (maxFee == 0) {
      return 'Free';
    }
    if (minFee == maxFee) {
      return '₹$minFee';
    }
    final minLabel = minFee == 0 ? 'Free' : '₹$minFee';
    return '$minLabel – ₹$maxFee';
  }
}

class GovServiceSearchResult {
  const GovServiceSearchResult({
    required this.category,
    required this.service,
  });

  final GovServiceCategory category;
  final GovServiceItem service;
}

List<GovServiceSearchResult> searchGovServices(
  String query, {
  GovServiceCategoryId? categoryFilter,
}) {
  final normalized = query.trim().toLowerCase();
  final results = <GovServiceSearchResult>[];

  for (final category in kGovServiceCategories) {
    if (categoryFilter != null && category.id != categoryFilter) {
      continue;
    }

    final categoryMatches = normalized.isEmpty ||
        category.title.toLowerCase().contains(normalized) ||
        category.shortLabel.toLowerCase().contains(normalized) ||
        category.description.toLowerCase().contains(normalized);

    for (final service in category.services) {
      if (categoryMatches ||
          service.title.toLowerCase().contains(normalized) ||
          service.subtitle.toLowerCase().contains(normalized) ||
          service.feeLabel.toLowerCase().contains(normalized)) {
        results.add(
          GovServiceSearchResult(
            category: category,
            service: service,
          ),
        );
      }
    }
  }

  return results;
}

const List<GovServiceCategory> kGovServiceCategories = [
  GovServiceCategory(
    id: GovServiceCategoryId.education,
    title: 'Education',
    shortLabel: 'Education',
    description: 'Scholarships, exam fees, tuition records, and student portals.',
    icon: Icons.school_outlined,
    accentColor: FeeoraColors.primary,
    accentSoftColor: FeeoraColors.surfaceTint,
    darkAccentColor: Color(0xFF93C5FD),
    darkAccentSoftColor: Color(0xFF1A3354),
    services: [
      GovServiceItem(
        id: 'edu_scholarship',
        title: 'Post-Matric Scholarship',
        subtitle: 'Apply or renew annual student scholarship support',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '10–15 days',
        icon: Icons.account_balance_outlined,
      ),
      GovServiceItem(
        id: 'edu_exam_fee',
        title: 'Board & University Exam Fee',
        subtitle: 'Pay semester and public examination fees online',
        feeLabel: '₹450',
        applicationFee: 450,
        processingTime: 'Instant',
        icon: Icons.assignment_outlined,
      ),
      GovServiceItem(
        id: 'edu_hall_ticket',
        title: 'Bonafide & Hall Ticket',
        subtitle: 'Request verified student certificates and admit cards',
        feeLabel: '₹50',
        applicationFee: 50,
        processingTime: '2–3 days',
        icon: Icons.menu_book_outlined,
      ),
      GovServiceItem(
        id: 'edu_transfer',
        title: 'Migration & Equivalence',
        subtitle: 'Academic transfer approval and mark sheet verification',
        feeLabel: '₹200',
        applicationFee: 200,
        processingTime: '5–7 days',
        icon: Icons.fact_check_outlined,
      ),
    ],
  ),
  GovServiceCategory(
    id: GovServiceCategoryId.certificates,
    title: 'Certificates',
    shortLabel: 'Certificates',
    description: 'Income, community, birth, and nativity revenue certificates.',
    icon: Icons.description_outlined,
    accentColor: Color(0xFF0284C7),
    accentSoftColor: Color(0xFFE0F2FE),
    darkAccentColor: Color(0xFF7DD3FC),
    darkAccentSoftColor: Color(0xFF12344A),
    services: [
      GovServiceItem(
        id: 'cert_income',
        title: 'Income Certificate',
        subtitle: 'Official annual family income proof from revenue office',
        feeLabel: '₹60',
        applicationFee: 60,
        processingTime: '5–7 days',
        icon: Icons.description_outlined,
      ),
      GovServiceItem(
        id: 'cert_community',
        title: 'Community Certificate',
        subtitle: 'Verified caste and community status certificate',
        feeLabel: '₹60',
        applicationFee: 60,
        processingTime: '7–10 days',
        icon: Icons.badge_outlined,
      ),
      GovServiceItem(
        id: 'cert_birth',
        title: 'Birth & Death Extract',
        subtitle: 'Digital copy of registered birth or death certificate',
        feeLabel: '₹100',
        applicationFee: 100,
        processingTime: '1–3 days',
        icon: Icons.child_care_outlined,
      ),
      GovServiceItem(
        id: 'cert_nativity',
        title: 'Nativity & Residence Proof',
        subtitle: 'State domicile and address verification certificate',
        feeLabel: '₹60',
        applicationFee: 60,
        processingTime: '5–7 days',
        icon: Icons.home_work_outlined,
      ),
    ],
  ),
  GovServiceCategory(
    id: GovServiceCategoryId.jobs,
    title: 'Jobs',
    shortLabel: 'Jobs',
    description: 'Govt recruitment exams, employment exchange, and skill portals.',
    icon: Icons.work_outline,
    accentColor: Color(0xFF1D4ED8),
    accentSoftColor: Color(0xFFDBEAFE),
    darkAccentColor: Color(0xFF93C5FD),
    darkAccentSoftColor: Color(0xFF1B2E58),
    services: [
      GovServiceItem(
        id: 'job_recruitment',
        title: 'Public Exam Applications',
        subtitle: 'Submit applications and pay fees for state/central posts',
        feeLabel: '₹150',
        applicationFee: 150,
        processingTime: 'Instant',
        icon: Icons.assignment_outlined,
      ),
      GovServiceItem(
        id: 'job_employment',
        title: 'Employment Registration',
        subtitle: 'New registration, qualification update, and renewal',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '2–3 days',
        icon: Icons.badge_outlined,
      ),
      GovServiceItem(
        id: 'job_skill',
        title: 'Skill Development Training',
        subtitle: 'Enroll in certified vocational and youth training batches',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '3–5 days',
        icon: Icons.engineering_outlined,
      ),
      GovServiceItem(
        id: 'job_admit',
        title: 'Interview & Verification',
        subtitle: 'Download call letters and upload job verification docs',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '1–2 days',
        icon: Icons.fact_check_outlined,
      ),
    ],
  ),
  GovServiceCategory(
    id: GovServiceCategoryId.welfare,
    title: 'Welfare Schemes',
    shortLabel: 'Welfare',
    description: 'Pension, health cover, housing subsidies, and family aid.',
    icon: Icons.volunteer_activism_outlined,
    accentColor: Color(0xFF0F766E),
    accentSoftColor: Color(0xFFCCFBF1),
    darkAccentColor: Color(0xFF5EEAD4),
    darkAccentSoftColor: Color(0xFF113836),
    services: [
      GovServiceItem(
        id: 'wel_pension',
        title: 'Old Age & Social Pension',
        subtitle: 'Monthly pension enrollment and beneficiary status check',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '15–20 days',
        icon: Icons.elderly_outlined,
      ),
      GovServiceItem(
        id: 'wel_health',
        title: 'Health Insurance Card',
        subtitle: 'Apply for cashless family medical welfare coverage',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '7–10 days',
        icon: Icons.local_hospital_outlined,
      ),
      GovServiceItem(
        id: 'wel_housing',
        title: 'Housing Subsidy Scheme',
        subtitle: 'Assistance for affordable home construction and repair',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '20–30 days',
        icon: Icons.house_outlined,
      ),
      GovServiceItem(
        id: 'wel_ration',
        title: 'Ration & Family Card',
        subtitle: 'Add family members, address changes, and subsidy updates',
        feeLabel: '₹25',
        applicationFee: 25,
        processingTime: '7–12 days',
        icon: Icons.family_restroom_outlined,
      ),
    ],
  ),
];
