import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../constant/app_theme.dart';

class CustomerSearchBar extends StatelessWidget {
  final Function(String)? onChanged;

  const CustomerSearchBar({
    super.key,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xffECECEC), // single background
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        onChanged: onChanged,
        cursorColor: AppColors.primary,
        style: TextStyle(
          fontFamily: GoogleFonts.inter().fontFamily,
          fontSize: 16,
          color: Colors.black,
        ),

        /// THIS LINE disables theme InputDecoration completely
        decoration: const InputDecoration().copyWith(

          /// remove any theme fill/background
          filled: false,
          fillColor: Colors.transparent,

          /// remove borders
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,

          /// content
          hintText: "Search Customers",
          hintStyle: TextStyle(
            fontFamily: GoogleFonts.inter().fontFamily,
            fontSize: 16,
            color: Color(0xff828283),
          ),

          prefixIcon: Icon(
            Icons.search,
            size: 24,
            color: Color(0xff8A8F98),
          ),

          /// prevent extra vertical padding
          isDense: true,
          contentPadding: EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}