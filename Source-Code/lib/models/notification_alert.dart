import 'package:material_ui/material_ui.dart';

enum AlertCategory {
  deadline,
  payment,
  status,
  scheme,
}

enum AlertPriority {
  urgent,
  normal,
}

class FeeoraAlert {
  const FeeoraAlert({
    required this.id,
    required this.title,
    required this.message,
    required this.timeLabel,
    required this.category,
    required this.priority,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String message;
  final String timeLabel;
  final AlertCategory category;
  final AlertPriority priority;
  final bool isRead;

  FeeoraAlert copyWith({bool? isRead}) {
    return FeeoraAlert(
      id: id,
      title: title,
      message: message,
      timeLabel: timeLabel,
      category: category,
      priority: priority,
      isRead: isRead ?? this.isRead,
    );
  }

  String get categoryLabel {
    switch (category) {
      case AlertCategory.deadline:
        return 'Deadline';
      case AlertCategory.payment:
        return 'Payment';
      case AlertCategory.status:
        return 'Update';
      case AlertCategory.scheme:
        return 'Scheme';
    }
  }

  IconData get icon {
    switch (category) {
      case AlertCategory.deadline:
        return Icons.event_busy_outlined;
      case AlertCategory.payment:
        return Icons.account_balance_wallet_outlined;
      case AlertCategory.status:
        return Icons.assignment_turned_in_outlined;
      case AlertCategory.scheme:
        return Icons.campaign_outlined;
    }
  }
}

const List<FeeoraAlert> kInitialAlerts = [
  FeeoraAlert(
    id: 'alrt_tuition',
    title: 'Tuition Fee Due Soon',
    message: 'Tuition Fee — Term 2 (₹14,000) is due on 15 Jan 2027. Pay early to avoid late charges.',
    timeLabel: '2h ago',
    category: AlertCategory.payment,
    priority: AlertPriority.urgent,
  ),
  FeeoraAlert(
    id: 'alrt_scholarship_deadline',
    title: 'Scholarship Deadline Reminder',
    message: 'Post-Matric Scholarship applications close on 20 Jan 2027. Upload your income certificate before submitting.',
    timeLabel: '5h ago',
    category: AlertCategory.deadline,
    priority: AlertPriority.urgent,
  ),
  FeeoraAlert(
    id: 'alrt_exam_pending',
    title: 'Application Payment Pending',
    message: 'Complete the ₹150 fee for Public Exam Applications (APP-2026-1105) to confirm your registration.',
    timeLabel: '1d ago',
    category: AlertCategory.payment,
    priority: AlertPriority.normal,
  ),
  FeeoraAlert(
    id: 'alrt_income_approved',
    title: 'Income Certificate Approved',
    message: 'Your application APP-2026-0987 has been approved and is ready to download.',
    timeLabel: '2d ago',
    category: AlertCategory.status,
    priority: AlertPriority.normal,
    isRead: true,
  ),
  FeeoraAlert(
    id: 'alrt_welfare_scheme',
    title: 'New Welfare Enrollment Open',
    message: 'Cashless Health Insurance Card renewal and new family enrollments are now open with ₹0 fee.',
    timeLabel: '4d ago',
    category: AlertCategory.scheme,
    priority: AlertPriority.normal,
    isRead: true,
  ),
];

int countUnreadAlerts(List<FeeoraAlert> alerts) =>
    alerts.where((alert) => !alert.isRead).length;
