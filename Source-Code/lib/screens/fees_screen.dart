import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/fee_list_tile.dart';

class FeesScreen extends StatelessWidget {
  const FeesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fees')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: const [
          FeeListTile(
            icon: Icons.school_outlined,
            title: 'Tuition Fee — Term 2',
            subtitle: 'Due 15 Jan 2027',
            amount: '₹14,000',
            statusLabel: 'Due Soon',
            isPaid: false,
            isUrgent: true,
          ),
          SizedBox(height: 10),
          FeeListTile(
            icon: Icons.directions_bus_outlined,
            title: 'Bus & Transport Fee',
            subtitle: 'Due 25 Jan 2027',
            amount: '₹4,500',
            statusLabel: 'Upcoming',
            isPaid: false,
          ),
          SizedBox(height: 20),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.calendar_today_outlined,
                      color: FeeoraColors.primary),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Detailed fee breakdowns and payment checkout will be added here.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
