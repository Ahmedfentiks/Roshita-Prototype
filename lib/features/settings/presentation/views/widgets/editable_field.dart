import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_text_field.dart';

/// A field that stays read only until its pencil button is tapped.
class EditableField extends StatefulWidget {
  const EditableField({
    super.key,
    required this.label,
    required this.controller,
    required this.onChanged,
    this.hint,
    this.obscureText = false,
    this.keyboardType,
  });

  final String label;
  final String? hint;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final bool obscureText;
  final TextInputType? keyboardType;

  @override
  State<EditableField> createState() => _EditableFieldState();
}

class _EditableFieldState extends State<EditableField> {
  final _focus = FocusNode();
  bool _editing = false;

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  void _startEditing() {
    setState(() => _editing = true);
    _focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: widget.label,
      hint: widget.hint,
      controller: widget.controller,
      focusNode: _focus,
      readOnly: !_editing,
      obscureText: widget.obscureText,
      keyboardType: widget.keyboardType,
      onChanged: widget.onChanged,
      suffix: IconButton(
        tooltip: '${context.l10n.edit} ${widget.label}',
        onPressed: _startEditing,
        icon: Icon(Icons.edit_outlined, size: 18, color: context.colors.accent),
      ),
    );
  }
}
