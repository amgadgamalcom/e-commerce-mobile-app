import 'package:balacona/core/core.dart';
import 'package:balacona/src/events/domain/entities/event_details_entity.dart';
import 'package:balacona/src/events/domain/repository/events_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetEventDetailsUseCase extends IUseCase<EventDetailsEntity, int> {
  final EventsRepo _repo;
  GetEventDetailsUseCase(this._repo);
  @override
  Future<Either<Failure, EventDetailsEntity>> call(int eventID) async {
    return await _repo.getData(eventID);
  }
}
