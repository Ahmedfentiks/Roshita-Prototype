import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';

class ChatInputBar extends StatefulWidget {
  const ChatInputBar({
    super.key,
    required this.hint,
    required this.enabled,
    required this.onSend,
  });

  final String hint;

  /// False while a reply is pending; the draft is kept.
  final bool enabled;
  final ValueChanged<String> onSend;

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _send() {
    final text = _input.text.trim();
    if (!widget.enabled || text.isEmpty) return;
    widget.onSend(text);
    _input.clear();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    Widget action(String asset, String tooltip, VoidCallback? onPressed) =>
        IconButton(
          tooltip: tooltip,
          onPressed: onPressed,
          icon: SvgPicture.asset(
            asset,
            matchTextDirection: true,
            width: 22,
            height: 22,
            colorFilter: ColorFilter.mode(colors.accent, BlendMode.srcIn),
          ),
        );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      child: AppCard(
        radius: 24,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Row(
          children: [
            action(
              AssetsData.chatAddIcon,
              context.l10n.attach,
              context.showComingSoon,
            ),
            Expanded(
              child: TextField(
                controller: _input,
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _send(),
                style: Styles.paragraphRegular.copyWith(
                  color: colors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: widget.hint,
                  hintStyle: Styles.paragraphRegular.copyWith(
                    color: colors.textMuted,
                  ),
                  isDense: true,
                  filled: true,
                  fillColor: colors.tint,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 8,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(22),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            action(
              AssetsData.chatSendIcon,
              context.l10n.send,
              widget.enabled ? _send : null,
            ),
          ],
        ),
      ),
    );
  }
}
