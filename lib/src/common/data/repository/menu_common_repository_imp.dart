import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/entity/menu/faq_entity.dart';
import 'package:balacona/src/common/domain/entity/menu/contact_us_entity.dart';
import 'package:balacona/src/common/domain/entity/menu/static_page_type_enum.dart';
import 'package:balacona/src/common/domain/use_cases/menu/send_contact_us_message_use_case.dart';

import '../../domain/repository/menu_common_repository.dart';

@Injectable(
  as: MenuCommonRepository,
)
class MenuCommonRepositoryImp implements MenuCommonRepository {
  final DioHelper _apiHelper;

  MenuCommonRepositoryImp(
    this._apiHelper,
  );

  @override
  DomainServiceType<String> getStaticPageData(StaticPageTypeEnum type) async {
    return await failureCollect<String>(() async {
      final result = await _apiHelper.get(url: "static-pages/${type.key}");
      final String data = result['data'] ?? '';
      return Right(data);
    });
  }

  @override
  DomainServiceType<ContactUsEntity> getContactUsData() async {
    return await failureCollect<ContactUsEntity>(() async {
      final result = await _apiHelper.get(url: "static-pages/app-contacts");
      final data = result['data'];
      return Right(ContactUsEntity.fromJson(data));
    });
  }

  @override
  DomainServiceType<void> sendContactUsMessage(
      SendContactUsMessageParams params) async {
    return await failureCollect<void>(() async {
      await _apiHelper.post(url: "contacts", body: params.toMap);
      return const Right(null);
    });
  }

  @override
  DomainServiceType<List<FaqEntity>> getFaqList() async {
    return await failureCollect<List<FaqEntity>>(() async {
      final req = await _apiHelper.get(url: "faq");
      final reqData = req['data']["data"] as List;
      final List<FaqEntity> data =
          reqData.map((e) => FaqEntity.fromJson(e)).toList();
      return Right(data);
    });
  }
}
