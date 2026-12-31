import 'package:material_ui/material_ui.dart';

import '../models/service_category.dart';
import '../theme/app_theme.dart';

class EligibilitySection extends StatelessWidget {
  const EligibilitySection({
    super.key,
    required this.eligibility,
    required this.accentColor,
    required this.accentSoftColor,
    required this.darkAccentColor,
    required this.darkAccentSoftColor,
  });

  final GovEligibilityDetails eligibility;
  final Color accentColor;
  final Color accentSoftColor;
  final Color darkAccentColor;
  final Color darkAccentSoftColor;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? FeeoraColors.surfaceDark : Colors.white;
    final borderColor =
        isDark ? FeeoraColors.cardBorderDark : FeeoraColors.cardBorderLight;
    final titleColor = isDark ? Colors.white : FeeoraColors.navy;
    final subtitleColor =
        isDark ? FeeoraColors.textMutedDark : FeeoraColors.textMutedLight;
    final accent = isDark ? darkAccentColor : accentColor;
    final accentBg = isDark ? darkAccentSoftColor : accentSoftColor;

    return Container(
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
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: accentBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.verified_outlined,
                  color: accent,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Eligibility Criteria',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: titleColor,
                      ),
                    ),
                    Text(
                      'Check all conditions before applying',
                      style: TextStyle(
                        fontSize: 12,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _EligibilityMetaRow(
            icon: Icons.groups_outlined,
            label: 'Who can apply',
            value: eligibility.targetGroup,
            accent: accent,
            accentBg: accentBg,
            titleColor: titleColor,
            subtitleColor: subtitleColor,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _EligibilityMetaRow(
                  icon: Icons.cake_outlined,
                  label: 'Age Limit',
                  value: eligibility.ageLimit,
                  accent: accent,
                  accentBg: accentBg,
                  titleColor: titleColor,
                  subtitleColor: subtitleColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _EligibilityMetaRow(
                  icon: Icons.account_balance_wallet_outlined,
                  label: 'Income Limit',
                  value: eligibility.incomeLimit,
                  accent: accent,
                  accentBg: accentBg,
                  titleColor: titleColor,
                  subtitleColor: subtitleColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Detailed Conditions',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < eligibility.criteria.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    Icons.check_circle_outline,
                    size: 18,
                    color: isDark
                        ? const Color(0xFF86EFAC)
                        : FeeoraColors.success,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    eligibility.criteria[i],
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: titleColor,
                    ),
                  ),
                ),
              ],
            ),
            if (i < eligibility.criteria.length - 1) const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _EligibilityMetaRow extends StatelessWidget {
  const _EligibilityMetaRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.accent,
    required this.accentBg,
    required this.titleColor,
    required this.subtitleColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color accent;
  final Color accentBg;
  final Color titleColor;
  final Color subtitleColor;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final boxColor =
        isDark ? FeeoraColors.scaffoldDark : FeeoraColors.scaffoldLight;
    final borderColor =
        isDark ? FeeoraColors.cardBorderDark : FeeoraColors.cardBorderLight;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: boxColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: accentBg,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, size: 16, color: accent),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: subtitleColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: titleColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
