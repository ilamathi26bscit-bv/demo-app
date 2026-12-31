import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FeeoraSearchBar extends StatelessWidget {
  const FeeoraSearchBar({
    super.key,
    this.controller,
    this.hintText = 'Search services or applications...',
    this.onChanged,
    this.onClear,
    this.onTap,
    this.readOnly = false,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final VoidCallback? onTap;
  final bool readOnly;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? FeeoraColors.surfaceDark : Colors.white;
    final borderColor =
        isDark ? FeeoraColors.cardBorderDark : FeeoraColors.cardBorderLight;
    final textColor = isDark ? Colors.white : FeeoraColors.navy;
    final hintColor =
        isDark ? FeeoraColors.textMutedDark : FeeoraColors.textMutedLight;
    final iconColor =
        isDark ? const Color(0xFF93C5FD) : FeeoraColors.primary;
    final hasText = controller != null && controller!.text.isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
        boxShadow: isDark
            ? const []
            : const [
                BoxShadow(
                  color: Color(0x0A0B2545),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
      ),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        autofocus: autofocus,
        onTap: onTap,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
            color: hintColor,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: iconColor,
            size: 22,
          ),
          suffixIcon: hasText
              ? IconButton(
                  tooltip: 'Clear search',
                  icon: Icon(
                    Icons.close_rounded,
                    color: hintColor,
                    size: 20,
                  ),
                  onPressed: () {
                    controller!.clear();
                    onClear?.call();
                    onChanged?.call('');
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}
