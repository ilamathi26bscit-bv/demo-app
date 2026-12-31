import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum GovServiceCategoryId {
  education,
  certificates,
  jobs,
  welfare,
}

class GovEligibilityDetails {
  const GovEligibilityDetails({
    required this.targetGroup,
    required this.ageLimit,
    required this.incomeLimit,
    required this.criteria,
  });

  final String targetGroup;
  final String ageLimit;
  final String incomeLimit;
  final List<String> criteria;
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
    required this.eligibility,
  });

  final String id;
  final String title;
  final String subtitle;
  final String feeLabel;
  final int applicationFee;
  final String processingTime;
  final IconData icon;
  final GovEligibilityDetails eligibility;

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
      final eligibilityMatches = service.eligibility.targetGroup
              .toLowerCase()
              .contains(normalized) ||
          service.eligibility.criteria
              .any((rule) => rule.toLowerCase().contains(normalized));
      if (categoryMatches ||
          eligibilityMatches ||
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
        eligibility: GovEligibilityDetails(
          targetGroup: 'Enrolled post-matric students from eligible categories',
          ageLimit: '16–30 years',
          incomeLimit: '≤ ₹2.5L / year',
          criteria: [
            'Applicant must be an Indian citizen residing in the state.',
            'Must be enrolled in a recognized Class 11, 12, diploma, UG, or PG course.',
            'Must have passed the previous qualifying examination with regular attendance.',
            'Must maintain an active Aadhaar-seeded personal bank account.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'edu_exam_fee',
        title: 'Board & University Exam Fee',
        subtitle: 'Pay semester and public examination fees online',
        feeLabel: '₹450',
        applicationFee: 450,
        processingTime: 'Instant',
        icon: Icons.assignment_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'Registered board and university students',
          ageLimit: 'No age bar',
          incomeLimit: 'No limit',
          criteria: [
            'Must hold a valid institution roll number or university registration ID.',
            'Minimum 75% attendance required unless formally condoned by the college.',
            'Internal assessment marks must be submitted by the institution.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'edu_hall_ticket',
        title: 'Bonafide & Hall Ticket',
        subtitle: 'Request verified student certificates and admit cards',
        feeLabel: '₹50',
        applicationFee: 50,
        processingTime: '2–3 days',
        icon: Icons.menu_book_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'Current students and recent pass-outs',
          ageLimit: 'No age bar',
          incomeLimit: 'No limit',
          criteria: [
            'Applicant must be currently enrolled or graduated within the last academic year.',
            'No pending disciplinary hold or unpaid mandatory tuition dues.',
            'Student ID and registered mobile number must be verified.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'edu_transfer',
        title: 'Migration & Equivalence',
        subtitle: 'Academic transfer approval and mark sheet verification',
        feeLabel: '₹200',
        applicationFee: 200,
        processingTime: '5–7 days',
        icon: Icons.fact_check_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'Students transferring between boards or universities',
          ageLimit: 'No age bar',
          incomeLimit: 'No limit',
          criteria: [
            'Previous qualification must be awarded by a recognized board or university.',
            'Original consolidated mark sheet or provisional certificate must be available.',
            'Applicant must submit a valid transfer or no-objection request if applicable.',
          ],
        ),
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
        eligibility: GovEligibilityDetails(
          targetGroup: 'Residents needing official household income proof',
          ageLimit: '18+ (or parent for minors)',
          incomeLimit: 'All income brackets',
          criteria: [
            'Applicant must be a permanent resident within the revenue jurisdiction.',
            'For minors, a parent or legal guardian must apply on their behalf.',
            'All earning family members must disclose annual salary, business, or farm income.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'cert_community',
        title: 'Community Certificate',
        subtitle: 'Verified caste and community status certificate',
        feeLabel: '₹60',
        applicationFee: 60,
        processingTime: '7–10 days',
        icon: Icons.badge_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'Citizens belonging to notified communities',
          ageLimit: 'All ages (via parent)',
          incomeLimit: 'No limit',
          criteria: [
            'Applicant or parent must be a permanent resident of the state.',
            'Community claimed must appear on the state or central notified list.',
            'Supporting lineage record (parent certificate or school TC) must be provided.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'cert_birth',
        title: 'Birth & Death Extract',
        subtitle: 'Digital copy of registered birth or death certificate',
        feeLabel: '₹100',
        applicationFee: 100,
        processingTime: '1–3 days',
        icon: Icons.child_care_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'Registered individual, family member, or legal guardian',
          ageLimit: 'All ages',
          incomeLimit: 'No limit',
          criteria: [
            'Event must already be registered with the local municipal or panchayat office.',
            'Applicant must know the registration date, hospital/location, and parent names.',
            'Delayed registrations beyond 21 days require additional magistrate approval.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'cert_nativity',
        title: 'Nativity & Residence Proof',
        subtitle: 'State domicile and address verification certificate',
        feeLabel: '₹60',
        applicationFee: 60,
        processingTime: '5–7 days',
        icon: Icons.home_work_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'Long-term state residents and students',
          ageLimit: 'All ages',
          incomeLimit: 'No limit',
          criteria: [
            'Applicant or parents must have resided continuously in the state for at least 5 years.',
            'Must hold valid address proof such as ration card, voter ID, or utility bill.',
            'Applicant must not hold an active duplicate domicile certificate in another state.',
          ],
        ),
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
        eligibility: GovEligibilityDetails(
          targetGroup: 'Eligible Indian citizens applying for public posts',
          ageLimit: '18–32 years*',
          incomeLimit: 'No limit',
          criteria: [
            'Must possess the educational qualification listed in the recruitment notification.',
            'Age relaxation applies for reserved categories as per government norms.',
            'Applicant must hold a valid One-Time Registration (OTR) or active email/mobile.',
            'Must be medically fit and free from statutory disqualifications.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'job_employment',
        title: 'Employment Registration',
        subtitle: 'New registration, qualification update, and renewal',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '2–3 days',
        icon: Icons.badge_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'Unemployed youth and job seekers in the state',
          ageLimit: '14–45 years',
          incomeLimit: 'No limit',
          criteria: [
            'Must be a permanent resident of the district/state employment exchange zone.',
            'Must have completed at least SSLC/Class 10 or an accredited skill trade.',
            'Cannot hold active full-time permanent government employment.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'job_skill',
        title: 'Skill Development Training',
        subtitle: 'Enroll in certified vocational and youth training batches',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '3–5 days',
        icon: Icons.engineering_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'School/college dropouts, graduates, and job seekers',
          ageLimit: '18–35 years',
          incomeLimit: 'Priority: ≤ ₹3L',
          criteria: [
            'Must be an Indian citizen willing to attend full-time or blended training.',
            'No prior enrollment in the same funded trade course within the last 12 months.',
            'Minimum basic literacy or course-specific schooling level is required.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'job_admit',
        title: 'Interview & Verification',
        subtitle: 'Download call letters and upload job verification docs',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '1–2 days',
        icon: Icons.fact_check_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'Shortlisted candidates from written recruitment exams',
          ageLimit: 'As per exam norm',
          incomeLimit: 'No limit',
          criteria: [
            'Candidate must have qualified in the preliminary or main written stage.',
            'Application registration number and date of birth must match exam records.',
            'All original certificates must be presented on the scheduled verification date.',
          ],
        ),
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
        eligibility: GovEligibilityDetails(
          targetGroup: 'Senior citizens and eligible vulnerable residents',
          ageLimit: '60+ years',
          incomeLimit: 'BPL / ≤ ₹1L',
          criteria: [
            'Applicant must be a permanent state resident aged 60 years or above.',
            'Must belong to a Below Poverty Line (BPL) or destitute household.',
            'Must not receive any other regular central or state government pension.',
            'An active Aadhaar-linked savings bank account is mandatory for DBT payouts.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'wel_health',
        title: 'Health Insurance Card',
        subtitle: 'Apply for cashless family medical welfare coverage',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '7–10 days',
        icon: Icons.local_hospital_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'Low-income and eligible resident families',
          ageLimit: 'All family ages',
          incomeLimit: '≤ ₹1.2L / year',
          criteria: [
            'Family must be listed on a valid state ration card or SECC beneficiary database.',
            'Annual family income must not exceed the scheme threshold set by the state.',
            'Each listed member must complete Aadhaar e-KYC before hospital empanelment.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'wel_housing',
        title: 'Housing Subsidy Scheme',
        subtitle: 'Assistance for affordable home construction and repair',
        feeLabel: 'Free',
        applicationFee: 0,
        processingTime: '20–30 days',
        icon: Icons.house_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'Houseless and EWS/LIG families',
          ageLimit: '18+ years',
          incomeLimit: '≤ ₹3L / year',
          criteria: [
            'Applicant family must not own a pucca (permanent) house anywhere in India.',
            'Applicant must own clear residential land or qualify under an allotted plot list.',
            'Household should not have previously availed any central/state housing subsidy.',
          ],
        ),
      ),
      GovServiceItem(
        id: 'wel_ration',
        title: 'Ration & Family Card',
        subtitle: 'Add family members, address changes, and subsidy updates',
        feeLabel: '₹25',
        applicationFee: 25,
        processingTime: '7–12 days',
        icon: Icons.family_restroom_outlined,
        eligibility: GovEligibilityDetails(
          targetGroup: 'Resident households applying or updating family details',
          ageLimit: '18+ (Head of family)',
          incomeLimit: 'All brackets*',
          criteria: [
            'Head of household must reside permanently at the declared local address.',
            'Family members must not already appear on another active ration card.',
            'Birth certificate or marriage proof is required when adding new members.',
          ],
        ),
      ),
    ],
  ),
];
