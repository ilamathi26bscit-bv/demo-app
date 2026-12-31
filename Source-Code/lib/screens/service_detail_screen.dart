import 'package:material_ui/material_ui.dart';

import '../models/service_category.dart';
import '../services/bookmark_service.dart';
import '../theme/app_theme.dart';
import '../widgets/application_modes_card.dart';
import '../widgets/application_steps_section.dart';
import '../widgets/eligibility_section.dart';
import '../widgets/fee_badge.dart';
import '../widgets/official_portal_card.dart';
import '../widgets/required_documents_section.dart';

class ServiceDetailScreen extends StatelessWidget {
  const ServiceDetailScreen({
    super.key,
    required this.category,
    required this.service,
  });

  final GovServiceCategory category;
  final GovServiceItem service;

  void _onProceed(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${service.title} application form coming soon.'),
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
    final cardColor = isDark ? FeeoraColors.surfaceDark : Colors.white;
    final borderColor =
        isDark ? FeeoraColors.cardBorderDark : FeeoraColors.cardBorderLight;
    final titleColor = isDark ? Colors.white : FeeoraColors.navy;
    final subtitleColor =
        isDark ? FeeoraColors.textMutedDark : FeeoraColors.textMutedLight;
    final accent = isDark ? category.darkAccentColor : category.accentColor;

    return Scaffold(
      appBar: AppBar(
        title: Text(service.title),
        actions: [
          ValueListenableBuilder<Set<String>>(
            valueListenable: BookmarkService.bookmarkedIds,
            builder: (context, ids, __) {
              final saved = ids.contains(service.id);
              return IconButton(
                tooltip: saved ? 'Remove bookmark' : 'Bookmark service',
                onPressed: () {
                  final added = BookmarkService.toggle(service.id);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(
                          added
                              ? 'Saved ${service.title} to bookmarks.'
                              : 'Removed ${service.title} from bookmarks.',
                        ),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: FeeoraColors.navy,
                      ),
                    );
                },
                icon: Icon(
                  saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                ),
              );
            },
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
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      category.accentColor,
                      FeeoraColors.primaryDark,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x281565C0),
                      blurRadius: 18,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: const Color(0x28FFFFFF),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Icon(
                            service.icon,
                            color: Colors.white,
                            size: 27,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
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
                                  category.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                service.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      service.subtitle,
                      style: const TextStyle(
                        color: Color(0xE6FFFFFF),
                        fontSize: 13,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule,
                          size: 15,
                          color: Color(0xE6FFFFFF),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Processing: ${service.processingTime}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: borderColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Application Fee Breakdown',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: titleColor,
                          ),
                        ),
                        FeeBadge(
                          feeLabel: service.feeLabel,
                          accentColor: category.accentColor,
                          accentSoftColor: category.accentSoftColor,
                          darkAccentColor: category.darkAccentColor,
                          darkAccentSoftColor: category.darkAccentSoftColor,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _DetailFeeRow(
                      label: 'Application Fee',
                      value: service.formattedFeeWithZero,
                      labelColor: subtitleColor,
                      valueColor: service.isFreeFee
                          ? (isDark
                              ? const Color(0xFF86EFAC)
                              : FeeoraColors.success)
                          : titleColor,
                    ),
                    const SizedBox(height: 8),
                    _DetailFeeRow(
                      label: 'Portal Convenience Fee',
                      value: '₹0',
                      labelColor: subtitleColor,
                      valueColor: titleColor,
                    ),
                    Divider(height: 20, color: borderColor),
                    _DetailFeeRow(
                      label: 'Total Payable',
                      value: service.formattedFeeWithZero,
                      labelColor: titleColor,
                      valueColor: accent,
                      bold: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              EligibilitySection(
                eligibility: service.eligibility,
                accentColor: category.accentColor,
                accentSoftColor: category.accentSoftColor,
                darkAccentColor: category.darkAccentColor,
                darkAccentSoftColor: category.darkAccentSoftColor,
              ),
              const SizedBox(height: 18),
              RequiredDocumentsSection(
                documents: service.requiredDocuments,
                accentColor: category.accentColor,
                accentSoftColor: category.accentSoftColor,
                darkAccentColor: category.darkAccentColor,
                darkAccentSoftColor: category.darkAccentSoftColor,
              ),
              const SizedBox(height: 18),
              ApplicationStepsSection(
                steps: service.applicationSteps,
                accentColor: category.accentColor,
                accentSoftColor: category.accentSoftColor,
                darkAccentColor: category.darkAccentColor,
                darkAccentSoftColor: category.darkAccentSoftColor,
              ),
              const SizedBox(height: 18),
              ApplicationModesCard(
                portalName: service.officialPortalName,
                processingTime: service.processingTime,
                feeLabel: service.feeLabel,
                accentColor: category.accentColor,
                accentSoftColor: category.accentSoftColor,
                darkAccentColor: category.darkAccentColor,
                darkAccentSoftColor: category.darkAccentSoftColor,
              ),
              const SizedBox(height: 18),
              OfficialPortalCard(
                portalName: service.officialPortalName,
                officialUrl: service.officialUrl,
                accentColor: category.accentColor,
                accentSoftColor: category.accentSoftColor,
                darkAccentColor: category.darkAccentColor,
                darkAccentSoftColor: category.darkAccentSoftColor,
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => _onProceed(context),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    child: Text(
                      service.isFreeFee
                          ? 'Proceed (Free Application)'
                          : 'Proceed — Pay ${service.feeLabel}',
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

class _DetailFeeRow extends StatelessWidget {
  const _DetailFeeRow({
    required this.label,
    required this.value,
    required this.labelColor,
    required this.valueColor,
    this.bold = false,
  });

  final String label;
  final String value;
  final Color labelColor;
  final Color valueColor;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: bold ? 14 : 13,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
            color: labelColor,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: bold ? 15.5 : 13.5,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w700,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
