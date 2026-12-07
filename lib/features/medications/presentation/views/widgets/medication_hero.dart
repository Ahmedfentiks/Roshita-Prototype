import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';

/// The capsule artwork at the top of a medication's details.
class MedicationHero extends StatelessWidget {
  const MedicationHero({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ExcludeSemantics(
      child: Container(
        width: 112,
        height: 96,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.center,
            end: Alignment.bottomCenter,
            colors: [colors.heroStart, colors.heroEnd],
          ),
          borderRadius: const BorderRadius.all(Radius.elliptical(44, 48)),
        ),
        // The artwork keeps its own colors in both themes.
        child: SvgPicture.asset(AssetsData.capsuleArt, width: 46),
      ),
    );
  }
}
