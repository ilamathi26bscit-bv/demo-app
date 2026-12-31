class FaqItem {
  const FaqItem({
    required this.id,
    required this.category,
    required this.question,
    required this.answer,
  });

  final String id;
  final String category;
  final String question;
  final String answer;
}

const List<String> kFaqCategories = [
  'All',
  'General',
  'Fees',
  'Documents',
  'Eligibility',
  'Tracking',
];

const List<FaqItem> kFaqItems = [
  FaqItem(
    id: 'faq_1',
    category: 'General',
    question: 'What is Feeora and how does it help with government services?',
    answer:
        'Feeora organizes government services, welfare schemes, application fees, eligibility criteria, required document checklists, step-by-step instructions, and deadlines in one clean place.',
  ),
  FaqItem(
    id: 'faq_2',
    category: 'Fees',
    question: 'Are there any extra convenience charges on free applications?',
    answer:
        'No. Services marked Free carry a ₹0 official application fee and ₹0 portal convenience fee. Paid services clearly show the exact fee breakdown before you proceed.',
  ),
  FaqItem(
    id: 'faq_3',
    category: 'Fees',
    question: 'What should I do if my fee payment succeeded but status shows pending?',
    answer:
        'Wait 15–30 minutes for the payment gateway to sync. Save your transaction reference number and receipt, then recheck your application status under Track Application Status.',
  ),
  FaqItem(
    id: 'faq_4',
    category: 'Documents',
    question: 'What file formats are accepted when uploading documents?',
    answer:
        'Most government portals accept clear PDF or JPG/JPEG scans for certificates and PNG/JPG for passport-size photographs and signatures. Make sure text and seals are readable.',
  ),
  FaqItem(
    id: 'faq_5',
    category: 'Documents',
    question: 'Do I need to submit optional documents listed in the checklist?',
    answer:
        'No. Only items tagged Required are mandatory to submit your application. Optional documents are helpful only for special exemptions, fee waivers, or faster verification.',
  ),
  FaqItem(
    id: 'faq_6',
    category: 'Eligibility',
    question: 'How do I check if I am eligible before applying?',
    answer:
        'Open any service in Feeora to review its Eligibility Criteria card, including Who can apply, Age Limit, Income Limit, and the full list of detailed conditions.',
  ),
  FaqItem(
    id: 'faq_7',
    category: 'Tracking',
    question: 'How can I track my submitted government application?',
    answer:
        'Tap Track Application Status on the Home screen and enter your application ID (for example, APP-2026-1042) to view your live stage-by-stage progress timeline.',
  ),
  FaqItem(
    id: 'faq_8',
    category: 'General',
    question: 'Will Feeora remind me before an application deadline?',
    answer:
        'Yes. Check the Important Deadlines section and tap the notification bell for closing-soon alerts, fee due reminders, and status updates.',
  ),
];

List<FaqItem> searchFaqs(
  String query, {
  String category = 'All',
}) {
  final normalized = query.trim().toLowerCase();
  return kFaqItems.where((item) {
    if (category != 'All' && item.category != category) {
      return false;
    }
    if (normalized.isEmpty) {
      return true;
    }
    return item.question.toLowerCase().contains(normalized) ||
        item.answer.toLowerCase().contains(normalized) ||
        item.category.toLowerCase().contains(normalized);
  }).toList();
}
