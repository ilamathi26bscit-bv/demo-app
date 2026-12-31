import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FeeListTile extends StatelessWidget {
  const FeeListTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.statusLabel,
    required this.isPaid,
    this.isUrgent = false,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String amount;
  final String statusLabel;
  final bool isPaid;
  final bool isUrgent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? FeeoraColors.surfaceDark : Colors.white;
    final borderColor =
        isDark ? FeeoraColors.cardBorderDark : FeeoraColors.cardBorderLight;
    final titleColor = isDark ? Colors.white : FeeoraColors.navy;
    final subtitleColor =
        isDark ? FeeoraColors.textMutedDark : FeeoraColors.textMutedLight;

    final Color badgeBg;
    final Color badgeFg;
    if (isPaid) {
      badgeBg = isDark ? const Color(0xFF143526) : FeeoraColors.successSoft;
      badgeFg = isDark ? const Color(0xFF86EFAC) : FeeoraColors.success;
    } else if (isUrgent) {
      badgeBg = isDark ? const Color(0xFF3E2912) : FeeoraColors.warningSoft;
      badgeFg = isDark ? const Color(0xFFFCD34D) : FeeoraColors.warning;
    } else {
      badgeBg = isDark ? const Color(0xFF1A3354) : FeeoraColors.surfaceTint;
      badgeFg = isDark ? const Color(0xFF93C5FD) : FeeoraColors.primary;
    }

    final iconBg = isPaid
        ? (isDark ? const Color(0xFF143526) : FeeoraColors.successSoft)
        : (isDark ? const Color(0xFF1A3354) : FeeoraColors.surfaceTint);
    final iconFg = isPaid
        ? (isDark ? const Color(0xFF86EFAC) : FeeoraColors.success)
        : (isDark ? const Color(0xFF93C5FD) : FeeoraColors.primary);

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
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: iconFg, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    amount,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      statusLabel,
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
        ),
      ),
    );
  }
}
