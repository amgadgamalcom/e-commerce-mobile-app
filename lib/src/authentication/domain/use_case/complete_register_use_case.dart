import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../../../core/utils/mixins/params.dart' show Params;
import '../repository/authentication_repository.dart';

class CompleteRegisterUseCase  extends IUseCase<Unit, CompleteRegisterParams> {
  final AuthenticationRepository _repository;

  CompleteRegisterUseCase({required AuthenticationRepository repository}) : _repository = repository;
  @override
  Future<Either<Failure, Unit>> call(CompleteRegisterParams params)=> _repository.completeRegister(params);
} 

class CompleteRegisterParams with Params  {
  @override
  Map<String, dynamic> get toMap => throw UnimplementedError(); 

}