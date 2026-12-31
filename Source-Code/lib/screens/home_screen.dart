import 'package:material_ui/material_ui.dart';

import '../models/application_deadline.dart';
import '../models/government_scheme.dart';
import '../models/new_announcement.dart';
import '../models/service_category.dart';
import '../theme/app_theme.dart';
import '../widgets/fee_list_tile.dart';
import '../widgets/feeora_logo.dart';
import '../widgets/feeora_search_bar.dart';
import '../widgets/home_hero_card.dart';
import '../widgets/quick_action_tile.dart';
import '../widgets/service_category_card.dart';
import 'application_status_screen.dart';
import 'bookmarks_screen.dart';
import 'category_services_screen.dart';
import 'dashboard_screen.dart';
import 'deadlines_screen.dart';
import 'document_checklist_screen.dart';
import 'faq_screen.dart';
import 'help_support_screen.dart';
import 'new_announcements_screen.dart';
import 'notifications_screen.dart';
import 'scheme_detail_screen.dart';
import 'schemes_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenFees,
    required this.onOpenHistory,
    required this.onOpenProfile,
    this.onOpenServices,
  });

  final VoidCallback onOpenFees;
  final VoidCallback onOpenHistory;
  final VoidCallback onOpenProfile;
  final VoidCallback? onOpenServices;

  void _openCategory(BuildContext context, GovServiceCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoryServicesScreen(category: category),
      ),
    );
  }

  void _openSearch(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const SearchScreen(),
      ),
    );
  }

  void _openNotifications(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  void _openSchemes(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const SchemesScreen(),
      ),
    );
  }

  void _openSchemeDetail(BuildContext context, GovernmentScheme scheme) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SchemeDetailScreen(scheme: scheme),
      ),
    );
  }

  void _openStatusTracker(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const ApplicationStatusScreen(),
      ),
    );
  }

  void _openDeadlines(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const DeadlinesScreen(),
      ),
    );
  }

  void _openFaq(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const FaqScreen(),
      ),
    );
  }

  void _openHelpSupport(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const HelpSupportScreen(),
      ),
    );
  }

  void _openDashboard(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const DashboardScreen(),
      ),
    );
  }

  void _openDocumentChecklist(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const DocumentChecklistScreen(),
      ),
    );
  }

  void _openAnnouncements(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const NewAnnouncementsScreen(),
      ),
    );
  }

  void _openBookmarks(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const BookmarksScreen(),
      ),
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$feature is coming in an upcoming update.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: FeeoraColors.navy,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : FeeoraColors.navy;
    final subtitleColor =
        isDark ? FeeoraColors.textMutedDark : FeeoraColors.textMutedLight;
    final cardColor = isDark ? FeeoraColors.surfaceDark : Colors.white;
    final borderColor =
        isDark ? FeeoraColors.cardBorderDark : FeeoraColors.cardBorderLight;

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = constraints.maxWidth > 680
              ? (constraints.maxWidth - 640) / 2
              : 20.0;

          return ListView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              16,
              horizontalPadding,
              28,
            ),
            children: [
              Row(
                children: [
                  const FeeoraLogo(size: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Feeora',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                            color: titleColor,
                          ),
                        ),
                        Text(
                          'Smart fee management',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: subtitleColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _HeaderIconButton(
                    icon: Icons.notifications_outlined,
                    tooltip: 'Notifications',
                    showBadge: true,
                    onTap: () => _openNotifications(context),
                  ),
                  const SizedBox(width: 8),
                  Tooltip(
                    message: 'Profile',
                    child: InkWell(
                      onTap: onOpenProfile,
                      borderRadius: BorderRadius.circular(22),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF1A3354)
                              : FeeoraColors.surfaceTint,
                          shape: BoxShape.circle,
                          border: Border.all(color: borderColor),
                        ),
                        child: Icon(
                          Icons.person_outline,
                          size: 22,
                          color: isDark
                              ? const Color(0xFF93C5FD)
                              : FeeoraColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF1A3354)
                            : FeeoraColors.surfaceTint,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.waving_hand_outlined,
                        size: 18,
                        color: isDark
                            ? const Color(0xFF93C5FD)
                            : FeeoraColors.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Welcome back! Stay on top of upcoming dues and receipts.',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: subtitleColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              FeeoraSearchBar(
                readOnly: true,
                hintText: 'Search government services or applications...',
                onTap: () => _openSearch(context),
              ),
              const SizedBox(height: 18),
              HomeHeroCard(
                pendingAmount: '₹18,500',
                paidAmount: '₹39,500',
                totalAmount: '₹58,000',
                nextDueDate: '15 Jan 2027',
                progress: 0.68,
                onPayNow: onOpenFees,
                onViewReceipts: onOpenHistory,
              ),
              const SizedBox(height: 24),
              Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: QuickActionTile(
                      icon: Icons.account_balance_wallet_outlined,
                      label: 'Pay Fees',
                      onTap: onOpenFees,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: QuickActionTile(
                      icon: Icons.bookmarks_outlined,
                      label: 'Saved',
                      onTap: () => _openBookmarks(context),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: QuickActionTile(
                      icon: Icons.receipt_long_outlined,
                      label: 'Receipts',
                      onTap: onOpenHistory,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: QuickActionTile(
                      icon: Icons.support_agent,
                      label: 'Support',
                      onTap: () => _openFaq(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Material(
                color: isDark
                    ? const Color(0xFF152A47)
                    : FeeoraColors.surfaceTint,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  onTap: () => _openStatusTracker(context),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 13,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isDark
                            ? FeeoraColors.cardBorderDark
                            : const Color(0xFFCBDDF7),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1F3C66)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.track_changes_rounded,
                            color: isDark
                                ? const Color(0xFF93C5FD)
                                : FeeoraColors.primary,
                            size: 21,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Track Application Status',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: titleColor,
                                ),
                              ),
                              Text(
                                'Check live progress with your application ID',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: subtitleColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right,
                          color: isDark
                              ? const Color(0xFF93C5FD)
                              : FeeoraColors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Material(
                color: cardColor,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  onTap: () => _openDashboard(context),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 13,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: borderColor),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1A3354)
                                : FeeoraColors.surfaceTint,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.dashboard_outlined,
                            color: isDark
                                ? const Color(0xFF93C5FD)
                                : FeeoraColors.primary,
                            size: 21,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Application Dashboard',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: titleColor,
                                ),
                              ),
                              Text(
                                'View status metrics, details, and latest updates',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: subtitleColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right,
                          color: subtitleColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Material(
                color: cardColor,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  onTap: () => _openDocumentChecklist(context),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 13,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: borderColor),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1A3354)
                                : FeeoraColors.surfaceTint,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.checklist_rounded,
                            color: isDark
                                ? const Color(0xFF93C5FD)
                                : FeeoraColors.primary,
                            size: 21,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Document Checklist',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: titleColor,
                                ),
                              ),
                              Text(
                                'Prepare required documents before applying',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: subtitleColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right,
                          color: subtitleColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: _SummaryMiniCard(
                      icon: Icons.schedule,
                      value: '2 Pending',
                      label: 'Active invoices',
                      accentColor: isDark
                          ? const Color(0xFFFCD34D)
                          : FeeoraColors.warning,
                      accentBg: isDark
                          ? const Color(0xFF3E2912)
                          : FeeoraColors.warningSoft,
                      cardColor: cardColor,
                      borderColor: borderColor,
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                      onTap: onOpenFees,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SummaryMiniCard(
                      icon: Icons.check_circle,
                      value: '4 Receipts',
                      label: 'Paid this year',
                      accentColor: isDark
                          ? const Color(0xFF86EFAC)
                          : FeeoraColors.success,
                      accentBg: isDark
                          ? const Color(0xFF143526)
                          : FeeoraColors.successSoft,
                      cardColor: cardColor,
                      borderColor: borderColor,
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                      onTap: onOpenHistory,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _SectionHeader(
                title: 'Government Services',
                actionLabel: 'View all',
                onAction: onOpenServices ??
                    () => _openCategory(context, kGovServiceCategories.first),
                titleColor: titleColor,
                isDark: isDark,
              ),
              const SizedBox(height: 12),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: ServiceCategoryCard(
                        category: kGovServiceCategories[0],
                        compact: true,
                        onTap: () =>
                            _openCategory(context, kGovServiceCategories[0]),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ServiceCategoryCard(
                        category: kGovServiceCategories[1],
                        compact: true,
                        onTap: () =>
                            _openCategory(context, kGovServiceCategories[1]),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: ServiceCategoryCard(
                        category: kGovServiceCategories[2],
                        compact: true,
                        onTap: () =>
                            _openCategory(context, kGovServiceCategories[2]),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ServiceCategoryCard(
                        category: kGovServiceCategories[3],
                        compact: true,
                        onTap: () =>
                            _openCategory(context, kGovServiceCategories[3]),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _SectionHeader(
                title: 'Important Deadlines',
                actionLabel: 'See all',
                onAction: () => _openDeadlines(context),
                titleColor: titleColor,
                isDark: isDark,
              ),
              const SizedBox(height: 12),
              for (final dl in kImportantDeadlines.take(2)) ...[
                Material(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(18),
                  child: InkWell(
                    onTap: () => _openDeadlines(context),
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: borderColor),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF3E2912)
                                  : FeeoraColors.warningSoft,
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: Icon(
                              dl.icon,
                              size: 22,
                              color: isDark
                                  ? const Color(0xFFFCD34D)
                                  : FeeoraColors.warning,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  dl.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: titleColor,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Last Date: ${dl.lastDateLabel} • ${dl.daysLeftLabel}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: subtitleColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF3E2912)
                                  : FeeoraColors.warningSoft,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              dl.urgencyLabel,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: isDark
                                    ? const Color(0xFFFCD34D)
                                    : FeeoraColors.warning,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 14),
              _SectionHeader(
                title: 'Newly Announced',
                actionLabel: 'See all',
                onAction: () => _openAnnouncements(context),
                titleColor: titleColor,
                isDark: isDark,
              ),
              const SizedBox(height: 12),
              for (final item in kNewAnnouncements.take(2)) ...[
                Material(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(18),
                  child: InkWell(
                    onTap: () => _openAnnouncements(context),
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: borderColor),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF1A3354)
                                  : FeeoraColors.surfaceTint,
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: Icon(
                              item.icon,
                              size: 22,
                              color: isDark
                                  ? const Color(0xFF93C5FD)
                                  : FeeoraColors.primary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: titleColor,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${item.typeLabel} • ${item.announcedDate}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: subtitleColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF143526)
                                  : FeeoraColors.successSoft,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'NEW',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: isDark
                                    ? const Color(0xFF86EFAC)
                                    : FeeoraColors.success,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 14),
              _SectionHeader(
                title: 'Government Schemes',
                actionLabel: 'Explore',
                onAction: () => _openSchemes(context),
                titleColor: titleColor,
                isDark: isDark,
              ),
              const SizedBox(height: 12),
              for (final scheme in kGovernmentSchemes.take(2)) ...[
                Material(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(18),
                  child: InkWell(
                    onTap: () => _openSchemeDetail(context, scheme),
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: borderColor),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF1A3354)
                                  : FeeoraColors.surfaceTint,
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: Icon(
                              scheme.icon,
                              size: 22,
                              color: isDark
                                  ? const Color(0xFF93C5FD)
                                  : FeeoraColors.primary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  scheme.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: titleColor,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${scheme.benefitSummary} • Last date: ${scheme.deadline}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: subtitleColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.chevron_right, color: subtitleColor, size: 19),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 14),
              _SectionHeader(
                title: 'Upcoming Fees',
            actionLabel: 'See all',
            onAction: onOpenFees,
            titleColor: titleColor,
            isDark: isDark,
          ),
          const SizedBox(height: 12),
          FeeListTile(
            icon: Icons.school_outlined,
            title: 'Tuition Fee — Term 2',
            subtitle: 'Due 15 Jan 2027',
            amount: '₹14,000',
            statusLabel: 'Due Soon',
            isPaid: false,
            isUrgent: true,
            onTap: onOpenFees,
          ),
          const SizedBox(height: 10),
          FeeListTile(
            icon: Icons.directions_bus_outlined,
            title: 'Bus & Transport Fee',
            subtitle: 'Due 25 Jan 2027',
            amount: '₹4,500',
            statusLabel: 'Upcoming',
            isPaid: false,
            onTap: onOpenFees,
          ),
          const SizedBox(height: 24),
          _SectionHeader(
            title: 'Recent Payments',
            actionLabel: 'History',
            onAction: onOpenHistory,
            titleColor: titleColor,
            isDark: isDark,
          ),
          const SizedBox(height: 12),
          FeeListTile(
            icon: Icons.menu_book_outlined,
            title: 'Tuition Fee — Term 1',
            subtitle: 'Paid 12 Oct 2026',
            amount: '₹28,000',
            statusLabel: 'Paid',
            isPaid: true,
            onTap: onOpenHistory,
          ),
          const SizedBox(height: 10),
          FeeListTile(
            icon: Icons.science_outlined,
            title: 'Library & Lab Fee',
            subtitle: 'Paid 05 Nov 2026',
            amount: '₹6,500',
            statusLabel: 'Paid',
            isPaid: true,
            onTap: onOpenHistory,
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF152A47)
                  : FeeoraColors.surfaceTint,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isDark
                    ? FeeoraColors.cardBorderDark
                    : const Color(0xFFCBDDF7),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1F3C66) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.verified_user_outlined,
                    color: isDark
                        ? const Color(0xFF93C5FD)
                        : FeeoraColors.primary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Clear & Organized Records',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: titleColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Track pending dues, payment dates, and receipts effortlessly in one place.',
                        style: TextStyle(
                          fontSize: 12,
                          color: subtitleColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
              const SizedBox(height: 12),
              Material(
                color: cardColor,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  onTap: () => _openHelpSupport(context),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: borderColor),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1A3354)
                                : FeeoraColors.surfaceTint,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.support_agent_rounded,
                            color: isDark
                                ? const Color(0xFF93C5FD)
                                : FeeoraColors.primary,
                            size: 21,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Need Assistance?',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: titleColor,
                                ),
                              ),
                              Text(
                                'Open Help & Support to reach our help desk or send a query.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: subtitleColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.chevron_right, color: subtitleColor),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.showBadge = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? FeeoraColors.surfaceDark : Colors.white;
    final borderColor =
        isDark ? FeeoraColors.cardBorderDark : FeeoraColors.cardBorderLight;

    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
            border: Border.all(color: borderColor),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                icon,
                size: 21,
                color: isDark ? Colors.white : FeeoraColors.navy,
              ),
              if (showBadge)
                Positioned(
                  top: 10,
                  right: 11,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: FeeoraColors.primaryBright,
                      shape: BoxShape.circle,
                      border: Border.all(color: bgColor, width: 1.5),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryMiniCard extends StatelessWidget {
  const _SummaryMiniCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.accentColor,
    required this.accentBg,
    required this.cardColor,
    required this.borderColor,
    required this.titleColor,
    required this.subtitleColor,
    this.onTap,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color accentColor;
  final Color accentBg;
  final Color cardColor;
  final Color borderColor;
  final Color titleColor;
  final Color subtitleColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: accentBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accentColor, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: titleColor,
                      ),
                    ),
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
    required this.titleColor,
    required this.isDark,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;
  final Color titleColor;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final linkColor =
        isDark ? const Color(0xFF93C5FD) : FeeoraColors.primary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16.5,
            fontWeight: FontWeight.w800,
            color: titleColor,
          ),
        ),
        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(
            foregroundColor: linkColor,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                actionLabel,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 2),
              const Icon(Icons.chevron_right, size: 17),
            ],
          ),
        ),
      ],
    );
  }
}
