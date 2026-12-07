import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/settings/presentation/views/helpers/show_confirm_dialog.dart';

Future<void> showLogoutDialog(BuildContext context) async {
  final session = context.read<SessionCubit>();
  final router = GoRouter.of(context);
  final confirmed = await showConfirmDialog(
    context,
    iconAsset: AssetsData.logoutIcon,
    title: context.l10n.logOut,
    message: context.l10n.logOutMessage,
    confirmLabel: context.l10n.logOut,
  );
  if (!confirmed) return;
  await session.logout();
  router.go(AppRouter.loginPath);
}
