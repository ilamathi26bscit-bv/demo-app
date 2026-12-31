import 'package:material_ui/material_ui.dart';

import '../models/new_announcement.dart';
import '../theme/app_theme.dart';
import '../widgets/fee_badge.dart';

class NewAnnouncementsScreen extends StatefulWidget {
  const NewAnnouncementsScreen({super.key});

  @override
  State<NewAnnouncementsScreen> createState() => _NewAnnouncementsScreenState();
}

class _NewAnnouncementsScreenState extends State<NewAnnouncementsScreen> {
  AnnouncementType? _selectedType;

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

    final items = _selectedType == null
        ? kNewAnnouncements
        : kNewAnnouncements
            .where((item) => item.type == _selectedType)
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Newly Announced')),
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
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      FeeoraColors.primaryBright,
                      FeeoraColors.primaryDark,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: const Color(0x28FFFFFF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.new_releases_outlined,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Latest Government Launches',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Stay updated on recently announced public schemes and fast-track services.',
                            style: TextStyle(
                              color: Color(0xE0FFFFFF),
                              fontSize: 12,
                              height: 1.3,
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
                    _AnnouncementFilterChip(
                      label: 'All (${kNewAnnouncements.length})',
                      selected: _selectedType == null,
                      onTap: () => setState(() => _selectedType = null),
                    ),
                    const SizedBox(width: 8),
                    _AnnouncementFilterChip(
                      label: 'New Schemes',
                      selected: _selectedType == AnnouncementType.scheme,
                      onTap: () => setState(
                        () => _selectedType = AnnouncementType.scheme,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _AnnouncementFilterChip(
                      label: 'New Services',
                      selected: _selectedType == AnnouncementType.service,
                      onTap: () => setState(
                        () => _selectedType = AnnouncementType.service,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              for (final item in items) ...[
                Container(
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: accentBg,
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: Icon(item.icon, color: accent, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 7,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? const Color(0xFF143526)
                                            : FeeoraColors.successSoft,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        'NEW',
                                        style: TextStyle(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w800,
                                          color: isDark
                                              ? const Color(0xFF86EFAC)
                                              : FeeoraColors.success,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      item.typeLabel,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: accent,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.title,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: titleColor,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item.department,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: subtitleColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          FeeBadge(feeLabel: item.feeLabel),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item.summary,
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.4,
                          color: subtitleColor,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(
                            Icons.campaign_outlined,
                            size: 14,
                            color: subtitleColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Announced ${item.announcedDate}',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: subtitleColor,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            item.deadline,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: accent,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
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

class _AnnouncementFilterChip extends StatelessWidget {
  const _AnnouncementFilterChip({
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
