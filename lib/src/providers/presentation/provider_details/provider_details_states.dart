import 'package:balacona/core/core.dart';
import 'package:balacona/src/providers/domain/entities/provider_details_entity.dart';
import 'package:equatable/equatable.dart';

class ProviderDetailsState extends Equatable {
  final Async<ProviderDetailsEntity?> providerDetails;
  final Async providerShare;
  final Async providerFavorite;
  const ProviderDetailsState({
    this.providerDetails = const Async.initial(),
    this.providerFavorite = const Async.initial(),
    this.providerShare = const Async.initial(),
  });
  factory ProviderDetailsState.initial() => const ProviderDetailsState();
  ProviderDetailsState copyWith({
    Async<ProviderDetailsEntity?>? providerDetails,
    Async? providerShare,
    Async? providerFavorite,
  }) =>
      ProviderDetailsState(
        providerDetails: providerDetails ?? this.providerDetails,
        providerShare: providerShare ?? this.providerShare,
        providerFavorite: providerFavorite ?? this.providerFavorite,
      );
  @override
  List<Object?> get props => [
        providerDetails,
        providerShare,
        providerFavorite,
      ];
}
