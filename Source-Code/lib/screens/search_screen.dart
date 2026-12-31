import 'package:material_ui/material_ui.dart';

import '../models/application_record.dart';
import '../models/service_category.dart';
import '../theme/app_theme.dart';
import '../widgets/feeora_search_bar.dart';
import 'category_services_screen.dart';

enum _SearchScope { all, services, applications }

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    this.initialQuery = '',
  });

  final String initialQuery;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const List<String> _quickSuggestions = [
    'Scholarship',
    'Income',
    'Exam',
    'Pension',
    'APP-2026',
  ];

  late final TextEditingController _controller;
  String _query = '';
  _SearchScope _scope = _SearchScope.all;

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery;
    _controller = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applySuggestion(String value) {
    _controller.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
    setState(() => _query = value);
  }

  void _clearSearch() {
    _controller.clear();
    setState(() => _query = '');
  }

  void _openCategory(BuildContext context, GovServiceCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoryServicesScreen(category: category),
      ),
    );
  }

  void _showApplicationNotice(BuildContext context, ApplicationRecord app) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${app.id} (${app.statusLabel}) — tracking view coming soon.'),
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

    final serviceResults = _scope == _SearchScope.applications
        ? const <GovServiceSearchResult>[]
        : searchGovServices(_query);
    final applicationResults = _scope == _SearchScope.services
        ? const <ApplicationRecord>[]
        : searchApplications(_query);
    final totalCount = serviceResults.length + applicationResults.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Search Feeora')),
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
                autofocus: true,
                hintText: 'Search services, IDs, or applications...',
                onChanged: (value) => setState(() => _query = value),
                onClear: () => setState(() => _query = ''),
              ),
              const SizedBox(height: 14),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _ScopeChip(
                      label: 'All',
                      selected: _scope == _SearchScope.all,
                      onTap: () => setState(() => _scope = _SearchScope.all),
                    ),
                    const SizedBox(width: 8),
                    _ScopeChip(
                      label: 'Services',
                      selected: _scope == _SearchScope.services,
                      onTap: () =>
                          setState(() => _scope = _SearchScope.services),
                    ),
                    const SizedBox(width: 8),
                    _ScopeChip(
                      label: 'Applications',
                      selected: _scope == _SearchScope.applications,
                      onTap: () =>
                          setState(() => _scope = _SearchScope.applications),
                    ),
                  ],
                ),
              ),
              if (_query.trim().isEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  'Popular searches',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: subtitleColor,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final suggestion in _quickSuggestions)
                      ActionChip(
                        label: Text(suggestion),
                        backgroundColor: isDark
                            ? const Color(0xFF1A3354)
                            : FeeoraColors.surfaceTint,
                        side: BorderSide(color: borderColor),
                        labelStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? const Color(0xFF93C5FD)
                              : FeeoraColors.primary,
                        ),
                        onPressed: () => _applySuggestion(suggestion),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 20),
              if (totalCount == 0)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: borderColor),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF1A3354)
                              : FeeoraColors.surfaceTint,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.search_off_rounded,
                          size: 28,
                          color: isDark
                              ? const Color(0xFF93C5FD)
                              : FeeoraColors.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No matches found',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: titleColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Try a service name like Scholarship, Income, or an application ID such as APP-2026.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: subtitleColor,
                        ),
                      ),
                      const SizedBox(height: 14),
                      FilledButton(
                        onPressed: _clearSearch,
                        child: const Text('Clear search'),
                      ),
                    ],
                  ),
                ),
              if (applicationResults.isNotEmpty) ...[
                _ResultHeader(
                  title: 'Applications',
                  count: applicationResults.length,
                  titleColor: titleColor,
                  subtitleColor: subtitleColor,
                  isDark: isDark,
                ),
                const SizedBox(height: 10),
                for (final app in applicationResults) ...[
                  _ApplicationResultTile(
                    record: app,
                    cardColor: cardColor,
                    borderColor: borderColor,
                    titleColor: titleColor,
                    subtitleColor: subtitleColor,
                    isDark: isDark,
                    onTap: () => _showApplicationNotice(context, app),
                  ),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 12),
              ],
              if (serviceResults.isNotEmpty) ...[
                _ResultHeader(
                  title: 'Government Services',
                  count: serviceResults.length,
                  titleColor: titleColor,
                  subtitleColor: subtitleColor,
                  isDark: isDark,
                ),
                const SizedBox(height: 10),
                for (final match in serviceResults) ...[
                  _ServiceResultTile(
                    match: match,
                    cardColor: cardColor,
                    borderColor: borderColor,
                    titleColor: titleColor,
                    subtitleColor: subtitleColor,
                    isDark: isDark,
                    onTap: () => _openCategory(context, match.category),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}

class _ScopeChip extends StatelessWidget {
  const _ScopeChip({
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

class _ResultHeader extends StatelessWidget {
  const _ResultHeader({
    required this.title,
    required this.count,
    required this.titleColor,
    required this.subtitleColor,
    required this.isDark,
  });

  final String title;
  final int count;
  final Color titleColor;
  final Color subtitleColor;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w800,
            color: titleColor,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A3354) : FeeoraColors.surfaceTint,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$count',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: isDark ? const Color(0xFF93C5FD) : FeeoraColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _ApplicationResultTile extends StatelessWidget {
  const _ApplicationResultTile({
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
    final IconData statusIcon;

    switch (record.status) {
      case ApplicationStatus.approved:
        badgeBg = isDark ? const Color(0xFF143526) : FeeoraColors.successSoft;
        badgeFg = isDark ? const Color(0xFF86EFAC) : FeeoraColors.success;
        statusIcon = Icons.check_circle_outline;
      case ApplicationStatus.underReview:
        badgeBg = isDark ? const Color(0xFF1A3354) : FeeoraColors.surfaceTint;
        badgeFg = isDark ? const Color(0xFF93C5FD) : FeeoraColors.primary;
        statusIcon = Icons.hourglass_top_rounded;
      case ApplicationStatus.paymentPending:
        badgeBg = isDark ? const Color(0xFF3E2912) : FeeoraColors.warningSoft;
        badgeFg = isDark ? const Color(0xFFFCD34D) : FeeoraColors.warning;
        statusIcon = Icons.pending_actions_outlined;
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
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(statusIcon, color: badgeFg, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record.title,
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
                      '${record.id} • ${record.categoryLabel} • ${record.submittedDate}',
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
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
        ),
      ),
    );
  }
}

class _ServiceResultTile extends StatelessWidget {
  const _ServiceResultTile({
    required this.match,
    required this.cardColor,
    required this.borderColor,
    required this.titleColor,
    required this.subtitleColor,
    required this.isDark,
    required this.onTap,
  });

  final GovServiceSearchResult match;
  final Color cardColor;
  final Color borderColor;
  final Color titleColor;
  final Color subtitleColor;
  final bool isDark;
  final VoidCallback onTap;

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
                      style: TextStyle(
                        fontSize: 11.5,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    service.feeLabel,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: accent,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Icon(Icons.chevron_right, size: 17, color: subtitleColor),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
