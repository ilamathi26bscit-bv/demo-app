import 'package:material_ui/material_ui.dart';

import '../models/application_deadline.dart';
import '../theme/app_theme.dart';
import '../widgets/fee_badge.dart';

class DeadlinesScreen extends StatefulWidget {
  const DeadlinesScreen({super.key});

  @override
  State<DeadlinesScreen> createState() => _DeadlinesScreenState();
}

class _DeadlinesScreenState extends State<DeadlinesScreen> {
  DeadlineUrgency? _selectedUrgency;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? FeeoraColors.surfaceDark : Colors.white;
    final borderColor =
        isDark ? FeeoraColors.cardBorderDark : FeeoraColors.cardBorderLight;
    final titleColor = isDark ? Colors.white : FeeoraColors.navy;
    final subtitleColor =
        isDark ? FeeoraColors.textMutedDark : FeeoraColors.textMutedLight;

    final closingSoonCount = kImportantDeadlines
        .where((d) => d.urgency == DeadlineUrgency.closingSoon)
        .length;

    final filtered = _selectedUrgency == null
        ? kImportantDeadlines
        : kImportantDeadlines
            .where((d) => d.urgency == _selectedUrgency)
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Deadlines & Last Dates')),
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
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      FeeoraColors.primaryBright,
                      FeeoraColors.primaryDark,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0x28FFFFFF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.event_available_outlined,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$closingSoonCount deadlines closing soon',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Never miss a scholarship, fee, or government exam last date.',
                            style: TextStyle(
                              color: Color(0xE0FFFFFF),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _DeadlineFilterChip(
                      label: 'All',
                      selected: _selectedUrgency == null,
                      onTap: () => setState(() => _selectedUrgency = null),
                    ),
                    const SizedBox(width: 8),
                    _DeadlineFilterChip(
                      label: 'Closing Soon',
                      selected:
                          _selectedUrgency == DeadlineUrgency.closingSoon,
                      onTap: () => setState(
                        () => _selectedUrgency = DeadlineUrgency.closingSoon,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _DeadlineFilterChip(
                      label: 'Upcoming',
                      selected: _selectedUrgency == DeadlineUrgency.upcoming,
                      onTap: () => setState(
                        () => _selectedUrgency = DeadlineUrgency.upcoming,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _DeadlineFilterChip(
                      label: 'Open',
                      selected: _selectedUrgency == DeadlineUrgency.open,
                      onTap: () => setState(
                        () => _selectedUrgency = DeadlineUrgency.open,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              for (final item in filtered) ...[
                _DeadlineCard(
                  item: item,
                  cardColor: cardColor,
                  borderColor: borderColor,
                  titleColor: titleColor,
                  subtitleColor: subtitleColor,
                  isDark: isDark,
                ),
                const SizedBox(height: 12),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _DeadlineFilterChip extends StatelessWidget {
  const _DeadlineFilterChip({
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
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: fgColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _DeadlineCard extends StatelessWidget {
  const _DeadlineCard({
    required this.item,
    required this.cardColor,
    required this.borderColor,
    required this.titleColor,
    required this.subtitleColor,
    required this.isDark,
  });

  final ApplicationDeadline item;
  final Color cardColor;
  final Color borderColor;
  final Color titleColor;
  final Color subtitleColor;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final Color badgeBg;
    final Color badgeFg;
    switch (item.urgency) {
      case DeadlineUrgency.closingSoon:
        badgeBg = isDark ? const Color(0xFF3E2912) : FeeoraColors.warningSoft;
        badgeFg = isDark ? const Color(0xFFFCD34D) : FeeoraColors.warning;
      case DeadlineUrgency.upcoming:
        badgeBg = isDark ? const Color(0xFF1A3354) : FeeoraColors.surfaceTint;
        badgeFg = isDark ? const Color(0xFF93C5FD) : FeeoraColors.primary;
      case DeadlineUrgency.open:
        badgeBg = isDark ? const Color(0xFF143526) : FeeoraColors.successSoft;
        badgeFg = isDark ? const Color(0xFF86EFAC) : FeeoraColors.success;
    }

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(item.icon, color: badgeFg, size: 22),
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
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.category,
                      style: TextStyle(fontSize: 11.5, color: subtitleColor),
                    ),
                  ],
                ),
              ),
              FeeBadge(feeLabel: item.feeLabel),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            item.note,
            style: TextStyle(fontSize: 12, height: 1.35, color: subtitleColor),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.event_outlined, size: 15, color: badgeFg),
              const SizedBox(width: 5),
              Text(
                'Last Date: ${item.lastDateLabel}',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: titleColor,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${item.urgencyLabel} • ${item.daysLeftLabel}',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: badgeFg,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
