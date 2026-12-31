import 'package:material_ui/material_ui.dart';

import '../models/application_record.dart';
import '../theme/app_theme.dart';
import '../widgets/feeora_search_bar.dart';

class ApplicationStatusScreen extends StatefulWidget {
  const ApplicationStatusScreen({
    super.key,
    this.initialApplicationId = '',
  });

  final String initialApplicationId;

  @override
  State<ApplicationStatusScreen> createState() =>
      _ApplicationStatusScreenState();
}

class _ApplicationStatusScreenState extends State<ApplicationStatusScreen> {
  late final TextEditingController _controller;
  String _query = '';
  ApplicationStatus? _filterStatus;

  @override
  void initState() {
    super.initState();
    _query = widget.initialApplicationId;
    _controller = TextEditingController(text: widget.initialApplicationId);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? FeeoraColors.surfaceDark : Colors.white;
    final borderColor =
        isDark ? FeeoraColors.cardBorderDark : FeeoraColors.cardBorderLight;
    final titleColor = isDark ? Colors.white : FeeoraColors.navy;
    final subtitleColor =
        isDark ? FeeoraColors.textMutedDark : FeeoraColors.textMutedLight;

    final matches = searchApplications(_query).where((record) {
      if (_filterStatus != null && record.status != _filterStatus) {
        return false;
      }
      return true;
    }).toList();

    final approvedCount = kSampleApplications
        .where((r) => r.status == ApplicationStatus.approved)
        .length;
    final reviewCount = kSampleApplications
        .where((r) => r.status == ApplicationStatus.underReview)
        .length;
    final pendingCount = kSampleApplications
        .where((r) => r.status == ApplicationStatus.paymentPending)
        .length;

    return Scaffold(
      appBar: AppBar(title: const Text('Track Application Status')),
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
              FeeoraSearchBar(
                controller: _controller,
                hintText: 'Enter application ID (e.g. APP-2026-1042)',
                onChanged: (value) => setState(() => _query = value),
                onClear: () => setState(() => _query = ''),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _StatusCountCard(
                      label: 'Approved',
                      count: '$approvedCount',
                      color: isDark
                          ? const Color(0xFF86EFAC)
                          : FeeoraColors.success,
                      bg: isDark
                          ? const Color(0xFF143526)
                          : FeeoraColors.successSoft,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatusCountCard(
                      label: 'In Review',
                      count: '$reviewCount',
                      color: isDark
                          ? const Color(0xFF93C5FD)
                          : FeeoraColors.primary,
                      bg: isDark
                          ? const Color(0xFF1A3354)
                          : FeeoraColors.surfaceTint,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatusCountCard(
                      label: 'Pending',
                      count: '$pendingCount',
                      color: isDark
                          ? const Color(0xFFFCD34D)
                          : FeeoraColors.warning,
                      bg: isDark
                          ? const Color(0xFF3E2912)
                          : FeeoraColors.warningSoft,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _StatusFilterPill(
                      label: 'All',
                      selected: _filterStatus == null,
                      onTap: () => setState(() => _filterStatus = null),
                    ),
                    const SizedBox(width: 8),
                    _StatusFilterPill(
                      label: 'Approved',
                      selected: _filterStatus == ApplicationStatus.approved,
                      onTap: () => setState(
                        () => _filterStatus = ApplicationStatus.approved,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _StatusFilterPill(
                      label: 'Under Review',
                      selected: _filterStatus == ApplicationStatus.underReview,
                      onTap: () => setState(
                        () => _filterStatus = ApplicationStatus.underReview,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _StatusFilterPill(
                      label: 'Payment Pending',
                      selected:
                          _filterStatus == ApplicationStatus.paymentPending,
                      onTap: () => setState(
                        () => _filterStatus = ApplicationStatus.paymentPending,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              if (matches.isEmpty)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: borderColor),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.manage_search_rounded,
                        size: 36,
                        color: isDark
                            ? const Color(0xFF93C5FD)
                            : FeeoraColors.primary,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'No applications found',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: titleColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Double-check your application ID or clear the filter.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12.5, color: subtitleColor),
                      ),
                    ],
                  ),
                )
              else
                for (final record in matches) ...[
                  _ApplicationTrackingCard(
                    record: record,
                    cardColor: cardColor,
                    borderColor: borderColor,
                    titleColor: titleColor,
                    subtitleColor: subtitleColor,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 14),
                ],
            ],
          );
        },
      ),
    );
  }
}

class _StatusCountCard extends StatelessWidget {
  const _StatusCountCard({
    required this.label,
    required this.count,
    required this.color,
    required this.bg,
  });

  final String label;
  final String count;
  final Color color;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            count,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusFilterPill extends StatelessWidget {
  const _StatusFilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = selected
        ? FeeoraColors.primary
        : (isDark ? FeeoraColors.surfaceDark : Colors.white);
    final fgColor =
        selected ? Colors.white : (isDark ? Colors.white : FeeoraColors.navy);
    final borderColor = selected
        ? FeeoraColors.primary
        : (isDark ? FeeoraColors.cardBorderDark : FeeoraColors.cardBorderLight);

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: borderColor),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: fgColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _ApplicationTrackingCard extends StatelessWidget {
  const _ApplicationTrackingCard({
    required this.record,
    required this.cardColor,
    required this.borderColor,
    required this.titleColor,
    required this.subtitleColor,
    required this.isDark,
  });

  final ApplicationRecord record;
  final Color cardColor;
  final Color borderColor;
  final Color titleColor;
  final Color subtitleColor;
  final bool isDark;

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

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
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
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${record.id} • ${record.categoryLabel} • Updated ${record.lastUpdated}',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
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
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: isDark
                  ? FeeoraColors.scaffoldDark
                  : FeeoraColors.scaffoldLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              record.remarks,
              style: TextStyle(
                fontSize: 12,
                height: 1.35,
                color: titleColor,
              ),
            ),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < record.trackingSteps.length; i++)
            _TrackingTimelineItem(
              step: record.trackingSteps[i],
              isLast: i == record.trackingSteps.length - 1,
              isDark: isDark,
              titleColor: titleColor,
              subtitleColor: subtitleColor,
              borderColor: borderColor,
            ),
        ],
      ),
    );
  }
}

class _TrackingTimelineItem extends StatelessWidget {
  const _TrackingTimelineItem({
    required this.step,
    required this.isLast,
    required this.isDark,
    required this.titleColor,
    required this.subtitleColor,
    required this.borderColor,
  });

  final ApplicationTrackingStep step;
  final bool isLast;
  final bool isDark;
  final Color titleColor;
  final Color subtitleColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final Color dotColor;
    final IconData icon;
    if (step.completed) {
      dotColor = isDark ? const Color(0xFF4ADE80) : FeeoraColors.success;
      icon = Icons.check_circle_rounded;
    } else if (step.isCurrent) {
      dotColor = isDark ? const Color(0xFF60A5FA) : FeeoraColors.primary;
      icon = Icons.radio_button_checked_rounded;
    } else {
      dotColor = subtitleColor.withValues(alpha: 0.45);
      icon = Icons.radio_button_unchecked_rounded;
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Icon(icon, size: 18, color: dotColor),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      color: step.completed ? dotColor : borderColor,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      step.label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: (step.completed || step.isCurrent)
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: (step.completed || step.isCurrent)
                            ? titleColor
                            : subtitleColor,
                      ),
                    ),
                  ),
                  Text(
                    step.dateLabel,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: step.isCurrent ? dotColor : subtitleColor,
                      fontWeight:
                          step.isCurrent ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
