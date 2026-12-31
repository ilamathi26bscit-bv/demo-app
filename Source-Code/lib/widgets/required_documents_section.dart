import 'package:material_ui/material_ui.dart';

import '../models/service_category.dart';
import '../theme/app_theme.dart';

class RequiredDocumentsSection extends StatefulWidget {
  const RequiredDocumentsSection({
    super.key,
    required this.documents,
    required this.accentColor,
    required this.accentSoftColor,
    required this.darkAccentColor,
    required this.darkAccentSoftColor,
  });

  final List<GovRequiredDocument> documents;
  final Color accentColor;
  final Color accentSoftColor;
  final Color darkAccentColor;
  final Color darkAccentSoftColor;

  @override
  State<RequiredDocumentsSection> createState() =>
      _RequiredDocumentsSectionState();
}

class _RequiredDocumentsSectionState extends State<RequiredDocumentsSection> {
  final Set<int> _checkedIndices = <int>{};

  void _toggleDocument(int index) {
    setState(() {
      if (_checkedIndices.contains(index)) {
        _checkedIndices.remove(index);
      } else {
        _checkedIndices.add(index);
      }
    });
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
    final accent = isDark ? widget.darkAccentColor : widget.accentColor;
    final accentBg =
        isDark ? widget.darkAccentSoftColor : widget.accentSoftColor;

    final totalCount = widget.documents.length;
    final checkedCount = _checkedIndices.length;
    final progress = totalCount == 0 ? 0.0 : checkedCount / totalCount;

    final mandatoryIndices = <int>[
      for (var i = 0; i < widget.documents.length; i++)
        if (widget.documents[i].isMandatory) i,
    ];
    final allMandatoryReady = mandatoryIndices.every(_checkedIndices.contains);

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
                  Icons.folder_copy_outlined,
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
                      'Required Documents',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: titleColor,
                      ),
                    ),
                    Text(
                      'Tap each document to track readiness',
                      style: TextStyle(
                        fontSize: 12,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: allMandatoryReady
                      ? (isDark
                          ? const Color(0xFF143526)
                          : FeeoraColors.successSoft)
                      : accentBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$checkedCount / $totalCount ready',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: allMandatoryReady
                        ? (isDark
                            ? const Color(0xFF86EFAC)
                            : FeeoraColors.success)
                        : accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor:
                  isDark ? const Color(0xFF1F3352) : FeeoraColors.surfaceTint,
              valueColor: AlwaysStoppedAnimation<Color>(
                allMandatoryReady
                    ? (isDark ? const Color(0xFF4ADE80) : FeeoraColors.success)
                    : accent,
              ),
            ),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < widget.documents.length; i++) ...[
            _DocumentChecklistTile(
              document: widget.documents[i],
              isChecked: _checkedIndices.contains(i),
              accent: accent,
              accentBg: accentBg,
              borderColor: borderColor,
              titleColor: titleColor,
              subtitleColor: subtitleColor,
              isDark: isDark,
              onTap: () => _toggleDocument(i),
            ),
            if (i < widget.documents.length - 1) const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _DocumentChecklistTile extends StatelessWidget {
  const _DocumentChecklistTile({
    required this.document,
    required this.isChecked,
    required this.accent,
    required this.accentBg,
    required this.borderColor,
    required this.titleColor,
    required this.subtitleColor,
    required this.isDark,
    required this.onTap,
  });

  final GovRequiredDocument document;
  final bool isChecked;
  final Color accent;
  final Color accentBg;
  final Color borderColor;
  final Color titleColor;
  final Color subtitleColor;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final rowBg = isChecked
        ? (isDark ? const Color(0xFF143526) : FeeoraColors.successSoft)
        : (isDark ? FeeoraColors.scaffoldDark : FeeoraColors.scaffoldLight);
    final checkColor = isChecked
        ? (isDark ? const Color(0xFF86EFAC) : FeeoraColors.success)
        : subtitleColor;
    final badgeBg = document.isMandatory
        ? (isDark ? const Color(0xFF3E2912) : FeeoraColors.warningSoft)
        : accentBg;
    final badgeFg = document.isMandatory
        ? (isDark ? const Color(0xFFFCD34D) : FeeoraColors.warning)
        : accent;

    return Material(
      color: rowBg,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isChecked ? checkColor.withValues(alpha: 0.4) : borderColor,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Icon(
                  isChecked
                      ? Icons.check_box_rounded
                      : Icons.check_box_outline_blank_rounded,
                  size: 21,
                  color: checkColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            document.name,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: titleColor,
                              decoration: isChecked
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: badgeBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            document.isMandatory ? 'Required' : 'Optional',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: badgeFg,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      document.note,
                      style: TextStyle(
                        fontSize: 11.5,
                        height: 1.3,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
