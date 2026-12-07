import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';

class TakenBetween extends StatelessWidget {
  const TakenBetween({super.key, required this.medication});

  final Medication medication;

  @override
  Widget build(BuildContext context) {
    final style = Styles.smallParagraphRegular.copyWith(
      color: context.colors.textMuted,
    );
    final start = medication.startedOn;
    final end = medication.endsOn;
    if (end == null) {
      return Text(context.formatDate(start), style: style);
    }
    return Wrap(
      spacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        // The year is only repeated when the two dates differ in it.
        Text(
          start.year == end.year
              ? context.formatDayMonth(start)
              : context.formatDate(start),
          style: style,
        ),
        CircleAvatar(radius: 3, backgroundColor: context.colors.textMuted),
        Text(context.formatDate(end), style: style),
      ],
    );
  }
}
