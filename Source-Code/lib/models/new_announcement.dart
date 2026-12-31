import 'package:material_ui/material_ui.dart';

enum AnnouncementType {
  scheme,
  service,
}

class GovAnnouncement {
  const GovAnnouncement({
    required this.id,
    required this.title,
    required this.department,
    required this.type,
    required this.announcedDate,
    required this.summary,
    required this.feeLabel,
    required this.deadline,
    required this.icon,
  });

  final String id;
  final String title;
  final String department;
  final AnnouncementType type;
  final String announcedDate;
  final String summary;
  final String feeLabel;
  final String deadline;
  final IconData icon;

  String get typeLabel =>
      type == AnnouncementType.scheme ? 'New Scheme' : 'New Service';
}

const List<GovAnnouncement> kNewAnnouncements = [
  GovAnnouncement(
    id: 'ann_digital_scholarship',
    title: 'Digital Merit Grant 2027',
    department: 'Department of Higher Education',
    type: AnnouncementType.scheme,
    announcedDate: '28 Dec 2026',
    summary: 'Laptop and internet study stipend for first-generation undergraduate students.',
    feeLabel: 'Free',
    deadline: '28 Feb 2027',
    icon: Icons.laptop_mac_outlined,
  ),
  GovAnnouncement(
    id: 'ann_express_cert',
    title: 'Same-Day e-Certificate Desk',
    department: 'Revenue & e-Governance Dept.',
    type: AnnouncementType.service,
    announcedDate: '24 Dec 2026',
    summary: 'Fast-track Aadhaar e-KYC renewal for income and nativity certificates online.',
    feeLabel: '₹120',
    deadline: 'Now Live',
    icon: Icons.bolt_outlined,
  ),
  GovAnnouncement(
    id: 'ann_green_skills',
    title: 'Solar & EV Apprenticeship Drive',
    department: 'Skill Development Mission',
    type: AnnouncementType.scheme,
    announcedDate: '20 Dec 2026',
    summary: 'Paid 6-month hands-on training in renewable energy and electric vehicle service.',
    feeLabel: 'Free',
    deadline: '15 Feb 2027',
    icon: Icons.electric_bolt_outlined,
  ),
  GovAnnouncement(
    id: 'ann_qr_health',
    title: 'Unified Family QR Health Pass',
    department: 'Health & Family Welfare',
    type: AnnouncementType.service,
    announcedDate: '16 Dec 2026',
    summary: 'Instant digital health card download linked to Aadhaar and ration smart card.',
    feeLabel: 'Free',
    deadline: 'Now Live',
    icon: Icons.qr_code_2_outlined,
  ),
  GovAnnouncement(
    id: 'ann_women_enterprise',
    title: 'Micro-Enterprise Seed Support',
    department: 'Social Welfare & MSME Dept.',
    type: AnnouncementType.scheme,
    announcedDate: '12 Dec 2026',
    summary: 'Low-interest starter assistance and mentorship for first-time small businesses.',
    feeLabel: 'Free',
    deadline: '31 Mar 2027',
    icon: Icons.storefront_outlined,
  ),
];
