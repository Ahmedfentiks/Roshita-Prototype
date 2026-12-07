import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

class PageDots extends StatelessWidget {
  const PageDots({super.key, required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final selected = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: selected ? 30 : 8,
          height: selected ? 9 : 8,
          decoration: BoxDecoration(
            color: selected ? context.colors.primary : context.colors.indicator,
            borderRadius: BorderRadius.circular(5),
          ),
        );
      }),
    );
  }
}
