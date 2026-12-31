import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FeeoraLogo extends StatelessWidget {
  const FeeoraLogo({super.key, this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [FeeoraColors.primaryBright, FeeoraColors.primaryDark],
        ),
        borderRadius: BorderRadius.circular(size * 0.30),
        boxShadow: const [
          BoxShadow(
            color: Color(0x331565C0),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Icon(
        Icons.school_outlined,
        color: Colors.white,
        size: size * 0.56,
      ),
    );
  }
}
