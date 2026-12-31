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

class GovRequiredDocument {
  const GovRequiredDocument({
    required this.name,
    required this.note,
    this.isMandatory = true,
  });

  final String name;
  final String note;
  final bool isMandatory;
}

class GovApplicationStep {
  const GovApplicationStep({
    required this.title,
    required this.description,
    this.estimatedTime,
  });

  final String title;
  final String description;
  final String? estimatedTime;
}

class GovRequiredDocument {
  const GovRequiredDocument({
    required this.name,
    required this.note,
    this.isMandatory = true,
  });

  final String name;
  final String note;
  final bool isMandatory;
}

class GovApplicationStep {
  const GovApplicationStep({
    required this.title,
    required this.description,
    this.estimatedTime,
  });

  final String title;
  final String description;
  final String? estimatedTime;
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
    required this.requiredDocuments,
    required this.applicationSteps,
    required this.requiredDocuments,
    required this.applicationSteps,
  });

  final String id;
  final String title;
  final String subtitle;
  final String feeLabel;
  final int applicationFee;
  final String processingTime;
  final IconData icon;
  final GovEligibilityDetails eligibility;
  final List<GovRequiredDocument> requiredDocuments;
  final List<GovApplicationStep> applicationSteps;
  final List<GovRequiredDocument> requiredDocuments;
  final List<GovApplicationStep> applicationSteps;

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
      final documentMatches = service.requiredDocuments
          .any((doc) => doc.name.toLowerCase().contains(normalized));
      if (categoryMatches ||
          eligibilityMatches ||
          documentMatches ||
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card',
            note: 'Front and back scan for identity and e-KYC (PDF/JPG).',
          ),
          GovRequiredDocument(
            name: 'Income Certificate',
            note: 'Issued by Tahsildar within the last 12 months.',
          ),
          GovRequiredDocument(
            name: 'Previous Mark Sheet',
            note: 'Latest qualifying exam pass certificate or mark statement.',
          ),
          GovRequiredDocument(
            name: 'Bank Passbook Copy',
            note: 'First page showing account number, IFSC, and student name.',
          ),
          GovRequiredDocument(
            name: 'Bonafide Certificate',
            note: 'Current-year enrollment proof from school or college.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Register on Scholarship Portal',
            description: 'Create an account with your Aadhaar-linked mobile number and verify via OTP.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Enter Academic & Bank Details',
            description: 'Fill institution code, course year, previous exam score, and personal bank IFSC.',
            estimatedTime: '5 mins',
          ),
          GovApplicationStep(
            title: 'Upload Required Documents',
            description: 'Attach clear PDF/JPG scans of Aadhaar, income certificate, mark sheet, and passbook.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Institution Verification & Tracking',
            description: 'Submit the form (Free) and save your application ID while your college approves it.',
            estimatedTime: '10–15 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card',
            note: 'Front and back scan for identity and e-KYC (PDF/JPG).',
          ),
          GovRequiredDocument(
            name: 'Income Certificate',
            note: 'Issued by Tahsildar within the last 12 months.',
          ),
          GovRequiredDocument(
            name: 'Previous Mark Sheet',
            note: 'Latest qualifying exam pass certificate or mark statement.',
          ),
          GovRequiredDocument(
            name: 'Bank Passbook Copy',
            note: 'First page showing account number, IFSC, and student name.',
          ),
          GovRequiredDocument(
            name: 'Bonafide Certificate',
            note: 'Current-year enrollment proof from school or college.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Register on Scholarship Portal',
            description: 'Create an account with your Aadhaar-linked mobile number and verify via OTP.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Enter Academic & Bank Details',
            description: 'Fill institution code, course year, previous exam score, and personal bank IFSC.',
            estimatedTime: '5 mins',
          ),
          GovApplicationStep(
            title: 'Upload Required Documents',
            description: 'Attach clear PDF/JPG scans of Aadhaar, income certificate, mark sheet, and passbook.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Institution Verification & Tracking',
            description: 'Submit the form (Free) and save your application ID while your college approves it.',
            estimatedTime: '10–15 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Student ID / Roll Number',
            note: 'Current semester college or board registration card.',
          ),
          GovRequiredDocument(
            name: 'Exam Application Form',
            note: 'Filled subject list approved by department head.',
          ),
          GovRequiredDocument(
            name: 'Passport-Size Photograph',
            note: 'Recent clear photo on plain light background (JPG).',
          ),
          GovRequiredDocument(
            name: 'Fee Concession Proof',
            note: 'Required only if claiming category or merit waiver.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Sign In with Roll Number',
            description: 'Open the exam portal and enter your university registration ID and date of birth.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Select Subjects & Verify Details',
            description: 'Confirm your registered papers, photo, and exam center preference.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Pay Examination Fee',
            description: 'Complete the ₹450 fee payment using UPI, net banking, or debit card.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Download Confirmation Receipt',
            description: 'Save the stamped payment receipt for hall ticket issuance.',
            estimatedTime: 'Instant',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Student ID / Roll Number',
            note: 'Current semester college or board registration card.',
          ),
          GovRequiredDocument(
            name: 'Exam Application Form',
            note: 'Filled subject list approved by department head.',
          ),
          GovRequiredDocument(
            name: 'Passport-Size Photograph',
            note: 'Recent clear photo on plain light background (JPG).',
          ),
          GovRequiredDocument(
            name: 'Fee Concession Proof',
            note: 'Required only if claiming category or merit waiver.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Sign In with Roll Number',
            description: 'Open the exam portal and enter your university registration ID and date of birth.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Select Subjects & Verify Details',
            description: 'Confirm your registered papers, photo, and exam center preference.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Pay Examination Fee',
            description: 'Complete the ₹450 fee payment using UPI, net banking, or debit card.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Download Confirmation Receipt',
            description: 'Save the stamped payment receipt for hall ticket issuance.',
            estimatedTime: 'Instant',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Institution ID Card',
            note: 'Clear copy of active student identity card.',
          ),
          GovRequiredDocument(
            name: 'Last Fee Receipt',
            note: 'Proof of cleared tuition or exam registration dues.',
          ),
          GovRequiredDocument(
            name: 'Passport-Size Photograph',
            note: 'Recent color photograph for hall ticket printing.',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Choose Document Type',
            description: 'Select either Bonafide Certificate or Hall Ticket download request.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Upload Student ID & Receipt',
            description: 'Attach your ID card, latest fee receipt, and passport-size photograph.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Pay Processing Fee',
            description: 'Pay the ₹50 digital verification fee online and note the reference number.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Download Verified Copy',
            description: 'Receive an SMS alert once approved and download the signed PDF.',
            estimatedTime: '2–3 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Institution ID Card',
            note: 'Clear copy of active student identity card.',
          ),
          GovRequiredDocument(
            name: 'Last Fee Receipt',
            note: 'Proof of cleared tuition or exam registration dues.',
          ),
          GovRequiredDocument(
            name: 'Passport-Size Photograph',
            note: 'Recent color photograph for hall ticket printing.',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Choose Document Type',
            description: 'Select either Bonafide Certificate or Hall Ticket download request.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Upload Student ID & Receipt',
            description: 'Attach your ID card, latest fee receipt, and passport-size photograph.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Pay Processing Fee',
            description: 'Pay the ₹50 digital verification fee online and note the reference number.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Download Verified Copy',
            description: 'Receive an SMS alert once approved and download the signed PDF.',
            estimatedTime: '2–3 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Transfer Certificate (TC)',
            note: 'Issued by the last attended school, board, or university.',
          ),
          GovRequiredDocument(
            name: 'Consolidated Mark Sheet',
            note: 'Certified scan of final semester or board mark statement.',
          ),
          GovRequiredDocument(
            name: 'Aadhaar Card / Passport',
            note: 'Government identity proof matching academic name.',
          ),
          GovRequiredDocument(
            name: 'Course Syllabus Copy',
            note: 'Helpful for equivalence checks across different universities.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Fill Previous & Target Board Details',
            description: 'Enter both issuing university and destination institution details accurately.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Upload TC & Mark Sheets',
            description: 'Upload scans of your transfer certificate, mark sheet, and ID proof.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Submit ₹200 Application Fee',
            description: 'Pay the official migration processing fee and download the receipt.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Track Verification & Download',
            description: 'Track board review online and download the digitally signed certificate.',
            estimatedTime: '5–7 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Transfer Certificate (TC)',
            note: 'Issued by the last attended school, board, or university.',
          ),
          GovRequiredDocument(
            name: 'Consolidated Mark Sheet',
            note: 'Certified scan of final semester or board mark statement.',
          ),
          GovRequiredDocument(
            name: 'Aadhaar Card / Passport',
            note: 'Government identity proof matching academic name.',
          ),
          GovRequiredDocument(
            name: 'Course Syllabus Copy',
            note: 'Helpful for equivalence checks across different universities.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Fill Previous & Target Board Details',
            description: 'Enter both issuing university and destination institution details accurately.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Upload TC & Mark Sheets',
            description: 'Upload scans of your transfer certificate, mark sheet, and ID proof.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Submit ₹200 Application Fee',
            description: 'Pay the official migration processing fee and download the receipt.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Track Verification & Download',
            description: 'Track board review online and download the digitally signed certificate.',
            estimatedTime: '5–7 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card',
            note: 'Identity proof of applicant (or parent for minor applicants).',
          ),
          GovRequiredDocument(
            name: 'Ration / Smart Card',
            note: 'Family address and household member verification proof.',
          ),
          GovRequiredDocument(
            name: 'Salary Slip / Income Self-Declaration',
            note: 'Latest 3 months payslip, ITR, or signed annual declaration.',
          ),
          GovRequiredDocument(
            name: 'Passport-Size Photograph',
            note: 'Recent digital photograph for certificate printing.',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Verify Resident Profile',
            description: 'Sign in with your Citizen Portal ID and verify your district and taluk address.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Enter Family Income Details',
            description: 'List each earning family member and declared annual income source.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Proof & Pay ₹60',
            description: 'Attach Aadhaar, ration card, payslip or self-declaration, then pay ₹60.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Download Revenue Certificate',
            description: 'After VAO/RI verification, download your QR-signed Income Certificate.',
            estimatedTime: '5–7 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card',
            note: 'Identity proof of applicant (or parent for minor applicants).',
          ),
          GovRequiredDocument(
            name: 'Ration / Smart Card',
            note: 'Family address and household member verification proof.',
          ),
          GovRequiredDocument(
            name: 'Salary Slip / Income Self-Declaration',
            note: 'Latest 3 months payslip, ITR, or signed annual declaration.',
          ),
          GovRequiredDocument(
            name: 'Passport-Size Photograph',
            note: 'Recent digital photograph for certificate printing.',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Verify Resident Profile',
            description: 'Sign in with your Citizen Portal ID and verify your district and taluk address.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Enter Family Income Details',
            description: 'List each earning family member and declared annual income source.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Proof & Pay ₹60',
            description: 'Attach Aadhaar, ration card, payslip or self-declaration, then pay ₹60.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Download Revenue Certificate',
            description: 'After VAO/RI verification, download your QR-signed Income Certificate.',
            estimatedTime: '5–7 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card',
            note: 'Valid identity proof of the applicant or parent.',
          ),
          GovRequiredDocument(
            name: 'Parent Community Certificate',
            note: 'Copy of father, mother, or sibling certificate for lineage proof.',
          ),
          GovRequiredDocument(
            name: 'Ration Card / Address Proof',
            note: 'Local residential proof matching revenue jurisdiction.',
          ),
          GovRequiredDocument(
            name: 'School Transfer Certificate (TC)',
            note: 'Optional supporting record showing community entry.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Open Community Certificate Form',
            description: 'Log in and select your taluk and revenue village under Certificates.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Attach Lineage & ID Proof',
            description: 'Upload Aadhaar, parent community certificate, and address proof.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Pay ₹60 Fee & Submit',
            description: 'Complete payment online and save the acknowledgement slip.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Field Review & Download',
            description: 'Track officer verification and download your signed digital certificate.',
            estimatedTime: '7–10 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card',
            note: 'Valid identity proof of the applicant or parent.',
          ),
          GovRequiredDocument(
            name: 'Parent Community Certificate',
            note: 'Copy of father, mother, or sibling certificate for lineage proof.',
          ),
          GovRequiredDocument(
            name: 'Ration Card / Address Proof',
            note: 'Local residential proof matching revenue jurisdiction.',
          ),
          GovRequiredDocument(
            name: 'School Transfer Certificate (TC)',
            note: 'Optional supporting record showing community entry.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Open Community Certificate Form',
            description: 'Log in and select your taluk and revenue village under Certificates.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Attach Lineage & ID Proof',
            description: 'Upload Aadhaar, parent community certificate, and address proof.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Pay ₹60 Fee & Submit',
            description: 'Complete payment online and save the acknowledgement slip.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Field Review & Download',
            description: 'Track officer verification and download your signed digital certificate.',
            estimatedTime: '7–10 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Hospital Discharge / Medical Slip',
            note: 'Event confirmation document issued by hospital or doctor.',
          ),
          GovRequiredDocument(
            name: 'Parent / Informant ID Proof',
            note: 'Aadhaar card, passport, or voter ID of applicant.',
          ),
          GovRequiredDocument(
            name: 'Address Proof',
            note: 'Utility bill or ration card showing registered address.',
          ),
          GovRequiredDocument(
            name: 'Affidavit for Late Entry',
            note: 'Only needed if registration exceeded 21 days.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Search Civil Registration Record',
            description: 'Enter the date of event, hospital or municipality, and parent names.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Confirm Record & Upload ID',
            description: 'Match the found record and attach informant ID and address proof.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Pay ₹100 Extract Fee',
            description: 'Pay online to generate your digitally verified copy request.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Download Digital Extract',
            description: 'Download the QR-verifiable PDF once released by the registrar.',
            estimatedTime: '1–3 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Hospital Discharge / Medical Slip',
            note: 'Event confirmation document issued by hospital or doctor.',
          ),
          GovRequiredDocument(
            name: 'Parent / Informant ID Proof',
            note: 'Aadhaar card, passport, or voter ID of applicant.',
          ),
          GovRequiredDocument(
            name: 'Address Proof',
            note: 'Utility bill or ration card showing registered address.',
          ),
          GovRequiredDocument(
            name: 'Affidavit for Late Entry',
            note: 'Only needed if registration exceeded 21 days.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Search Civil Registration Record',
            description: 'Enter the date of event, hospital or municipality, and parent names.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Confirm Record & Upload ID',
            description: 'Match the found record and attach informant ID and address proof.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Pay ₹100 Extract Fee',
            description: 'Pay online to generate your digitally verified copy request.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Download Digital Extract',
            description: 'Download the QR-verifiable PDF once released by the registrar.',
            estimatedTime: '1–3 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card',
            note: 'Identity and current address verification.',
          ),
          GovRequiredDocument(
            name: '5-Year Residence Proof',
            note: 'Ration card, voter ID, property tax, or electricity bills.',
          ),
          GovRequiredDocument(
            name: 'Birth Certificate / School TC',
            note: 'Confirms place of birth or long-term schooling in the state.',
          ),
          GovRequiredDocument(
            name: 'Passport-Size Photograph',
            note: 'Recent clear color photograph (JPG/PNG).',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Fill Residency Duration Details',
            description: 'Enter your current address, district, and continuous years of stay.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Upload Residence Proofs',
            description: 'Attach Aadhaar, 5-year address proof, TC/birth copy, and photograph.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Pay ₹60 Fee Online',
            description: 'Confirm declaration and pay the official application fee.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Track & Download Certificate',
            description: 'Check Tahsildar verification status and save your digital certificate.',
            estimatedTime: '5–7 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card',
            note: 'Identity and current address verification.',
          ),
          GovRequiredDocument(
            name: '5-Year Residence Proof',
            note: 'Ration card, voter ID, property tax, or electricity bills.',
          ),
          GovRequiredDocument(
            name: 'Birth Certificate / School TC',
            note: 'Confirms place of birth or long-term schooling in the state.',
          ),
          GovRequiredDocument(
            name: 'Passport-Size Photograph',
            note: 'Recent clear color photograph (JPG/PNG).',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Fill Residency Duration Details',
            description: 'Enter your current address, district, and continuous years of stay.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Upload Residence Proofs',
            description: 'Attach Aadhaar, 5-year address proof, TC/birth copy, and photograph.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Pay ₹60 Fee Online',
            description: 'Confirm declaration and pay the official application fee.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Track & Download Certificate',
            description: 'Check Tahsildar verification status and save your digital certificate.',
            estimatedTime: '5–7 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Educational Qualification Certificates',
            note: 'SSLC, HSC, diploma, or degree certificates per post norm.',
          ),
          GovRequiredDocument(
            name: 'Aadhaar / Government Photo ID',
            note: 'Used for identity matching at exam center.',
          ),
          GovRequiredDocument(
            name: 'Photograph & Signature Scan',
            note: 'Passport photo and clear ink signature on white sheet.',
          ),
          GovRequiredDocument(
            name: 'Community / PwD Certificate',
            note: 'Required only if claiming age or fee relaxation.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Complete One-Time Registration',
            description: 'Create or sign in to your OTR profile using verified mobile and email.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Choose Recruitment Notification',
            description: 'Select the open post, confirm eligibility, and choose exam center.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Upload Photo, Signature & Docs',
            description: 'Attach properly sized photo, signature scan, and qualification records.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Pay ₹150 & Save Application',
            description: 'Submit the exam fee online and print your final application PDF.',
            estimatedTime: 'Instant',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Educational Qualification Certificates',
            note: 'SSLC, HSC, diploma, or degree certificates per post norm.',
          ),
          GovRequiredDocument(
            name: 'Aadhaar / Government Photo ID',
            note: 'Used for identity matching at exam center.',
          ),
          GovRequiredDocument(
            name: 'Photograph & Signature Scan',
            note: 'Passport photo and clear ink signature on white sheet.',
          ),
          GovRequiredDocument(
            name: 'Community / PwD Certificate',
            note: 'Required only if claiming age or fee relaxation.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Complete One-Time Registration',
            description: 'Create or sign in to your OTR profile using verified mobile and email.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Choose Recruitment Notification',
            description: 'Select the open post, confirm eligibility, and choose exam center.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Upload Photo, Signature & Docs',
            description: 'Attach properly sized photo, signature scan, and qualification records.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Pay ₹150 & Save Application',
            description: 'Submit the exam fee online and print your final application PDF.',
            estimatedTime: 'Instant',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card & Address Proof',
            note: 'Verifies district employment exchange jurisdiction.',
          ),
          GovRequiredDocument(
            name: 'SSLC / Highest Mark Sheet',
            note: 'Qualification record used for seniority registration.',
          ),
          GovRequiredDocument(
            name: 'Community Certificate',
            note: 'Recorded for priority roster eligibility.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Create Candidate Account',
            description: 'Sign up on the Employment Exchange portal with your district zone.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Enter Qualification History',
            description: 'Add SSLC, HSC, diploma, or degree marks and pass year carefully.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Verification Scans',
            description: 'Attach Aadhaar, address proof, and latest mark sheet copies.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Download Registration Card',
            description: 'Receive your free seniority registration ID once approved.',
            estimatedTime: '2–3 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card & Address Proof',
            note: 'Verifies district employment exchange jurisdiction.',
          ),
          GovRequiredDocument(
            name: 'SSLC / Highest Mark Sheet',
            note: 'Qualification record used for seniority registration.',
          ),
          GovRequiredDocument(
            name: 'Community Certificate',
            note: 'Recorded for priority roster eligibility.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Create Candidate Account',
            description: 'Sign up on the Employment Exchange portal with your district zone.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Enter Qualification History',
            description: 'Add SSLC, HSC, diploma, or degree marks and pass year carefully.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Verification Scans',
            description: 'Attach Aadhaar, address proof, and latest mark sheet copies.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Download Registration Card',
            description: 'Receive your free seniority registration ID once approved.',
            estimatedTime: '2–3 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card',
            note: 'Required for attendance tracking and certification.',
          ),
          GovRequiredDocument(
            name: 'Educational Certificate',
            note: 'Latest school or college completion mark sheet.',
          ),
          GovRequiredDocument(
            name: 'Bank Account Details',
            note: 'For stipend transfers where applicable.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Pick Trade & Training Center',
            description: 'Browse nearby accredited centers and select your preferred course.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Submit Candidate Details',
            description: 'Enter contact, education level, and Aadhaar details on the enrollment form.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Upload Supporting Documents',
            description: 'Attach Aadhaar, latest mark sheet, and optional bank passbook copy.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Confirm Batch Seat',
            description: 'Receive SMS batch schedule and attend orientation at the selected center.',
            estimatedTime: '3–5 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card',
            note: 'Required for attendance tracking and certification.',
          ),
          GovRequiredDocument(
            name: 'Educational Certificate',
            note: 'Latest school or college completion mark sheet.',
          ),
          GovRequiredDocument(
            name: 'Bank Account Details',
            note: 'For stipend transfers where applicable.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Pick Trade & Training Center',
            description: 'Browse nearby accredited centers and select your preferred course.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Submit Candidate Details',
            description: 'Enter contact, education level, and Aadhaar details on the enrollment form.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Upload Supporting Documents',
            description: 'Attach Aadhaar, latest mark sheet, and optional bank passbook copy.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Confirm Batch Seat',
            description: 'Receive SMS batch schedule and attend orientation at the selected center.',
            estimatedTime: '3–5 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Written Exam Call Letter / Hall Ticket',
            note: 'Download from portal with registration number.',
          ),
          GovRequiredDocument(
            name: 'Original Educational Certificates',
            note: 'All mark sheets and degree certificates in chronological order.',
          ),
          GovRequiredDocument(
            name: 'Valid Photo ID Proof',
            note: 'Aadhaar card, PAN, voter ID, or driving licence.',
          ),
          GovRequiredDocument(
            name: 'Experience Certificate / NOC',
            note: 'Required for employed candidates or experience-based posts.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Log In with Registration ID',
            description: 'Enter your exam roll number and date of birth to confirm shortlist status.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Pre-Upload Original Scans',
            description: 'Upload clear scans of all required certificates before your slot date.',
            estimatedTime: '5 mins',
          ),
          GovApplicationStep(
            title: 'Download Interview Call Letter',
            description: 'Check venue, reporting time, and print the official verification memo.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Attend Document Verification',
            description: 'Bring originals and one photocopy set for final scrutiny.',
            estimatedTime: '1–2 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Written Exam Call Letter / Hall Ticket',
            note: 'Download from portal with registration number.',
          ),
          GovRequiredDocument(
            name: 'Original Educational Certificates',
            note: 'All mark sheets and degree certificates in chronological order.',
          ),
          GovRequiredDocument(
            name: 'Valid Photo ID Proof',
            note: 'Aadhaar card, PAN, voter ID, or driving licence.',
          ),
          GovRequiredDocument(
            name: 'Experience Certificate / NOC',
            note: 'Required for employed candidates or experience-based posts.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Log In with Registration ID',
            description: 'Enter your exam roll number and date of birth to confirm shortlist status.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Pre-Upload Original Scans',
            description: 'Upload clear scans of all required certificates before your slot date.',
            estimatedTime: '5 mins',
          ),
          GovApplicationStep(
            title: 'Download Interview Call Letter',
            description: 'Check venue, reporting time, and print the official verification memo.',
            estimatedTime: '1 min',
          ),
          GovApplicationStep(
            title: 'Attend Document Verification',
            description: 'Bring originals and one photocopy set for final scrutiny.',
            estimatedTime: '1–2 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card & Age Proof',
            note: 'Voter ID, birth certificate, or Aadhaar confirming 60+ age.',
          ),
          GovRequiredDocument(
            name: 'Income / BPL Certificate',
            note: 'Issued by revenue authority confirming household eligibility.',
          ),
          GovRequiredDocument(
            name: 'Bank Passbook Copy',
            note: 'Active Aadhaar-linked account for monthly DBT credit.',
          ),
          GovRequiredDocument(
            name: 'Ration Card',
            note: 'Confirms state residency and family unit details.',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Select Social Pension Scheme',
            description: 'Open Welfare Schemes and pick Old Age Pension enrollment.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Enter Age & Bank Details',
            description: 'Provide Aadhaar-linked bank details and residential taluk info.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Proof Documents',
            description: 'Attach age proof, BPL/income certificate, passbook, and ration card.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Officer Verification & DBT Start',
            description: 'After field verification, monthly pension credits start automatically.',
            estimatedTime: '15–20 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card & Age Proof',
            note: 'Voter ID, birth certificate, or Aadhaar confirming 60+ age.',
          ),
          GovRequiredDocument(
            name: 'Income / BPL Certificate',
            note: 'Issued by revenue authority confirming household eligibility.',
          ),
          GovRequiredDocument(
            name: 'Bank Passbook Copy',
            note: 'Active Aadhaar-linked account for monthly DBT credit.',
          ),
          GovRequiredDocument(
            name: 'Ration Card',
            note: 'Confirms state residency and family unit details.',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Select Social Pension Scheme',
            description: 'Open Welfare Schemes and pick Old Age Pension enrollment.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Enter Age & Bank Details',
            description: 'Provide Aadhaar-linked bank details and residential taluk info.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Proof Documents',
            description: 'Attach age proof, BPL/income certificate, passbook, and ration card.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Officer Verification & DBT Start',
            description: 'After field verification, monthly pension credits start automatically.',
            estimatedTime: '15–20 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Ration / Family Smart Card',
            note: 'Shows all eligible family members covered under the card.',
          ),
          GovRequiredDocument(
            name: 'Aadhaar Cards of Members',
            note: 'Required for individual e-KYC verification.',
          ),
          GovRequiredDocument(
            name: 'Income Certificate',
            note: 'Valid annual household income proof within scheme cap.',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Check Family Eligibility',
            description: 'Enter your ration card number to confirm eligible family members.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Complete Aadhaar e-KYC',
            description: 'Verify each family member using OTP-based Aadhaar confirmation.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Income & Card Copy',
            description: 'Attach your income certificate and smart card scan.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Download Digital Health Card',
            description: 'Save or print the QR health card once approved for cashless care.',
            estimatedTime: '7–10 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Ration / Family Smart Card',
            note: 'Shows all eligible family members covered under the card.',
          ),
          GovRequiredDocument(
            name: 'Aadhaar Cards of Members',
            note: 'Required for individual e-KYC verification.',
          ),
          GovRequiredDocument(
            name: 'Income Certificate',
            note: 'Valid annual household income proof within scheme cap.',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Check Family Eligibility',
            description: 'Enter your ration card number to confirm eligible family members.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Complete Aadhaar e-KYC',
            description: 'Verify each family member using OTP-based Aadhaar confirmation.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Income & Card Copy',
            description: 'Attach your income certificate and smart card scan.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Download Digital Health Card',
            description: 'Save or print the QR health card once approved for cashless care.',
            estimatedTime: '7–10 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card & Ration Card',
            note: 'Identity and household verification for applicant family.',
          ),
          GovRequiredDocument(
            name: 'Income Certificate',
            note: 'Proof of EWS or LIG annual income category.',
          ),
          GovRequiredDocument(
            name: 'Land Title / Patta Document',
            note: 'Clear ownership or allotment record for proposed house site.',
          ),
          GovRequiredDocument(
            name: 'Bank Passbook Copy',
            note: 'For direct installment transfers into beneficiary account.',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Verify Household & Land Status',
            description: 'Confirm your family qualifies under EWS/LIG and provide plot details.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Title & Income Proofs',
            description: 'Attach Aadhaar, ration card, income certificate, patta, and passbook.',
            estimatedTime: '5 mins',
          ),
          GovApplicationStep(
            title: 'Submit for Site Inspection',
            description: 'Submit the free application and keep the inspection reference ID.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Approval & Installment Release',
            description: 'After geo-tagged inspection, subsidy installments release to your bank.',
            estimatedTime: '20–30 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Card & Ration Card',
            note: 'Identity and household verification for applicant family.',
          ),
          GovRequiredDocument(
            name: 'Income Certificate',
            note: 'Proof of EWS or LIG annual income category.',
          ),
          GovRequiredDocument(
            name: 'Land Title / Patta Document',
            note: 'Clear ownership or allotment record for proposed house site.',
          ),
          GovRequiredDocument(
            name: 'Bank Passbook Copy',
            note: 'For direct installment transfers into beneficiary account.',
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Verify Household & Land Status',
            description: 'Confirm your family qualifies under EWS/LIG and provide plot details.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Title & Income Proofs',
            description: 'Attach Aadhaar, ration card, income certificate, patta, and passbook.',
            estimatedTime: '5 mins',
          ),
          GovApplicationStep(
            title: 'Submit for Site Inspection',
            description: 'Submit the free application and keep the inspection reference ID.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Approval & Installment Release',
            description: 'After geo-tagged inspection, subsidy installments release to your bank.',
            estimatedTime: '20–30 days',
          ),
        ],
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
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Cards of All Members',
            note: 'Identity and deduplication check across state records.',
          ),
          GovRequiredDocument(
            name: 'Address Proof',
            note: 'Electricity bill, rental agreement, or property tax receipt.',
          ),
          GovRequiredDocument(
            name: 'Head of Family Photograph',
            note: 'Recent passport-size color photo for smart card printing.',
          ),
          GovRequiredDocument(
            name: 'Birth / Marriage Certificate',
            note: 'Needed when adding newborn children or newly married spouse.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Choose New Card or Update',
            description: 'Select new smart card request, member addition, or address correction.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Enter Family Member Details',
            description: 'Add each member’s name, relationship, and Aadhaar number accurately.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Proof & Pay ₹25',
            description: 'Attach address proof, photo, and certificates, then pay the ₹25 card fee.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Track & Receive Smart Card',
            description: 'Monitor approval online and collect or download your updated card.',
            estimatedTime: '7–12 days',
          ),
        ],
        requiredDocuments: [
          GovRequiredDocument(
            name: 'Aadhaar Cards of All Members',
            note: 'Identity and deduplication check across state records.',
          ),
          GovRequiredDocument(
            name: 'Address Proof',
            note: 'Electricity bill, rental agreement, or property tax receipt.',
          ),
          GovRequiredDocument(
            name: 'Head of Family Photograph',
            note: 'Recent passport-size color photo for smart card printing.',
          ),
          GovRequiredDocument(
            name: 'Birth / Marriage Certificate',
            note: 'Needed when adding newborn children or newly married spouse.',
            isMandatory: false,
          ),
        ],
        applicationSteps: [
          GovApplicationStep(
            title: 'Choose New Card or Update',
            description: 'Select new smart card request, member addition, or address correction.',
            estimatedTime: '2 mins',
          ),
          GovApplicationStep(
            title: 'Enter Family Member Details',
            description: 'Add each member’s name, relationship, and Aadhaar number accurately.',
            estimatedTime: '4 mins',
          ),
          GovApplicationStep(
            title: 'Upload Proof & Pay ₹25',
            description: 'Attach address proof, photo, and certificates, then pay the ₹25 card fee.',
            estimatedTime: '3 mins',
          ),
          GovApplicationStep(
            title: 'Track & Receive Smart Card',
            description: 'Monitor approval online and collect or download your updated card.',
            estimatedTime: '7–12 days',
          ),
        ],
      ),
    ],
  ),
];
