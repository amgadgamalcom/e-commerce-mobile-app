import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/entity/country_entity.dart';
import 'package:balacona/src/common/domain/entity/educational_stage_entity.dart';
import 'package:balacona/src/common/domain/entity/educational_subject_entity.dart';
import 'package:balacona/src/common/domain/entity/educational_year_entity.dart';
import 'package:balacona/src/common/domain/entity/language_entity.dart';
import 'package:balacona/src/common/domain/entity/specialization_entity.dart';
import 'package:balacona/src/common/domain/use_cases/send_rate_use_case.dart';
import 'package:dartz/dartz.dart';

abstract class CommonRepository {
  DomainServiceType<List<CountryEntity>> getCountries();
  DomainServiceType<List<LanguageEntity>> getLanguages();
  DomainServiceType<List<SpecializationEntity>> getSpecializations();
  DomainServiceType<List<EducationalStageEntity>> getEducationalStages();
  DomainServiceType<List<EducationalYearEntity>> getEducationalYears(
      int stageId);
  DomainServiceType<List<EducationalSubjectEntity>> getEducationalSubject();
  DomainServiceType<Unit> sendRate(RateParams params);
}
