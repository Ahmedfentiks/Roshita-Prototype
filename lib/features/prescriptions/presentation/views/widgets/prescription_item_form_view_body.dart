import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/choice_pill.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/medications/domain/entities/drug.dart';
import 'package:roshita/features/medications/domain/entities/egyptian_product.dart';
import 'package:roshita/features/medications/presentation/manager/drug_search/drug_search_cubit.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_failure.dart';
import 'package:roshita/features/prescriptions/domain/helpers/prescription_rules.dart';
import 'package:roshita/features/prescriptions/presentation/views/helpers/prescription_labels.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/drug_search_results.dart';

/// The content of [PrescriptionItemFormView].
class PrescriptionItemFormViewBody extends StatefulWidget {
  const PrescriptionItemFormViewBody({super.key, this.initial});

  final PrescriptionItemDraft? initial;

  @override
  State<PrescriptionItemFormViewBody> createState() =>
      _PrescriptionItemFormViewBodyState();
}

class _PrescriptionItemFormViewBodyState
    extends State<PrescriptionItemFormViewBody> {
  late final _search = TextEditingController(
    text: widget.initial?.drugName ?? '',
  );
  late final _dose = TextEditingController(
    text: _number(widget.initial?.dosageAmount),
  );
  late final _unit = TextEditingController(text: widget.initial?.doseUnit);
  late final _frequency = TextEditingController(
    text: widget.initial?.frequency,
  );
  late final _route = TextEditingController(text: widget.initial?.route);
  late final _duration = TextEditingController(
    text: widget.initial?.durationDays?.toString(),
  );
  late final _quantity = TextEditingController(
    text: _number(widget.initial?.quantity),
  );
  late final _quantityUnit = TextEditingController(
    text: widget.initial?.quantityUnit,
  );
  late final _instructions = TextEditingController(
    text: widget.initial?.instructions,
  );

  /// The DrugBank drug chosen, if any.
  late ({String id, String name})? _drug = widget.initial?.drugBankId == null
      ? null
      : (id: widget.initial!.drugBankId!, name: widget.initial!.drugName);

  /// The Egyptian product chosen, if any. It is prescribed by its ID alone.
  late ({String id, String name, List<String> ingredients, bool allChecked})?
  _product = widget.initial?.egyptianProductId == null
      ? null
      : (
          id: widget.initial!.egyptianProductId!,
          name: widget.initial!.drugName,
          ingredients: widget.initial!.ingredients,
          // It was chosen before, with whatever its ingredients were.
          allChecked: true,
        );
  PrescriptionError? _error;

  static String _number(double? value) {
    if (value == null) return '';
    return value == value.roundToDouble() ? value.toStringAsFixed(0) : '$value';
  }

  List<TextEditingController> get _controllers => [
    _search,
    _dose,
    _unit,
    _frequency,
    _route,
    _duration,
    _quantity,
    _quantityUnit,
    _instructions,
  ];

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  static double? _parse(String text) =>
      double.tryParse(text.trim().replaceAll(',', '.'));

  void _save() {
    final draft = PrescriptionItemDraft(
      drugBankId: _drug?.id,
      egyptianProductId: _product?.id,
      ingredients: _product?.ingredients ?? const [],
      drugName: _drug?.name ?? _product?.name ?? _search.text.trim(),
      dosageAmount: _parse(_dose.text),
      doseUnit: _unit.text,
      frequency: _frequency.text,
      route: _route.text,
      durationDays: int.tryParse(_duration.text.trim()),
      quantity: _parse(_quantity.text),
      quantityUnit: _quantityUnit.text,
      instructions: _instructions.text,
    );
    final error = _duration.text.trim().isNotEmpty && draft.durationDays == null
        ? PrescriptionError.invalidDuration
        : _quantity.text.trim().isNotEmpty && draft.quantity == null
        ? PrescriptionError.invalidQuantity
        : PrescriptionRules.checkItem(draft);
    if (error != null) return setState(() => _error = error);
    Navigator.of(context).pop(draft);
  }

  void _choose(DrugSummary drug) {
    setState(() {
      _drug = (id: drug.drugBankId, name: drug.name);
      _product = null;
      _search.text = drug.name;
      _error = null;
    });
    FocusScope.of(context).unfocus();
  }

  void _chooseProduct(EgyptianProduct product) {
    setState(() {
      _product = (
        id: product.id,
        name: product.name,
        ingredients: [for (final item in product.ingredients) item.name],
        allChecked: product.allIngredientsResolved,
      );
      _drug = null;
      _search.text = product.name;
      _error = null;
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;

    Widget field(
      String label,
      TextEditingController controller, {
      String? hint,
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
        onChanged: (_) => setState(() => _error = null),
      ),
    );

    Widget suggestions(TextEditingController controller, List<String> values) =>
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final value in values)
                ChoicePill(
                  label: value,
                  selected: controller.text == value,
                  onTap: () => setState(() {
                    controller.text = value;
                    _error = null;
                  }),
                ),
            ],
          ),
        );

    return ScrollableContent(
      children: [
        ScreenHeader(
          title: widget.initial == null
              ? l10n.addMedication
              : l10n.editMedication,
          onBack: () => Navigator.of(context).pop(),
        ),
        const SizedBox(height: 24),
        AppTextField(
          label: l10n.medicationLabel,
          hint: l10n.searchDrugBankHint,
          controller: _search,
          prefixIcon: Icons.search,
          variant: AppTextFieldVariant.outlined,
          onChanged: (value) {
            setState(() {
              _drug = null;
              _product = null;
              _error = null;
            });
            context.read<DrugSearchCubit>().search(value);
          },
        ),
        const SizedBox(height: 8),
        if (_drug case final drug?)
          InfoNote(text: l10n.drugBankMatched(drug.id))
        else if (_product case final product?)
          InfoNote(
            text: [
              l10n.activeIngredients(product.ingredients.join(', ')),
              if (!product.allChecked) l10n.ingredientsNotAllChecked,
            ].join('\n'),
          )
        else
          DrugSearchResults(
            onChosen: _choose,
            onProductChosen: _chooseProduct,
            query: _search.text.trim(),
          ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: field(
                l10n.doseAmount,
                _dose,
                hint: '500',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: field(l10n.doseUnitLabel, _unit, hint: 'mg')),
          ],
        ),
        suggestions(_unit, const ['mg', 'mcg', 'g', 'ml', 'tablet', 'capsule']),
        field(l10n.frequencyFieldLabel, _frequency, hint: l10n.frequencyHint),
        suggestions(_frequency, [
          l10n.frequencyOnceDaily,
          l10n.frequencyTwiceDaily,
          l10n.frequencyEvery8Hours,
          l10n.frequencyEvery6Hours,
        ]),
        field(l10n.routeLabel, _route, hint: l10n.routeOral),
        suggestions(_route, [
          l10n.routeOral,
          l10n.routeTopical,
          l10n.routeInhaled,
          l10n.routeInjection,
        ]),
        field(
          l10n.durationDaysLabel,
          _duration,
          hint: '7',
          keyboardType: TextInputType.number,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: field(
                l10n.quantityLabel,
                _quantity,
                hint: '21',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: field(
                l10n.quantityUnitLabel,
                _quantityUnit,
                hint: 'capsule',
              ),
            ),
          ],
        ),
        field(l10n.instructionsTitle, _instructions, maxLines: 3),
        if (_error case final error?) ...[
          ErrorBanner(
            message: l10n.prescriptionFailureMessage(
              PrescriptionFailure(error),
            ),
          ),
          const SizedBox(height: 10),
        ],
        PrimaryButton(label: l10n.save, onPressed: _save),
        const SizedBox(height: 8),
        Text(
          l10n.unverifiedDrugNote,
          style: Styles.smallParagraphRegular.copyWith(color: colors.textMuted),
        ),
      ],
    );
  }
}
