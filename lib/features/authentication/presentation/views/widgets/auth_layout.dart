import 'package:flutter/material.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/core/widgets/circle_icon_button.dart';
import 'package:roshita/core/widgets/circle_back_button.dart';
import 'package:roshita/core/widgets/navy_theme.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';

/// Shared frame of the sign in, sign up and recovery screens.
class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, required this.children, this.showBack = true});

  final List<Widget> children;

  /// A screen with nothing before it keeps the space but hides the button.
  final bool showBack;

  @override
  Widget build(BuildContext context) =>
      NavyTheme(child: Builder(builder: _buildScaffold));

  Widget _buildScaffold(BuildContext context) {
    return AppScaffold(
      backgroundColor: context.colors.authBackground,
      body: ScrollableContent(
        children: [
          if (showBack)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: CircleBackButton(
                onPressed: () => context.popOrGo(AppRouter.loginPath),
              ),
            )
          else
            const SizedBox(height: CircleIconButton.size),
          ...children,
        ],
      ),
    );
  }
}
