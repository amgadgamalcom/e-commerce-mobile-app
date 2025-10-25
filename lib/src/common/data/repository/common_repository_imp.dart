import 'package:balacona/src/common/domain/use_cases/send_rate_use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/entity/country_entity.dart';
import 'package:balacona/src/common/domain/entity/educational_stage_entity.dart';
import 'package:balacona/src/common/domain/entity/educational_subject_entity.dart';
import 'package:balacona/src/common/domain/entity/educational_year_entity.dart';
import 'package:balacona/src/common/domain/entity/language_entity.dart';
import 'package:balacona/src/common/domain/entity/specialization_entity.dart';
import 'package:balacona/src/common/domain/repository/common_repository.dart';

@Injectable(as: CommonRepository)
class CommonRepositoryImp implements CommonRepository {
  final DioHelper _dioHelper;

  const CommonRepositoryImp(this._dioHelper);

  @override
  DomainServiceType<List<CountryEntity>> getCountries() async {
    return await failureCollect(
      () async {
        final response = await _dioHelper.get(url: 'static-pages/countries');
        final List date = response['data'] ?? [];
        final List<CountryEntity> countries =
            date.map((e) => CountryEntity.fromJson(e)).toList();
        return Right(countries);
      },
    );
  }

  @override
  DomainServiceType<List<EducationalStageEntity>> getEducationalStages() async {
    return await failureCollect(
      () async {
        final response =
            await _dioHelper.get(url: 'static-pages/academic-stages');
        final List date = response['data'] ?? [];
        final List<EducationalStageEntity> educationalStages =
            date.map((e) => EducationalStageEntity.fromJson(e)).toList();
        return Right(educationalStages);
      },
    );
  }

  @override
  DomainServiceType<List<EducationalSubjectEntity>>
      getEducationalSubject() async {
    return await failureCollect(
      () async {
        final response =
            await _dioHelper.get(url: 'static-pages/academic-stages');
        final List date = response['data'] ?? [];
        final List<EducationalSubjectEntity> educationalSubjects =
            date.map((e) => EducationalSubjectEntity.fromJson(e)).toList();
        return Right(educationalSubjects);
      },
    );
  }

  @override
  DomainServiceType<List<EducationalYearEntity>> getEducationalYears(
      int stageId) async {
    return await failureCollect(
      () async {
        final response =
            await _dioHelper.get(url: 'static-pages/academic-years/$stageId');
        final List date = response['data'] ?? [];
        final List<EducationalYearEntity> educationalYears =
            date.map((e) => EducationalYearEntity.fromJson(e)).toList();
        return Right(educationalYears);
      },
    );
  }

  @override
  DomainServiceType<List<LanguageEntity>> getLanguages() async {
    return await failureCollect(
      () async {
        final response = await _dioHelper.get(url: 'static-pages/languages');
        final List date = response['data'] ?? [];
        final List<LanguageEntity> languages =
            date.map((e) => LanguageEntity.fromJson(e)).toList();
        return Right(languages);
      },
    );
  }

  @override
  DomainServiceType<List<SpecializationEntity>> getSpecializations() async {
    return await failureCollect(
      () async {
        final response =
            await _dioHelper.get(url: 'static-pages/specializations');
        final List date = response['data'] ?? [];
        final List<SpecializationEntity> specializations =
            date.map((e) => SpecializationEntity.fromJson(e)).toList();
        return Right(specializations);
      },
    );
  }

  @override
  DomainServiceType<Unit> sendRate(RateParams params) async {
    return await failureCollect(
      () async {
        final String url;
        switch (params.type) {
          case RateParamsEnum.user:
            url = 'home-page/providers/${params.id}/add-comment';
            break;
          case RateParamsEnum.app:
            url = 'app-review';
            break;
          case RateParamsEnum.orderEvent:
            url = 'festivals/${params.id}/add-comment';
            break;
          case RateParamsEnum.orderProduct:
            url = 'festivals/${params.id}/add-comment';
            break;
        }
        await _dioHelper.post(
          url: url,
          body: params.toJson(),
        );
        return const Right(unit);
      },
    );
  }
}
