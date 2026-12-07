import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/features/onboarding/presentation/views/helpers/illustration_card_decoration.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/illustration_header.dart';
import 'package:roshita/features/onboarding/presentation/views/widgets/illustration_medicine.dart';

/// Artwork of the second onboarding page: an explained prescription.
class PrescriptionIllustration extends StatelessWidget {
  const PrescriptionIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 358,
      height: 266,
      clipBehavior: Clip.antiAlias,
      decoration: illustrationCardDecoration(context, radius: 16),
      child: Stack(
        children: [
          Positioned(
            right: -18,
            bottom: -6,
            child: Icon(Icons.add, size: 150, color: context.colors.tintSoft),
          ),
          const Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                IllustrationHeader(),
                SizedBox(height: 14),
                IllustrationMedicine(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
