import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../constant/app_theme.dart';

class LeadsBanner extends StatelessWidget {
  final String? imagePath;

  const LeadsBanner({super.key, this.imagePath});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    const bannerHeight = 170.0;
    final imageWidth = screenWidth * 0.38;

    // 👇 Reserve safe area for plate + spacing
    final double reservedRightSpace =
    imagePath != null ? imageWidth + 40.0 : 20.0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        height: bannerHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: [

            /// RED BACKGROUND
            Container(
              height: bannerHeight,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(18),
              ),
            ),

            /// TEXT AREA (CONSTRAINED)
            Positioned(
              left: 20,
              top: 18,
              right: reservedRightSpace,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min, // 👈 important
                children: [

                  Text(
                    "“Turning\nProperties into\nPossibilities.”",
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.raleway(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Sell Smart. Live Better.",
                    style: GoogleFonts.raleway(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            /// WHITE PLATE
            if (imagePath != null)
              Positioned(
                right: 16,
                bottom: 0,
                child: Container(
                  width: imageWidth + 20,
                  height: 95,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14),
                      topRight: Radius.circular(14),
                    ),
                  ),
                ),
              ),

            /// IMAGE
            if (imagePath != null)
              Positioned(
                right: 24,
                bottom: -35,
                child: SizedBox(
                  width: imageWidth,
                  child: Image.asset(
                    imagePath!,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}