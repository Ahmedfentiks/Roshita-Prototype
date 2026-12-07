import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

/// The horizontal progress of a multi step task.
class StepIndicator extends StatelessWidget {
  const StepIndicator({super.key, required this.labels, required this.current});

  final List<String> labels;

  /// Index of the step in progress. Earlier steps are done.
  final int current;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    Widget connector({required bool visible, required bool done}) {
      final color = done ? colors.primary : colors.tintSoft;
      return Expanded(
        child: Container(
          height: 2,
          color: visible ? color : Colors.transparent,
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, label) in labels.indexed)
          Expanded(
            child: Semantics(
              selected: index == current,
              child: Column(
                children: [
                  Row(
                    children: [
                      connector(visible: index > 0, done: index <= current),
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: index <= current
                            ? colors.primary
                            : colors.tintSoft,
                        child: index < current
                            ? Icon(
                                Icons.check,
                                size: 18,
                                color: colors.onPrimary,
                              )
                            : Text(
                                '${index + 1}',
                                style: Styles.captionSemiBold.copyWith(
                                  color: index == current
                                      ? colors.onPrimary
                                      : colors.textMuted,
                                ),
                              ),
                      ),
                      connector(
                        visible: index < labels.length - 1,
                        done: index < current,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: Styles.caption.copyWith(
                      color: index == current
                          ? colors.accent
                          : colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
