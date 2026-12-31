import 'package:material_ui/material_ui.dart';

import '../models/service_category.dart';
import '../theme/app_theme.dart';
import '../widgets/required_documents_section.dart';

class DocumentChecklistScreen extends StatefulWidget {
  const DocumentChecklistScreen({super.key});

  @override
  State<DocumentChecklistScreen> createState() =>
      _DocumentChecklistScreenState();
}

class _DocumentChecklistScreenState extends State<DocumentChecklistScreen> {
  static const List<GovRequiredDocument> _essentialDocs = [
    GovRequiredDocument(
      name: 'Aadhaar Card (Identity & e-KYC)',
      note: 'Front and back scan with mobile number linked for OTP.',
    ),
    GovRequiredDocument(
      name: 'Passport-Size Photograph',
      note: 'Recent clear color photo on a plain light background (JPG).',
    ),
    GovRequiredDocument(
      name: 'Address / Ration Card Proof',
      note: 'Smart ration card, voter ID, or recent electricity bill.',
    ),
    GovRequiredDocument(
      name: 'Income Certificate',
      note: 'Issued by revenue office within the last 12 months.',
    ),
    GovRequiredDocument(
      name: 'Bank Passbook Copy',
      note: 'First page showing account number, IFSC, and holder name.',
    ),
    GovRequiredDocument(
      name: 'Latest Educational Mark Sheet',
      note: 'SSLC, HSC, diploma, or degree certificate copy.',
      isMandatory: false,
    ),
  ];

  int _selectedCategoryIndex = 0; // 0 = Essential Kit, 1..4 = categories
  int _selectedServiceIndex = 0;
  int _resetSeed = 0;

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

    final bool isEssential = _selectedCategoryIndex == 0;
    final GovServiceCategory? selectedCategory =
        isEssential ? null : kGovServiceCategories[_selectedCategoryIndex - 1];
    final GovServiceItem? selectedService = selectedCategory == null
        ? null
        : selectedCategory.services[
            _selectedServiceIndex.clamp(0, selectedCategory.services.length - 1)];

    final List<GovRequiredDocument> activeDocuments =
        selectedService?.requiredDocuments ?? _essentialDocs;
    final String activeTitle =
        selectedService?.title ?? 'Essential Document Kit';
    final String activeSubtitle = selectedService != null
        ? '${selectedCategory!.title} • Prepare these before applying online'
        : 'Common documents needed across most government applications';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Checklist'),
        actions: [
          TextButton(
            onPressed: () => setState(() => _resetSeed++),
            child: const Text('Reset'),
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
              16,
              horizontalPadding,
              28,
            ),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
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
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: const Color(0x28FFFFFF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.checklist_rounded,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activeTitle,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            activeSubtitle,
                            style: const TextStyle(
                              color: Color(0xE0FFFFFF),
                              fontSize: 12,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Choose a checklist',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _ChecklistChip(
                      label: 'Essential Kit',
                      selected: _selectedCategoryIndex == 0,
                      onTap: () => setState(() {
                        _selectedCategoryIndex = 0;
                        _selectedServiceIndex = 0;
                      }),
                    ),
                    const SizedBox(width: 8),
                    for (var i = 0; i < kGovServiceCategories.length; i++) ...[
                      _ChecklistChip(
                        label: kGovServiceCategories[i].shortLabel,
                        selected: _selectedCategoryIndex == i + 1,
                        onTap: () => setState(() {
                          _selectedCategoryIndex = i + 1;
                          _selectedServiceIndex = 0;
                        }),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                ),
              ),
              if (selectedCategory != null) ...[
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (var j = 0;
                          j < selectedCategory.services.length;
                          j++) ...[
                        ChoiceChip(
                          label: Text(selectedCategory.services[j].title),
                          selected: _selectedServiceIndex == j,
                          onSelected: (_) =>
                              setState(() => _selectedServiceIndex = j),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 18),
              RequiredDocumentsSection(
                key: ValueKey(
                  '${_selectedCategoryIndex}_${_selectedServiceIndex}_$_resetSeed',
                ),
                documents: activeDocuments,
                accentColor:
                    selectedCategory?.accentColor ?? FeeoraColors.primary,
                accentSoftColor: selectedCategory?.accentSoftColor ??
                    FeeoraColors.surfaceTint,
                darkAccentColor: selectedCategory?.darkAccentColor ??
                    const Color(0xFF93C5FD),
                darkAccentSoftColor: selectedCategory?.darkAccentSoftColor ??
                    const Color(0xFF1A3354),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.lightbulb_outline, color: accent, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Tip: Keep scans clear, under 200–500 KB, and saved in PDF or JPG format so government portals accept them on the first try.',
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.4,
                          color: subtitleColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ChecklistChip extends StatelessWidget {
  const _ChecklistChip({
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
