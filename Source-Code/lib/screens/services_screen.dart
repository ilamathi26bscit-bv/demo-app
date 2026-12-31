import 'package:material_ui/material_ui.dart';

import '../models/application_record.dart';
import '../models/service_category.dart';
import '../theme/app_theme.dart';
import '../widgets/fee_badge.dart';
import '../widgets/feeora_search_bar.dart';
import '../widgets/service_category_card.dart';
import 'category_services_screen.dart';
import 'search_screen.dart';
import 'service_detail_screen.dart';
import 'bookmarks_screen.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final TextEditingController _searchController = TextEditingController();
  GovServiceCategoryId? _selectedCategory;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openCategory(BuildContext context, GovServiceCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoryServicesScreen(category: category),
      ),
    );
  }

  void _openSearch(BuildContext context, String initialQuery) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SearchScreen(initialQuery: initialQuery),
      ),
    );
  }

  void _openService(
    BuildContext context,
    GovServiceCategory category,
    GovServiceItem service,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ServiceDetailScreen(
          category: category,
          service: service,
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

    final isSearching = _query.trim().isNotEmpty;
    final searchResults = isSearching
        ? searchGovServices(_query, categoryFilter: _selectedCategory)
        : const <GovServiceSearchResult>[];
    final matchingApps =
        isSearching ? searchApplications(_query) : const <ApplicationRecord>[];

    final visibleCategories = _selectedCategory == null
        ? kGovServiceCategories
        : kGovServiceCategories
            .where((category) => category.id == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Government Services'),
        actions: [
          IconButton(
            tooltip: 'Saved services',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const BookmarksScreen(),
              ),
            ),
            icon: const Icon(Icons.bookmarks_outlined),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = constraints.maxWidth > 680
              ? (constraints.maxWidth - 640) / 2
              : 20.0;

          return ListView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              18,
              horizontalPadding,
              28,
            ),
            children: [
              FeeoraSearchBar(
                controller: _searchController,
                hintText: 'Search services or applications...',
                onChanged: (value) => setState(() => _query = value),
                onClear: () => setState(() => _query = ''),
              ),
              const SizedBox(height: 16),
              Text(
                'Browse by category',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Explore Education, Certificates, Jobs, and Welfare Schemes in one place.',
                style: TextStyle(
                  fontSize: 12.5,
                  color: subtitleColor,
                ),
              ),
              const SizedBox(height: 14),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _CategoryFilterChip(
                      label: 'All',
                      selected: _selectedCategory == null,
                      onSelected: () =>
                          setState(() => _selectedCategory = null),
                    ),
                    const SizedBox(width: 8),
                    for (final category in kGovServiceCategories) ...[
                      _CategoryFilterChip(
                        label: category.shortLabel,
                        selected: _selectedCategory == category.id,
                        onSelected: () =>
                            setState(() => _selectedCategory = category.id),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 18),
              if (isSearching) ...[
                if (matchingApps.isNotEmpty) ...[
                  Material(
                    color: isDark
                        ? const Color(0xFF1A3354)
                        : FeeoraColors.surfaceTint,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      onTap: () => _openSearch(context, _query),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: borderColor),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.assignment_outlined,
                              size: 20,
                              color: isDark
                                  ? const Color(0xFF93C5FD)
                                  : FeeoraColors.primary,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                '${matchingApps.length} matching application${matchingApps.length == 1 ? '' : 's'} found',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: titleColor,
                                ),
                              ),
                            ),
                            Text(
                              'View',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: isDark
                                    ? const Color(0xFF93C5FD)
                                    : FeeoraColors.primary,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Icon(
                              Icons.chevron_right,
                              size: 17,
                              color: isDark
                                  ? const Color(0xFF93C5FD)
                                  : FeeoraColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                if (searchResults.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: borderColor),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 32,
                          color: isDark
                              ? const Color(0xFF93C5FD)
                              : FeeoraColors.primary,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No matching services found',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: titleColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Try another keyword or clear the search filter.',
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
                  for (final match in searchResults) ...[
                    Material(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(18),
                      child: InkWell(
                        onTap: () => _openService(
                          context,
                          match.category,
                          match.service,
                        ),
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
                                      ? match.category.darkAccentSoftColor
                                      : match.category.accentSoftColor,
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: Icon(
                                  match.service.icon,
                                  size: 22,
                                  color: isDark
                                      ? match.category.darkAccentColor
                                      : match.category.accentColor,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      match.service.title,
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
                                      '${match.category.title} • ${match.service.processingTime}',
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
                              FeeBadge(
                                feeLabel: match.service.feeLabel,
                                caption: 'App. Fee',
                                accentColor: match.category.accentColor,
                                accentSoftColor: match.category.accentSoftColor,
                                darkAccentColor: match.category.darkAccentColor,
                                darkAccentSoftColor:
                                    match.category.darkAccentSoftColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
              ] else
                for (final category in visibleCategories) ...[
                  ServiceCategoryCard(
                    category: category,
                    onTap: () => _openCategory(context, category),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: borderColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Popular in ${category.title}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: subtitleColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        for (final service in category.services.take(2))
                          InkWell(
                            onTap: () => _openCategory(context, category),
                            borderRadius: BorderRadius.circular(10),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                children: [
                                  Icon(
                                    service.icon,
                                    size: 18,
                                    color: isDark
                                        ? category.darkAccentColor
                                        : category.accentColor,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      service.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w600,
                                        color: titleColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  FeeBadge(
                                    feeLabel: service.feeLabel,
                                    accentColor: category.accentColor,
                                    accentSoftColor: category.accentSoftColor,
                                    darkAccentColor: category.darkAccentColor,
                                    darkAccentSoftColor:
                                        category.darkAccentSoftColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                ],
            ],
          );
        },
      ),
    );
  }
}

class _CategoryFilterChip extends StatelessWidget {
  const _CategoryFilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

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
        onTap: onSelected,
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
