import 'package:material_ui/material_ui.dart';

import '../models/service_category.dart';
import '../services/bookmark_service.dart';
import '../theme/app_theme.dart';
import '../widgets/fee_badge.dart';
import 'service_detail_screen.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  void _openService(BuildContext context, GovServiceSearchResult match) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ServiceDetailScreen(
          category: match.category,
          service: match.service,
        ),
      ),
    );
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
    final accent = isDark ? const Color(0xFF93C5FD) : FeeoraColors.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Services')),
      body: ValueListenableBuilder<Set<String>>(
        valueListenable: BookmarkService.bookmarkedIds,
        builder: (context, _, __) {
          final saved = BookmarkService.getBookmarkedServices();

          return LayoutBuilder(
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
                            Icons.bookmarks_outlined,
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
                                '${saved.length} Saved Service${saved.length == 1 ? '' : 's'}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 3),
                              const Text(
                                'Quick access to your frequently used government services.',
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
                  const SizedBox(height: 18),
                  if (saved.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: borderColor),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.bookmark_border_rounded,
                            size: 40,
                            color: accent,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'No bookmarked services yet',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w800,
                              color: titleColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tap the bookmark icon on any service detail page to save it here.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: subtitleColor,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    for (final match in saved) ...[
                      _SavedServiceTile(
                        match: match,
                        cardColor: cardColor,
                        borderColor: borderColor,
                        titleColor: titleColor,
                        subtitleColor: subtitleColor,
                        isDark: isDark,
                        onTap: () => _openService(context, match),
                        onRemove: () {
                          BookmarkService.toggle(match.service.id);
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Removed ${match.service.title} from bookmarks.',
                                ),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: FeeoraColors.navy,
                              ),
                            );
                        },
                      ),
                      const SizedBox(height: 10),
                    ],
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _SavedServiceTile extends StatelessWidget {
  const _SavedServiceTile({
    required this.match,
    required this.cardColor,
    required this.borderColor,
    required this.titleColor,
    required this.subtitleColor,
    required this.isDark,
    required this.onTap,
    required this.onRemove,
  });

  final GovServiceSearchResult match;
  final Color cardColor;
  final Color borderColor;
  final Color titleColor;
  final Color subtitleColor;
  final bool isDark;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final category = match.category;
    final service = match.service;
    final accent = isDark ? category.darkAccentColor : category.accentColor;
    final accentBg =
        isDark ? category.darkAccentSoftColor : category.accentSoftColor;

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
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: accentBg,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(service.icon, color: accent, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${category.title} • ${service.processingTime}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11.5, color: subtitleColor),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              FeeBadge(feeLabel: service.feeLabel),
              IconButton(
                tooltip: 'Remove bookmark',
                onPressed: onRemove,
                icon: Icon(Icons.bookmark_rounded, color: accent),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
