import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FeeBadge extends StatelessWidget {
  const FeeBadge({
    super.key,
    required this.feeLabel,
    this.caption,
    this.accentColor,
    this.accentSoftColor,
    this.darkAccentColor,
    this.darkAccentSoftColor,
  });

  final String feeLabel;
  final String? caption;
  final Color? accentColor;
  final Color? accentSoftColor;
  final Color? darkAccentColor;
  final Color? darkAccentSoftColor;

  bool get _isFree => feeLabel.trim().toLowerCase() == 'free';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = _isFree
        ? (isDark ? const Color(0xFF86EFAC) : FeeoraColors.success)
        : (isDark
            ? (darkAccentColor ?? const Color(0xFF93C5FD))
            : (accentColor ?? FeeoraColors.primary));
    final bg = _isFree
        ? (isDark ? const Color(0xFF143526) : FeeoraColors.successSoft)
        : (isDark
            ? (darkAccentSoftColor ?? const Color(0xFF1A3354))
            : (accentSoftColor ?? FeeoraColors.surfaceTint));
    final captionColor =
        isDark ? FeeoraColors.textMutedDark : FeeoraColors.textMutedLight;

    final pill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: fg.withValues(alpha: isDark ? 0.35 : 0.2),
        ),
      ),
      child: Text(
        _isFree ? 'Free' : feeLabel,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w800,
          color: fg,
        ),
      ),
    );

    if (caption == null) {
      return pill;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          caption!,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: captionColor,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 3),
        pill,
      ],
    );
  }
}
