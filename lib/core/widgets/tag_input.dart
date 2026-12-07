import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_text_field.dart';

/// A field that adds free text entries as removable tags.
class TagInput extends StatefulWidget {
  const TagInput({
    super.key,
    required this.hint,
    required this.items,
    required this.onAdd,
    required this.onRemove,
    this.icon = Icons.search,
  });

  final String hint;
  final List<String> items;

  /// Returns whether the entry was accepted. A refused one stays in the field
  /// to be corrected.
  final bool Function(String value) onAdd;
  final ValueChanged<String> onRemove;
  final IconData icon;

  @override
  State<TagInput> createState() => _TagInputState();
}

class _TagInputState extends State<TagInput> {
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _add() {
    if (widget.onAdd(_input.text)) setState(_input.clear);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final typed = _input.text.trim();
    final style = Styles.paragraphRegular.copyWith(color: colors.accent);
    final shape = StadiumBorder(side: BorderSide(color: colors.accent));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          hint: widget.hint,
          controller: _input,
          prefixIcon: widget.icon,
          textInputAction: TextInputAction.done,
          variant: AppTextFieldVariant.pill,
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) => _add(),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final item in widget.items)
              InputChip(
                label: Text(item),
                labelStyle: style,
                backgroundColor: colors.tint,
                shape: shape,
                deleteIcon: const Icon(Icons.close, size: 16),
                deleteIconColor: colors.accent,
                deleteButtonTooltipMessage: context.l10n.removeItem(item),
                onDeleted: () => widget.onRemove(item),
              ),
            if (typed.isNotEmpty)
              ActionChip(
                avatar: Icon(Icons.add, size: 16, color: colors.accent),
                label: Text(typed),
                labelStyle: style,
                backgroundColor: colors.surface,
                shape: shape,
                onPressed: _add,
              ),
          ],
        ),
      ],
    );
  }
}
