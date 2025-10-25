import 'package:balacona/core/core.dart';
import 'package:balacona/src/events/domain/repository/events_repo.dart';

class ToggleFavoriteEventUseCase extends IUseCase<String, int> {
  final EventsRepo _repo;
  ToggleFavoriteEventUseCase(this._repo);
  @override
  DomainServiceType<String> call(int eventID) async {
    return await _repo.toggleFavorite(eventID);
  }
}
