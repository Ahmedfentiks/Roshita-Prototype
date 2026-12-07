import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/settings/domain/entities/support_requests.dart';
import 'package:roshita/features/settings/presentation/manager/contact/contact_cubit.dart';
import 'package:roshita/features/settings/presentation/views/helpers/support_error_messages.dart';
import 'package:roshita/features/settings/presentation/views/helpers/show_success_dialog.dart';

/// The content of [ContactUsView].
class ContactUsViewBody extends StatefulWidget {
  const ContactUsViewBody({super.key});

  @override
  State<ContactUsViewBody> createState() => _ContactUsViewBodyState();
}

class _ContactUsViewBodyState extends State<ContactUsViewBody> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _subject = TextEditingController();
  final _message = TextEditingController();

  List<TextEditingController> get _controllers => [
    _name,
    _email,
    _subject,
    _message,
  ];

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _send() => context.read<ContactCubit>().send(
    ContactMessage(
      name: _name.text,
      email: _email.text,
      subject: _subject.text,
      body: _message.text,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    Widget field(
      String label,
      String hint,
      TextEditingController controller, {
      TextInputType? keyboardType,
      int maxLines = 1,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: AppTextField(
        label: label,
        hint: hint,
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        variant: AppTextFieldVariant.outlined,
        onChanged: (_) => context.read<ContactCubit>().reset(),
      ),
    );

    return BlocConsumer<ContactCubit, SubmissionState>(
      listener: (context, state) {
        if (state is SubmissionSuccess) {
          for (final controller in _controllers) {
            controller.clear();
          }
          showSuccessDialog(
            context,
            title: l10n.messageSentTitle,
            message: l10n.messageSentBody,
          );
        }
      },
      builder: (context, state) => ScrollableContent(
        children: [
          ScreenHeader(
            title: l10n.contactUs,
            subtitle: l10n.contactHeadline,
            onBack: () => context.popOrGo(AppRouter.homePath),
          ),
          const SizedBox(height: 28),
          Text(
            l10n.sendUsMessage,
            style: Styles.subtitleSemiBold.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          field(l10n.name, l10n.nameHint, _name),
          field(
            l10n.email,
            l10n.enterEmailHint,
            _email,
            keyboardType: TextInputType.emailAddress,
          ),
          field(l10n.subject, l10n.subjectHint, _subject),
          field(l10n.message, l10n.messageHint, _message, maxLines: 4),
          const SizedBox(height: 4),
          if (state is SubmissionFailure) ...[
            ErrorBanner(message: l10n.supportFailureMessage(state.failure)),
            const SizedBox(height: 10),
          ],
          PrimaryButton(
            label: l10n.sendMessage,
            isLoading: state is SubmissionLoading,
            onPressed: _send,
          ),
        ],
      ),
    );
  }
}
