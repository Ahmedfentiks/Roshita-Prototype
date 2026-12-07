import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/circle_icon_button.dart';

/// Opens a role's search screen from a page header.
class SearchButton extends StatelessWidget {
  const SearchButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return CircleIconButton(
      icon: Icons.search,
      tooltip: context.l10n.search,
      onPressed: onPressed,
    );
  }
}
