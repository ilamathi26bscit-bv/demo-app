import 'package:material_ui/material_ui.dart';

import '../models/service_category.dart';
import '../theme/app_theme.dart';
import '../widgets/service_category_card.dart';
import 'category_services_screen.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  GovServiceCategoryId? _selectedCategory;

  void _openCategory(BuildContext context, GovServiceCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoryServicesScreen(category: category),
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

    final visibleCategories = _selectedCategory == null
        ? kGovServiceCategories
        : kGovServiceCategories
            .where((category) => category.id == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Government Services')),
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
                                Text(
                                  service.feeLabel,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? category.darkAccentColor
                                        : category.accentColor,
                                  ),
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
