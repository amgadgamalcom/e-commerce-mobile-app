import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/entity/menu/faq_entity.dart';
import 'package:balacona/src/common/domain/entity/menu/contact_us_entity.dart';
import 'package:balacona/src/common/domain/entity/menu/static_page_type_enum.dart';
import 'package:balacona/src/common/domain/use_cases/menu/send_contact_us_message_use_case.dart';

abstract class MenuCommonRepository {
  DomainServiceType<String> getStaticPageData(StaticPageTypeEnum type);
  DomainServiceType<ContactUsEntity> getContactUsData();
  DomainServiceType<List<FaqEntity>> getFaqList();
  DomainServiceType<void> sendContactUsMessage(
      SendContactUsMessageParams params);
}
