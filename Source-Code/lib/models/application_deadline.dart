import 'package:material_ui/material_ui.dart';

enum DeadlineUrgency {
  closingSoon,
  upcoming,
  open,
}

class ApplicationDeadline {
  const ApplicationDeadline({
    required this.id,
    required this.title,
    required this.category,
    required this.lastDateLabel,
    required this.daysLeftLabel,
    required this.urgency,
    required this.feeLabel,
    required this.note,
    required this.icon,
  });

  final String id;
  final String title;
  final String category;
  final String lastDateLabel;
  final String daysLeftLabel;
  final DeadlineUrgency urgency;
  final String feeLabel;
  final String note;
  final IconData icon;

  String get urgencyLabel {
    switch (urgency) {
      case DeadlineUrgency.closingSoon:
        return 'Closing Soon';
      case DeadlineUrgency.upcoming:
        return 'Upcoming';
      case DeadlineUrgency.open:
        return 'Open';
    }
  }
}

const List<ApplicationDeadline> kImportantDeadlines = [
  ApplicationDeadline(
    id: 'dl_tuition_t2',
    title: 'Tuition Fee — Term 2',
    category: 'Education Fees',
    lastDateLabel: '15 Jan 2027',
    daysLeftLabel: '15 days left',
    urgency: DeadlineUrgency.closingSoon,
    feeLabel: '₹14,000',
    note: 'Pay before the last date to avoid late fee charges.',
    icon: Icons.school_outlined,
  ),
  ApplicationDeadline(
    id: 'dl_scholarship',
    title: 'Post-Matric Scholarship',
    category: 'Education',
    lastDateLabel: '20 Jan 2027',
    daysLeftLabel: '20 days left',
    urgency: DeadlineUrgency.closingSoon,
    feeLabel: 'Free',
    note: 'Final window for fresh and renewal applications.',
    icon: Icons.account_balance_outlined,
  ),
  ApplicationDeadline(
    id: 'dl_bus_fee',
    title: 'Bus & Transport Fee',
    category: 'Campus Fees',
    lastDateLabel: '25 Jan 2027',
    daysLeftLabel: '25 days left',
    urgency: DeadlineUrgency.upcoming,
    feeLabel: '₹4,500',
    note: 'Semester transport pass renewal deadline.',
    icon: Icons.directions_bus_outlined,
  ),
  ApplicationDeadline(
    id: 'dl_youth_skill',
    title: 'Yuva Skill & Employment Mission',
    category: 'Jobs & Skills',
    lastDateLabel: '05 Feb 2027',
    daysLeftLabel: '36 days left',
    urgency: DeadlineUrgency.upcoming,
    feeLabel: 'Free',
    note: 'Registration cutoff for Q1 vocational training batches.',
    icon: Icons.engineering_outlined,
  ),
  ApplicationDeadline(
    id: 'dl_public_exam',
    title: 'Public Exam Applications',
    category: 'Jobs',
    lastDateLabel: '12 Feb 2027',
    daysLeftLabel: '43 days left',
    urgency: DeadlineUrgency.upcoming,
    feeLabel: '₹150',
    note: 'Complete OTR verification and fee payment before midnight.',
    icon: Icons.assignment_outlined,
  ),
  ApplicationDeadline(
    id: 'dl_housing_aid',
    title: 'Affordable Housing Subsidy',
    category: 'Welfare Schemes',
    lastDateLabel: '31 Mar 2027',
    daysLeftLabel: '90 days left',
    urgency: DeadlineUrgency.open,
    feeLabel: 'Free',
    note: 'Open for eligible EWS/LIG households with land patta.',
    icon: Icons.house_outlined,
  ),
];
