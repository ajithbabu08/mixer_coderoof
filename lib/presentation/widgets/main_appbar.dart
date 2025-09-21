import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mixer_coderoof/presentation/screens/myprofile.dart';
import 'package:mixer_coderoof/presentation/screens/upgradeplan_screen.dart';

class MixerAppbarMainn extends StatelessWidget implements PreferredSizeWidget {
  const MixerAppbarMainn({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        "Mixer",
        style: GoogleFonts.onest(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color(0xff22242B),
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PremiumUpgradeScreen()),
            );
          },
          icon: Image.asset(
            'assets/icons/flash-circle.png',
            height: 24,
            width: 24,
          ),
        ),
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => EditProfileScreen()),
            );
          },
          icon: Image.asset(
            'assets/icons/notification.png',
            height: 24,
            width: 24,
          ),
        ),
      ],
    );
  }
}
