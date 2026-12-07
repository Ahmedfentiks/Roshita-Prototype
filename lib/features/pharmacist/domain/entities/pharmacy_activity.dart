import 'package:equatable/equatable.dart';

/// The pharmacist's own figures for one business day.
class DailyDashboard extends Equatable {
  const DailyDashboard({
    this.prescriptionsCreated = 0,
    this.uniqueRegisteredPatients = 0,
  });

  final int prescriptionsCreated;
  final int uniqueRegisteredPatients;

  @override
  List<Object?> get props => [
    prescriptionsCreated,
    uniqueRegisteredPatients,
  ];
}
