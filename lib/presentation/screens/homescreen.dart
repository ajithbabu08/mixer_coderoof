import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mixer_coderoof/presentation/widgets/filter_widget.dart';
import 'package:mixer_coderoof/presentation/widgets/main_appbar.dart';
import 'package:mixer_coderoof/presentation/widgets/mixer_button.dart';

class MixerHomeScreen extends StatefulWidget {
  const MixerHomeScreen({super.key});

  @override
  State<MixerHomeScreen> createState() => _MixerHomeScreenState();
}

class _MixerHomeScreenState extends State<MixerHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MixerAppbarMainn(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 48,
              width: double.infinity,
              child: FilterOptions(),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 180,
                    height: 120,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                          left: 0,
                          child: CircleAvatar(
                            radius: 38,
                            backgroundImage: AssetImage(
                              'assets/images/user1.png',
                            ),
                            backgroundColor: Color(0xFFFFC5CA),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          child: CircleAvatar(
                            radius: 38,
                            backgroundImage: AssetImage(
                              'assets/images/user3.png',
                            ),
                            backgroundColor: Color(0xffFFDAA3),
                          ),
                        ),
                        Positioned(
                          left: 50,
                          child: CircleAvatar(
                            radius: 44,
                            backgroundImage: AssetImage(
                              'assets/images/user2.png',
                            ),
                            backgroundColor: Color(0xffF6E5F4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Text(
                    "You've seen everyone nearby",
                    style: GoogleFonts.manrope(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    "No more profiles in your area. Check back later or expand your location to see more people.",
                    style: GoogleFonts.manrope(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF6E6F73),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  CommonButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
