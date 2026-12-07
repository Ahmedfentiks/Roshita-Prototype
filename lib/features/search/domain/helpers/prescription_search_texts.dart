import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

/// What a prescription can be found by.
Iterable<String?> prescriptionSearchTexts(Prescription prescription) => [
  'RX-${prescription.id}',
  prescription.patientName,
  prescription.doctorName,
  for (final item in prescription.items) ...[
    item.prescribedDrugName,
    item.drugBankName,
  ],
];
