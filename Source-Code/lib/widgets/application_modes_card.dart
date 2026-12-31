import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class ApplicationModesCard extends StatefulWidget {
  const ApplicationModesCard({
    super.key,
    required this.portalName,
    required this.processingTime,
    required this.feeLabel,
    required this.accentColor,
    required this.accentSoftColor,
    required this.darkAccentColor,
    required this.darkAccentSoftColor,
  });

  final String portalName;
  final String processingTime;
  final String feeLabel;
  final Color accentColor;
  final Color accentSoftColor;
  final Color darkAccentColor;
  final Color darkAccentSoftColor;

  @override
  State<ApplicationModesCard> createState() => _ApplicationModesCardState();
}

class _ApplicationModesCardState extends State<ApplicationModesCard> {
  bool _showOnline = true;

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

    final bullets = _showOnline
        ? [
            'Apply anytime from your phone or computer through ${widget.portalName}.',
            'Upload clear PDF/JPG scans of required documents and verify via OTP.',
            'Pay the ${widget.feeLabel} fee digitally (UPI, net banking, or card) and save the receipt.',
            'Track live status online using your application ID (${widget.processingTime}).',
          ]
        : [
            'Visit your nearest e-Sevai, CSC, Taluk, or municipal service counter during working hours.',
            'Carry original documents plus one self-attested photocopy set and passport photo.',
            'Submit the printed form, pay the ${widget.feeLabel} fee at the counter, and collect the stamped acknowledgement.',
            'Check progress at the counter or online with your receipt number (${widget.processingTime}).',
          ];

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
                  Icons.swap_horiz_rounded,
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
                      'Online & Offline Process',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: titleColor,
                      ),
                    ),
                    Text(
                      'Choose how you prefer to apply',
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
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: isDark
                  ? FeeoraColors.scaffoldDark
                  : FeeoraColors.scaffoldLight,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: borderColor),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _ModeTabButton(
                    icon: Icons.language_rounded,
                    label: 'Online Mode',
                    selected: _showOnline,
                    accent: accent,
                    onTap: () => setState(() => _showOnline = true),
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: _ModeTabButton(
                    icon: Icons.storefront_outlined,
                    label: 'Offline Mode',
                    selected: !_showOnline,
                    accent: accent,
                    onTap: () => setState(() => _showOnline = false),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < bullets.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    _showOnline
                        ? Icons.cloud_done_outlined
                        : Icons.location_on_outlined,
                    size: 17,
                    color: accent,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    bullets[i],
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.4,
                      color: titleColor,
                    ),
                  ),
                ),
              ],
            ),
            if (i < bullets.length - 1) const SizedBox(height: 9),
          ],
        ],
      ),
    );
  }
}

class _ModeTabButton extends StatelessWidget {
  const _ModeTabButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = selected
        ? Colors.white
        : (isDark ? FeeoraColors.textMutedDark : FeeoraColors.textMutedLight);

    return Material(
      color: selected ? FeeoraColors.primary : Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: fg),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: fg,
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
