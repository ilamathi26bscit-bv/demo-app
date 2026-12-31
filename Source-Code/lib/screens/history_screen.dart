import 'package:material_ui/material_ui.dart';

import '../widgets/fee_list_tile.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: const [
          FeeListTile(
            icon: Icons.menu_book_outlined,
            title: 'Tuition Fee — Term 1',
            subtitle: 'Paid 12 Oct 2026',
            amount: '₹28,000',
            statusLabel: 'Paid',
            isPaid: true,
          ),
          SizedBox(height: 10),
          FeeListTile(
            icon: Icons.science_outlined,
            title: 'Library & Lab Fee',
            subtitle: 'Paid 05 Nov 2026',
            amount: '₹6,500',
            statusLabel: 'Paid',
            isPaid: true,
          ),
        ],
      ),
    );
  }
}
