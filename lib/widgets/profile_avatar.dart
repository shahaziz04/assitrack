import 'package:material_ui/material_ui.dart';

class ProfileAvatar extends StatelessWidget {
  final double radius;

  const ProfileAvatar({
    super.key,
    this.radius = 45,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius + 2,
      backgroundColor: const Color(0xFFD8CBEF),
      child: CircleAvatar(
        radius: radius,
        backgroundColor: const Color(0xFFEDE6FA),
        backgroundImage: const AssetImage(
          'assets/profile.png',
        ),
      ),
    );
  }
}
