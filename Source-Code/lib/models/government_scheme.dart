import 'package:material_ui/material_ui.dart';

class GovernmentScheme {
  const GovernmentScheme({
    required this.id,
    required this.title,
    required this.ministry,
    required this.category,
    required this.benefitSummary,
    required this.shortDescription,
    required this.eligibilitySummary,
    required this.deadline,
    required this.feeLabel,
    required this.icon,
    required this.highlights,
  });

  final String id;
  final String title;
  final String ministry;
  final String category;
  final String benefitSummary;
  final String shortDescription;
  final String eligibilitySummary;
  final String deadline;
  final String feeLabel;
  final IconData icon;
  final List<String> highlights;
}

const List<GovernmentScheme> kGovernmentSchemes = [
  GovernmentScheme(
    id: 'sch_pm_scholarship',
    title: 'Post-Matric Scholarship Scheme',
    ministry: 'Ministry of Social Justice & Education',
    category: 'Education',
    benefitSummary: 'Up to ₹50,000 / year',
    shortDescription: 'Annual tuition reimbursement and maintenance allowance for deserving post-matric students.',
    eligibilitySummary: 'Enrolled Class 11–PG students; family income ≤ ₹2.5L/year.',
    deadline: '20 Jan 2027',
    feeLabel: 'Free',
    icon: Icons.school_outlined,
    highlights: [
      'Direct Benefit Transfer (DBT) straight to student bank account.',
      'Covers mandatory tuition, exam, and book allowances.',
      'Renewable every academic year upon passing qualifying exams.',
    ],
  ),
  GovernmentScheme(
    id: 'sch_health_cover',
    title: 'Chief Minister Health Assurance',
    ministry: 'Department of Health & Family Welfare',
    category: 'Health',
    benefitSummary: '₹5 Lakh family cover',
    shortDescription: 'Cashless inpatient and specialty medical treatment across empanelled public and private hospitals.',
    eligibilitySummary: 'Eligible resident families on ration card; income ≤ ₹1.2L/year.',
    deadline: 'Open Year-Round',
    feeLabel: 'Free',
    icon: Icons.local_hospital_outlined,
    highlights: [
      'Covers over 1,000 diagnostic, surgical, and critical-care procedures.',
      'No waiting period for pre-existing covered family members.',
      'Instant digital QR health card verification at hospitals.',
    ],
  ),
  GovernmentScheme(
    id: 'sch_youth_skill',
    title: 'Yuva Skill & Employment Mission',
    ministry: 'Ministry of Skill Development',
    category: 'Jobs',
    benefitSummary: 'Free certified training',
    shortDescription: 'Industry-aligned vocational courses with placement support and stipends for eligible youth.',
    eligibilitySummary: 'Indian citizens aged 18–35 seeking employment or upskilling.',
    deadline: '05 Feb 2027',
    feeLabel: 'Free',
    icon: Icons.engineering_outlined,
    highlights: [
      'Hands-on training in IT, healthcare, electrical, and green energy trades.',
      'Government-recognized certificate awarded after assessment.',
      'Dedicated campus placement and apprenticeship fairs.',
    ],
  ),
  GovernmentScheme(
    id: 'sch_housing_aid',
    title: 'Affordable Housing Subsidy Scheme',
    ministry: 'Ministry of Housing & Urban Affairs',
    category: 'Housing',
    benefitSummary: 'Up to ₹2.5 Lakh grant',
    shortDescription: 'Financial assistance for EWS and LIG families to construct or upgrade a permanent home.',
    eligibilitySummary: 'Houseless families owning no pucca house; income ≤ ₹3L/year.',
    deadline: '31 Mar 2027',
    feeLabel: 'Free',
    icon: Icons.house_outlined,
    highlights: [
      'Stage-wise DBT installments released after verified inspection.',
      'Priority allocation for women heads of households and seniors.',
      'Zero portal application fee on official Feeora partner links.',
    ],
  ),
  GovernmentScheme(
    id: 'sch_senior_pension',
    title: 'Senior Citizen Social Pension',
    ministry: 'Department of Social Welfare',
    category: 'Welfare',
    benefitSummary: '₹1,200 / month pension',
    shortDescription: 'Regular monthly financial support for senior citizens from BPL and vulnerable households.',
    eligibilitySummary: 'Permanent residents aged 60+ with no other government pension.',
    deadline: 'Open Year-Round',
    feeLabel: 'Free',
    icon: Icons.elderly_outlined,
    highlights: [
      'Automated monthly credit on the 1st week via Aadhaar-linked DBT.',
      'Annual digital life-certificate renewal option.',
      'Zero middlemen or processing charges for enrollment.',
    ],
  ),
];
