import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';

class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actions = const [],
    this.content,
  });

  final Widget icon;
  final String title;
  final String message;

  /// Something between the message and the buttons, such as a field.
  final Widget? content;

  /// Buttons laid out side by side under the message.
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Dialog(
      backgroundColor: colors.popup,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 358),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: IconButton(
                  tooltip: context.l10n.close,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close, size: 18),
                  style: IconButton.styleFrom(
                    backgroundColor: colors.tint,
                    foregroundColor: colors.textSecondary,
                    fixedSize: const Size.square(32),
                    minimumSize: const Size.square(32),
                    padding: EdgeInsets.zero,
                  ),
                ),
              ),
              icon,
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Styles.subtitleSemiBold.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              SizedBox(height: actions.isEmpty ? 16 : 4),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Styles.paragraphRegular.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              if (content != null) ...[const SizedBox(height: 12), content!],
              if (actions.isEmpty)
                const SizedBox(height: 40)
              else ...[
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      for (final (index, action) in actions.indexed) ...[
                        if (index > 0) const SizedBox(width: 24),
                        Expanded(child: action),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
