import 'package:material_ui/material_ui.dart';

class ProfileLine extends StatelessWidget {
  const ProfileLine({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Icon(Icons.person, size: 48),
        SizedBox(width: 12),
        // Expanded makes sure that long texts wrap instead of overflowing.
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Anna Muster'),
              Text('Student at a higher technical college'),
            ],
          ),
        ),
      ],
    );
  }
}
