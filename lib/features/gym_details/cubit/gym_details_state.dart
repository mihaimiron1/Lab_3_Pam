import 'package:equatable/equatable.dart';
import 'package:fitness_app/data/models/gym_details_page_data.dart';

enum GymDetailsStatus { loading, success, error }

class GymDetailsState extends Equatable {
  const GymDetailsState({
    this.status = GymDetailsStatus.loading,
    this.page,
    this.descriptionExpanded = false,
    this.reserved = false,
    this.errorMessage,
  });

  final GymDetailsStatus status;
  final GymDetailsPageData? page;
  final bool descriptionExpanded;
  final bool reserved;
  final String? errorMessage;

  /// [errorMessage] is cleared unless it is passed again.
  GymDetailsState copyWith({
    GymDetailsStatus? status,
    GymDetailsPageData? page,
    bool? descriptionExpanded,
    bool? reserved,
    String? errorMessage,
  }) {
    return GymDetailsState(
      status: status ?? this.status,
      page: page ?? this.page,
      descriptionExpanded: descriptionExpanded ?? this.descriptionExpanded,
      reserved: reserved ?? this.reserved,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    page,
    descriptionExpanded,
    reserved,
    errorMessage,
  ];
}
