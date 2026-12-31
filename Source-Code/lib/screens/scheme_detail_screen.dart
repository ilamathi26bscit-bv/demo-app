import 'package:material_ui/material_ui.dart';

import '../models/government_scheme.dart';
import '../theme/app_theme.dart';
import '../widgets/fee_badge.dart';

class SchemeDetailScreen extends StatelessWidget {
  const SchemeDetailScreen({
    super.key,
    required this.scheme,
  });

  final GovernmentScheme scheme;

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

    return Scaffold(
      appBar: AppBar(title: const Text('Scheme Details')),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0x28FFFFFF),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(scheme.icon, color: Colors.white, size: 26),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                scheme.category.toUpperCase(),
                                style: const TextStyle(
                                  color: Color(0xCCFFFFFF),
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.8,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                scheme.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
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
                      scheme.ministry,
                      style: const TextStyle(
                        color: Color(0xE0FFFFFF),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0x24FFFFFF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        'Key Benefit: ${scheme.benefitSummary}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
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
                          'Overview',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: titleColor,
                          ),
                        ),
                        FeeBadge(feeLabel: scheme.feeLabel),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      scheme.shortDescription,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.45,
                        color: subtitleColor,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Icon(Icons.event_outlined, size: 18, color: accent),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Last Date: ${scheme.deadline}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: titleColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.verified_outlined, size: 18, color: accent),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Eligibility: ${scheme.eligibilitySummary}',
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.35,
                              color: titleColor,
                            ),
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
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: accentBg,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.star_outline, size: 19, color: accent),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Scheme Highlights',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: titleColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    for (var i = 0; i < scheme.highlights.length; i++) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 18,
                            color: isDark
                                ? const Color(0xFF86EFAC)
                                : FeeoraColors.success,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              scheme.highlights[i],
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.4,
                                color: titleColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (i < scheme.highlights.length - 1)
                        const SizedBox(height: 10),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text('Saved ${scheme.title} for quick access.'),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: FeeoraColors.navy,
                        ),
                      );
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 13),
                    child: Text('Bookmark Scheme'),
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
