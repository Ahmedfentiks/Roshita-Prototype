import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/user_avatar.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/copyable_id.dart';
import 'package:roshita/features/patient_profile/presentation/views/widgets/id_section_card.dart';

/// The content of [PatientIdView].
class PatientIdViewBody extends StatelessWidget {
  /// Reads the code from the surrounding `LoadCubit<String>`.
  const PatientIdViewBody({super.key, required this.patientId});

  /// The patient's ID: the one doctors are given and the code holds.
  final String patientId;

  Future<void> _copy(BuildContext context, String value, String said) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (context.mounted) context.showMessage(said);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final user = context.watch<SessionCubit>().state.user;

    return ScrollableContent(
      // The code is read from the server.
      onRefresh: context.read<LoadCubit<String>>().load,
      children: [
        ScreenHeader(
          title: l10n.yourId,
          onBack: () => context.popOrGo(AppRouter.homePath),
        ),
        const SizedBox(height: 16),
        Center(child: UserAvatar(size: 80, imagePath: user?.avatarPath)),
        const SizedBox(height: 8),
        Text(
          user?.fullName ?? '',
          textAlign: TextAlign.center,
          style: Styles.subtitleSemiBold.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 20),
        // One ID: a doctor is given it, a pharmacist scans it as the code.
        IdSectionCard(
          icon: Icons.badge_outlined,
          title: l10n.patientId,
          note: l10n.shareIdNote,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // No code is drawn until the real one is here.
              LoadStateView<String>(
                shape: LoadingShape.code,
                builder: (context, code) => Center(
                  // Scanners need dark modules on a light ground in either
                  // theme.
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: colors.tintSoft),
                    ),
                    child: QrImageView(
                      data: code,
                      size: 180,
                      padding: EdgeInsets.zero,
                      semanticsLabel: l10n.patientQrCode,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              CopyableId(
                copyLabel: l10n.copyId,
                onCopy: () => _copy(context, patientId, l10n.idCopied),
                child: SelectableText(
                  patientId,
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.center,
                  style: Styles.smallParagraphRegular.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        RecordCard(
          leading: const IconBadge(
            icon: AppIconData(Icons.verified_user_outlined),
            size: 44,
            iconSize: 24,
          ),
          title: l10n.pharmacistAccess,
          lines: [l10n.pharmacistAccessHint],
          onTap: () => context.push(AppRouter.myPharmacistsPath),
        ),
      ],
    );
  }
}
