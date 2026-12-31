import 'package:material_ui/material_ui.dart';

import '../models/application_deadline.dart';
import '../models/application_record.dart';
import '../models/notification_alert.dart';
import '../theme/app_theme.dart';
import '../widgets/fee_badge.dart';
import 'application_status_screen.dart';
import 'deadlines_screen.dart';
import 'notifications_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? FeeoraColors.surfaceDark : Colors.white;
    final borderColor =
        isDark ? FeeoraColors.cardBorderDark : FeeoraColors.cardBorderLight;
    final titleColor = isDark ? Colors.white : FeeoraColors.navy;
    final subtitleColor =
        isDark ? FeeoraColors.textMutedDark : FeeoraColors.textMutedLight;
    final accent = isDark ? const Color(0xFF93C5FD) : FeeoraColors.primary;
    final accentBg =
        isDark ? const Color(0xFF1A3354) : FeeoraColors.surfaceTint;

    final totalApps = kSampleApplications.length;
    final approvedCount = kSampleApplications
        .where((app) => app.status == ApplicationStatus.approved)
        .length;
    final reviewCount = kSampleApplications
        .where((app) => app.status == ApplicationStatus.underReview)
        .length;
    final pendingCount = kSampleApplications
        .where((app) => app.status == ApplicationStatus.paymentPending)
        .length;
    final closingSoonCount = kImportantDeadlines
        .where((d) => d.urgency == DeadlineUrgency.closingSoon)
        .length;
    final approvalRatio = totalApps == 0 ? 0.0 : approvedCount / totalApps;
    final approvalPercent = (approvalRatio * 100).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Application Dashboard')),
      body: LayoutBuilder(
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
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      FeeoraColors.primaryBright,
                      FeeoraColors.primary,
                      FeeoraColors.primaryDark,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x301565C0),
                      blurRadius: 18,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'APPLICATIONS OVERVIEW',
                          style: TextStyle(
                            color: Color(0xD9FFFFFF),
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.7,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0x28FFFFFF),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '$totalApps Total',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$approvalPercent% Approved',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: approvalRatio,
                        minHeight: 7,
                        backgroundColor: const Color(0x33FFFFFF),
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$approvedCount approved • $reviewCount in review • $pendingCount awaiting fee',
                      style: const TextStyle(
                        color: Color(0xE0FFFFFF),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const ApplicationStatusScreen(),
                          ),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: FeeoraColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 11),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(Icons.track_changes_rounded, size: 18),
                        label: const Text(
                          'Open Live Tracker',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: _MetricTile(
                      icon: Icons.check_circle_outline,
                      value: '$approvedCount',
                      label: 'Approved',
                      accent: isDark
                          ? const Color(0xFF86EFAC)
                          : FeeoraColors.success,
                      accentBg: isDark
                          ? const Color(0xFF143526)
                          : FeeoraColors.successSoft,
                      cardColor: cardColor,
                      borderColor: borderColor,
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _MetricTile(
                      icon: Icons.hourglass_top_rounded,
                      value: '$reviewCount',
                      label: 'Under Review',
                      accent: accent,
                      accentBg: accentBg,
                      cardColor: cardColor,
                      borderColor: borderColor,
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _MetricTile(
                      icon: Icons.pending_actions_outlined,
                      value: '$pendingCount',
                      label: 'Pending Fee',
                      accent: isDark
                          ? const Color(0xFFFCD34D)
                          : FeeoraColors.warning,
                      accentBg: isDark
                          ? const Color(0xFF3E2912)
                          : FeeoraColors.warningSoft,
                      cardColor: cardColor,
                      borderColor: borderColor,
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _MetricTile(
                      icon: Icons.event_busy_outlined,
                      value: '$closingSoonCount',
                      label: 'Closing Soon',
                      accent: isDark
                          ? const Color(0xFFFCD34D)
                          : FeeoraColors.warning,
                      accentBg: isDark
                          ? const Color(0xFF3E2912)
                          : FeeoraColors.warningSoft,
                      cardColor: cardColor,
                      borderColor: borderColor,
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _DashboardHeader(
                title: 'Application Details',
                actionLabel: 'Track all',
                titleColor: titleColor,
                accent: accent,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ApplicationStatusScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              for (final app in kSampleApplications) ...[
                _DashboardApplicationCard(
                  record: app,
                  cardColor: cardColor,
                  borderColor: borderColor,
                  titleColor: titleColor,
                  subtitleColor: subtitleColor,
                  isDark: isDark,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ApplicationStatusScreen(
                        initialApplicationId: app.id,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 14),
              _DashboardHeader(
                title: 'Latest Updates',
                actionLabel: 'All alerts',
                titleColor: titleColor,
                accent: accent,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const NotificationsScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              for (final alert in kInitialAlerts.take(3)) ...[
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: accentBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(alert.icon, color: accent, size: 19),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              alert.title,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: titleColor,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              alert.message,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: subtitleColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${alert.categoryLabel} • ${alert.timeLabel}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: accent,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 14),
              _DashboardHeader(
                title: 'Upcoming Deadlines',
                actionLabel: 'View dates',
                titleColor: titleColor,
                accent: accent,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const DeadlinesScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              for (final dl in kImportantDeadlines.take(2)) ...[
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    children: [
                      Icon(dl.icon, color: accent, size: 22),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dl.title,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: titleColor,
                              ),
                            ),
                            Text(
                              'Last Date: ${dl.lastDateLabel} • ${dl.daysLeftLabel}',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: subtitleColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      FeeBadge(feeLabel: dl.feeLabel),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.icon,
    required this.value,
    required this.label,
    required this.accent,
    required this.accentBg,
    required this.cardColor,
    required this.borderColor,
    required this.titleColor,
    required this.subtitleColor,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color accent;
  final Color accentBg;
  final Color cardColor;
  final Color borderColor;
  final Color titleColor;
  final Color subtitleColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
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
            child: Icon(icon, color: accent, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: titleColor,
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11.5, color: subtitleColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({
    required this.title,
    required this.actionLabel,
    required this.titleColor,
    required this.accent,
    required this.onTap,
  });

  final String title;
  final String actionLabel;
  final Color titleColor;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: titleColor,
          ),
        ),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: accent,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            actionLabel,
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

class _DashboardApplicationCard extends StatelessWidget {
  const _DashboardApplicationCard({
    required this.record,
    required this.cardColor,
    required this.borderColor,
    required this.titleColor,
    required this.subtitleColor,
    required this.isDark,
    required this.onTap,
  });

  final ApplicationRecord record;
  final Color cardColor;
  final Color borderColor;
  final Color titleColor;
  final Color subtitleColor;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color badgeBg;
    final Color badgeFg;
    switch (record.status) {
      case ApplicationStatus.approved:
        badgeBg = isDark ? const Color(0xFF143526) : FeeoraColors.successSoft;
        badgeFg = isDark ? const Color(0xFF86EFAC) : FeeoraColors.success;
      case ApplicationStatus.underReview:
        badgeBg = isDark ? const Color(0xFF1A3354) : FeeoraColors.surfaceTint;
        badgeFg = isDark ? const Color(0xFF93C5FD) : FeeoraColors.primary;
      case ApplicationStatus.paymentPending:
        badgeBg = isDark ? const Color(0xFF3E2912) : FeeoraColors.warningSoft;
        badgeFg = isDark ? const Color(0xFFFCD34D) : FeeoraColors.warning;
    }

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          record.title,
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
                          '${record.id} • ${record.categoryLabel} • Fee: ${record.feeLabel}',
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
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      record.statusLabel,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: badgeFg,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                record.remarks,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, color: subtitleColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
