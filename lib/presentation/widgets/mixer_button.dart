import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CommonButton extends StatelessWidget {
  const CommonButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        fixedSize: Size(200, 42),
        backgroundColor: Color(0xFF5E1053),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(39),
        ),
      ),
      child: Text(
        "Adjust Location",
        style: GoogleFonts.manrope(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Color(0xffFFFFFF),
        ),
      ),
    );
  }
}
