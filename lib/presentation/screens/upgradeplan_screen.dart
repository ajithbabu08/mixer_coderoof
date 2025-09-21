import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PremiumUpgradeScreen extends StatefulWidget {
  const PremiumUpgradeScreen({super.key});

  @override
  State<PremiumUpgradeScreen> createState() => _PremiumUpgradeScreenState();
}

class _PremiumUpgradeScreenState extends State<PremiumUpgradeScreen> {
  bool isVIPSelected = false;

  @override
  Widget build(BuildContext context) {
    final buttonGradient = isVIPSelected
        ? const LinearGradient(
            colors: [Color(0xFFD59331), Color(0xFFA96F18)], // Normal gradient
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          )
        : const LinearGradient(
            colors: [Color(0xFF880078), Color(0xFFE50004)], // VIP gradient
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          );

    final titleColor = isVIPSelected ? Color(0xFF5E1053) : Color(0xFF7B1FA2);
    final continueText = isVIPSelected
        ? "Continue - \$99.99 total"
        : "Continue - \$24.99 total";

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "Mixer",
          style: GoogleFonts.onest(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: const Color(0xff22242B),
          ),
        ),
        actions: [
          IconButton(
            icon: Image.asset(
              'assets/icons/close_icon.png',
              height: 24,
              width: 24,
              color: const Color(0xffB3B4B7),
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isVIPSelected
                  ? "Level Up Your Mixer Experience"
                  : "Level Up Your Mixer Experience",
              style: GoogleFonts.manrope(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'Select a plan',
              style: GoogleFonts.manrope(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF6E6F73),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() => isVIPSelected = false);
                    },
                    child: Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: isVIPSelected
                                  ? const Color(0xFFE0E0E0)
                                  : const Color(0xffEAB8CB),
                            ),
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                          ),
                          child: IntrinsicHeight(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mixer",
                                        style: GoogleFonts.manrope(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 16,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        "\$24.99",
                                        style: GoogleFonts.manrope(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 26,
                                          color: Color(0xFF5E1053),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        "All of the below",
                                        style: GoogleFonts.manrope(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xff44464B),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Image.asset(
                            'assets/icons/mixer_planicon.png',
                            height: 35,
                            width: 35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() => isVIPSelected = true);
                    },
                    child: Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: isVIPSelected
                                  ? const Color(0xffEAB8CB)
                                  : const Color(0xFFE0E0E0),
                            ),
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Mixer VIP",
                                style: GoogleFonts.manrope(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "\$99.99",
                                style: GoogleFonts.manrope(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: const Color(0xFDA16000),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                isVIPSelected
                                    ? "Mixer + VIP seating, food & beverages"
                                    : "All 3 + VIP seating, food & beverages",
                                style: GoogleFonts.manrope(fontSize: 12),
                                textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Image.asset(
                            'assets/icons/mixer_premiumicon.png',
                            height: 35,
                            width: 35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFEAB8CB)),
                    borderRadius: BorderRadius.circular(16),
                    // color: Colors.white,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildFeatureList(),
                  ),
                ),
                Positioned(
                  top: -12,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: const Color(0xFFEAB8CB)),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        isVIPSelected
                            ? "Included with Mixer VIP"
                            : "Included with Mixer",
                        style: GoogleFonts.manrope(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Color(0xff505254),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: buttonGradient,
                  borderRadius: BorderRadius.circular(39),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    final selectedPlan = isVIPSelected ? "VIP" : "Normal";
                    print("Selected Plan: $selectedPlan");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(39),
                    ),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/icons/mixer_buttonicon.png',
                        height: 20,
                        width: 20,
                        color: Colors.white,
                      ),
                      SizedBox(width: 6),
                      Text(
                        continueText,
                        style: GoogleFonts.manrope(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 12),
              child: Text(
                "By continuing, you agree to be charged, with auto-renewal until canceled in App Store settings, under Mixer's Terms.",
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  fontWeight: FontWeight.w300,
                  color: Color(0xFF6E6F73),
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFeatureList() {
    final baseFeatures = [
      "Unlimited Likes",
      "See who liked you",
      "Find people with wide range",
      "Access to events",
    ];
    final vipOnlyFeatures = ["VIP seating, food & beverages"];

    final allFeatures = isVIPSelected
        ? [...baseFeatures, ...vipOnlyFeatures]
        : baseFeatures;

    return allFeatures
        .map(
          (feature) => Padding(
            padding: const EdgeInsets.only(bottom: 8, top: 8),
            child: Row(
              children: [
                Image.asset(
                  'assets/icons/features_tick.png',
                  color: const Color(0xFF5E1053),
                  height: 20,
                  width: 20,
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(feature, style: GoogleFonts.manrope())),
              ],
            ),
          ),
        )
        .toList();
  }
}
