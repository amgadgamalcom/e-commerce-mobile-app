// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../material/paginated_scroll_view/data/repositories/pagination_repo_impl.dart'
    as _i625;
import '../../material/paginated_scroll_view/domain/repositories/pagination_repo.dart'
    as _i173;
import '../../src/authentication/data/repository/authentication_repository_imp.dart'
    as _i469;
import '../../src/authentication/domain/repository/authentication_repository.dart'
    as _i300;
import '../../src/authentication/domain/use_case/can_update_email_use_case.dart'
    as _i52;
import '../../src/authentication/domain/use_case/can_update_phone_use_case.dart'
    as _i439;
import '../../src/authentication/domain/use_case/delete_account_use_case.dart'
    as _i447;
import '../../src/authentication/domain/use_case/forgot_password_use_case.dart'
    as _i815;
import '../../src/authentication/domain/use_case/login_use_case.dart' as _i493;
import '../../src/authentication/domain/use_case/logout_use_case.dart' as _i287;
import '../../src/authentication/domain/use_case/register_use_case.dart'
    as _i975;
import '../../src/authentication/domain/use_case/resend_otp_use_case.dart'
    as _i400;
import '../../src/authentication/domain/use_case/reset_password_use_case.dart'
    as _i738;
import '../../src/authentication/domain/use_case/update_name_use_case.dart'
    as _i467;
import '../../src/authentication/domain/use_case/update_phone_use_case.dart'
    as _i721;
import '../../src/authentication/domain/use_case/verify_otp_use_case.dart'
    as _i902;
import '../../src/cart/data/repo/cart_repo_impl.dart' as _i825;
import '../../src/cart/domain/repo/cart_repo.dart' as _i986;
import '../../src/cart/domain/use_cases/complete_order_use_case.dart' as _i882;
import '../../src/cart/domain/use_cases/delete_product_cart_use_case.dart'
    as _i235;
import '../../src/cart/domain/use_cases/get_cart_data_use_case.dart' as _i733;
import '../../src/cart/domain/use_cases/update_product_cart_use_case.dart'
    as _i719;
import '../../src/common/data/repository/common_repository_imp.dart' as _i867;
import '../../src/common/data/repository/menu_common_repository_imp.dart'
    as _i294;
import '../../src/common/domain/repository/common_repository.dart' as _i92;
import '../../src/common/domain/repository/menu_common_repository.dart'
    as _i646;
import '../../src/common/domain/use_cases/get_countries_use_case.dart' as _i220;
import '../../src/common/domain/use_cases/get_educational_stage_use_case.dart'
    as _i693;
import '../../src/common/domain/use_cases/get_educational_subject_use_case.dart'
    as _i699;
import '../../src/common/domain/use_cases/get_educational_years_use_case.dart'
    as _i635;
import '../../src/common/domain/use_cases/get_languages_use_case.dart' as _i513;
import '../../src/common/domain/use_cases/get_specializations_use_case.dart'
    as _i990;
import '../../src/common/domain/use_cases/menu/get_contact_us_data_use_case.dart'
    as _i268;
import '../../src/common/domain/use_cases/menu/get_faq_use_case.dart' as _i758;
import '../../src/common/domain/use_cases/menu/get_static_data_use_case.dart'
    as _i573;
import '../../src/common/domain/use_cases/menu/send_contact_us_message_use_case.dart'
    as _i45;
import '../../src/common/domain/use_cases/send_rate_use_case.dart' as _i303;
import '../../src/events/data/repo/events_repo_impl.dart' as _i41;
import '../../src/events/domain/repository/events_repo.dart' as _i295;
import '../../src/events/domain/use_cases/get_event_details_use_case.dart'
    as _i512;
import '../../src/google_maps/data/data_sources/maps_data_source.dart' as _i401;
import '../../src/google_maps/data/repository/maps_repository_imp.dart'
    as _i683;
import '../../src/google_maps/domain/repository/maps_repository.dart' as _i410;
import '../../src/google_maps/domain/use_cases/google_maps_api/get_location_address_use_case.dart'
    as _i532;
import '../../src/google_maps/domain/use_cases/google_maps_api/get_maps_place_details_use_case.dart'
    as _i10;
import '../../src/google_maps/domain/use_cases/google_maps_api/get_maps_search_suggestions_use_case.dart'
    as _i659;
import '../../src/google_maps/domain/use_cases/location/enable_gps_and_handle_premistion.dart'
    as _i923;
import '../../src/google_maps/domain/use_cases/location/get_current_user_location.dart'
    as _i314;
import '../../src/google_maps/presentation/location_cubit/location_cubit.dart'
    as _i349;
import '../../src/home/data/repository/home_repo_impl.dart' as _i389;
import '../../src/home/domain/repository/home_page_repo.dart' as _i695;
import '../../src/home/domain/use_cases/get_home_data_use_case.dart' as _i245;
import '../../src/home/domain/use_cases/send_location_use_case.dart' as _i35;
import '../../src/notifications/data/data_sources/notification_data_source.dart'
    as _i529;
import '../../src/notifications/data/repository/notification_repository_imp.dart'
    as _i1047;
import '../../src/notifications/domain/repository/notification_repository.dart'
    as _i209;
import '../../src/notifications/domain/use_cases/get_notifications_use_case.dart'
    as _i23;
import '../../src/notifications/domain/use_cases/mark_all_notifications_as_read_use_case.dart'
    as _i366;
import '../../src/notifications/domain/use_cases/mark_notification_as_read_use_case.dart'
    as _i1016;
import '../../src/offers/data/repository/offers_repo_impl.dart' as _i509;
import '../../src/offers/domain/repository/offers_repo.dart' as _i933;
import '../../src/offers/domain/use_cases/get_offer_details_use_case.dart'
    as _i159;
import '../../src/offers/domain/use_cases/get_offer_package_details_use_case.dart'
    as _i1;
import '../../src/offers/domain/use_cases/get_offer_status_use_case.dart'
    as _i170;
import '../../src/offers/domain/use_cases/subscribe_now_use_case.dart' as _i68;
import '../../src/orders/data/repo/order_repo_impl.dart' as _i868;
import '../../src/orders/domain/repo/order_repo.dart' as _i135;
import '../../src/orders/domain/use_cases/get_order_by_id.dart' as _i382;
import '../../src/orders/presentation/order_details/events/product_order_by_id_cubit.dart'
    as _i994;
import '../../src/products/data/repos/product_repo_impl.dart' as _i148;
import '../../src/products/domain/repos/product_repo.dart' as _i235;
import '../../src/products/domain/use_cases/add_to_card_use_case.dart' as _i793;
import '../../src/products/domain/use_cases/get_product_details_use_case.dart'
    as _i428;
import '../../src/products/domain/use_cases/get_products_filter_use_case.dart'
    as _i120;
import '../../src/products/domain/use_cases/get_system_provider_use_case.dart'
    as _i395;
import '../../src/products/domain/use_cases/toggle_favorite_use_case.dart'
    as _i914;
import '../../src/providers/data/repositories/providers_repo_impl.dart'
    as _i492;
import '../../src/providers/domain/repositories/providers_repository.dart'
    as _i335;
import '../../src/providers/domain/use_cases/get_provider_details_use_case.dart'
    as _i165;
import '../../src/providers/domain/use_cases/get_providers_use_case.dart'
    as _i342;
import '../../src/providers/domain/use_cases/share_provider_use_case.dart'
    as _i90;
import '../../src/providers/domain/use_cases/toggle_provider_favorite_use_case.dart'
    as _i232;
import '../../src/wallet/data/repository/wallet_repository_imp.dart' as _i514;
import '../../src/wallet/domain/repository/wallet_repository.dart' as _i46;
import '../../src/wallet/domain/use_case/charage_wallet_use_case.dart' as _i125;
import '../../src/wallet/domain/use_case/get_transactions_use_case.dart'
    as _i462;
import '../../src/wallet/domain/use_case/withdraw_balance_use_case.dart'
    as _i751;
import '../core.dart' as _i351;
import '../data/data_source/language_cache_date_source.dart' as _i203;
import '../data/data_source/secure_storage_data_source.dart' as _i177;
import '../data/repository/language_cache_repository_imp.dart' as _i361;
import '../data/repository/secure_storage_repository_imp.dart' as _i526;
import '../data/repository/theme_repository_imp.dart' as _i715;
import '../domain/repository/theme_repository.dart' as _i984;
import 'di.dart' as _i913;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.factory<_i361.Dio>(() => registerModule.dio);
    await gh.factoryAsync<_i351.DioHelper>(
      () => _i351.DioHelper().create(),
      preResolve: true,
    );
    gh.factory<_i351.GetIsUserAuthenticatedUseCase>(
        () => _i351.GetIsUserAuthenticatedUseCase());
    gh.factory<_i923.EnableGpsAndHandlePermissionUseCase>(
        () => _i923.EnableGpsAndHandlePermissionUseCase());
    gh.factory<_i349.LocationCubit>(() => _i349.LocationCubit());
    gh.factory<_i335.ProvidersRepository>(
        () => _i492.ProvidersRepoImpl(gh<_i351.DioHelper>()));
    gh.factory<_i986.CartRepo>(() => _i825.CartRepoImpl(gh<_i351.DioHelper>()));
    gh.factory<_i295.EventsRepo>(
        () => _i41.EventsRepoImpl(gh<_i351.DioHelper>()));
    gh.factory<_i984.ThemeRepository>(() => _i715.ThemeRepositoryImp());
    gh.lazySingleton<_i135.OrderRepo>(() => _i868.OrderRepoImpl());
    gh.factory<_i695.HomePageRepo>(
        () => _i389.HomeRepoImpl(gh<_i351.DioHelper>()));
    gh.factory<_i529.NotificationDataSource>(
        () => _i529.NotificationDataSourceImp(gh<_i351.DioHelper>()));
    gh.factory<_i203.LanguageCacheDateSource>(
        () => _i203.LanguageCacheDateSourceImp());
    gh.factory<_i401.MapsDataSource>(() => _i401.MapsDataSourceImpl());
    gh.factory<_i882.CompleteOrderUseCase>(
        () => _i882.CompleteOrderUseCase(gh<_i986.CartRepo>()));
    gh.factory<_i719.UpdateProductCartUseCase>(
        () => _i719.UpdateProductCartUseCase(gh<_i986.CartRepo>()));
    gh.factory<_i35.SendLocationUseCase>(
        () => _i35.SendLocationUseCase(repository: gh<_i695.HomePageRepo>()));
    gh.factory<_i245.GetHomeDataUseCase>(
        () => _i245.GetHomeDataUseCase(repository: gh<_i695.HomePageRepo>()));
    gh.factory<_i646.MenuCommonRepository>(
        () => _i294.MenuCommonRepositoryImp(gh<_i351.DioHelper>()));
    gh.factory<_i758.GetFaqUseCase>(
        () => _i758.GetFaqUseCase(gh<_i646.MenuCommonRepository>()));
    gh.factory<_i268.GetContactUsDataUseCase>(
        () => _i268.GetContactUsDataUseCase(gh<_i646.MenuCommonRepository>()));
    gh.factory<_i573.GetStaticDataUseCase>(
        () => _i573.GetStaticDataUseCase(gh<_i646.MenuCommonRepository>()));
    gh.factory<_i45.SendContactUsMessageUseCase>(() =>
        _i45.SendContactUsMessageUseCase(gh<_i646.MenuCommonRepository>()));
    gh.factory<_i933.OffersRepo>(
        () => _i509.OffersRepoImpl(gh<_i351.DioHelper>()));
    gh.factory<_i177.SecureStorageDataSource>(
        () => _i177.SecureStorageDataSourceImpl());
    gh.factory<_i235.ProductRepo>(
        () => _i148.ProductRepoImpl(gh<_i351.DioHelper>()));
    gh.factory<_i90.ShareProviderUseCase>(
        () => _i90.ShareProviderUseCase(gh<_i335.ProvidersRepository>()));
    gh.factory<_i165.GetProviderDetailsUseCase>(
        () => _i165.GetProviderDetailsUseCase(gh<_i335.ProvidersRepository>()));
    gh.factory<_i165.GetCenterDetailsUseCase>(
        () => _i165.GetCenterDetailsUseCase(gh<_i335.ProvidersRepository>()));
    gh.factory<_i232.ToggleProviderFavoriteUseCase>(() =>
        _i232.ToggleProviderFavoriteUseCase(gh<_i335.ProvidersRepository>()));
    gh.lazySingleton<_i382.GetProductOrderByIdUseCase>(
        () => _i382.GetProductOrderByIdUseCase(gh<_i135.OrderRepo>()));
    gh.factory<_i92.CommonRepository>(
        () => _i867.CommonRepositoryImp(gh<_i351.DioHelper>()));
    gh.factory<_i209.NotificationRepository>(() =>
        _i1047.NotificationRepositoryImp(gh<_i529.NotificationDataSource>()));
    gh.factory<_i173.PaginationRepository>(
        () => _i625.PaginationRepoImpl(gh<_i351.DioHelper>()));
    gh.factory<_i120.GetProductsFilterUseCase>(
        () => _i120.GetProductsFilterUseCase(gh<_i235.ProductRepo>()));
    gh.factory<_i351.LanguageCacheRepository>(() =>
        _i361.LanguageCacheRepositoryImp(gh<_i203.LanguageCacheDateSource>()));
    gh.factory<_i342.GetProvidersUseCase>(
        () => _i342.GetProvidersUseCase(gh<_i335.ProvidersRepository>()));
    gh.factory<_i235.DeleteProductCartUseCase>(
        () => _i235.DeleteProductCartUseCase(gh<_i986.CartRepo>()));
    gh.factory<_i303.SendRateUseCase>(
        () => _i303.SendRateUseCase(gh<_i92.CommonRepository>()));
    gh.factory<_i46.WalletRepository>(
        () => _i514.WalletRepositoryImp(gh<_i351.DioHelper>()));
    gh.factory<_i410.MapsRepository>(
        () => _i683.MapsRepositoryImp(gh<_i401.MapsDataSource>()));
    gh.factory<_i512.GetEventDetailsUseCase>(
        () => _i512.GetEventDetailsUseCase(gh<_i295.EventsRepo>()));
    gh.factory<_i733.GetCartDataUseCase>(
        () => _i733.GetCartDataUseCase(gh<_i986.CartRepo>()));
    gh.factory<_i159.GetOfferDetailsUseCase>(
        () => _i159.GetOfferDetailsUseCase(gh<_i933.OffersRepo>()));
    gh.factory<_i351.SecureStorageRepository>(() =>
        _i526.SecureStorageRepositoryImp(gh<_i177.SecureStorageDataSource>()));
    gh.factory<_i366.MarkAllNotificationsAsReadUseCase>(() =>
        _i366.MarkAllNotificationsAsReadUseCase(
            gh<_i209.NotificationRepository>()));
    gh.factory<_i23.GetNotificationsUseCase>(
        () => _i23.GetNotificationsUseCase(gh<_i209.NotificationRepository>()));
    gh.factory<_i1016.MarkNotificationAsReadUseCase>(() =>
        _i1016.MarkNotificationAsReadUseCase(
            gh<_i209.NotificationRepository>()));
    gh.factory<_i462.GetTransactionsUseCase>(
        () => _i462.GetTransactionsUseCase(gh<_i46.WalletRepository>()));
    gh.factory<_i751.WithdrawBalanceUseCase>(
        () => _i751.WithdrawBalanceUseCase(gh<_i46.WalletRepository>()));
    gh.factory<_i125.CharageWalletUseCase>(
        () => _i125.CharageWalletUseCase(gh<_i46.WalletRepository>()));
    gh.factory<_i994.OrderByIdCubit>(
        () => _i994.OrderByIdCubit(gh<_i382.GetProductOrderByIdUseCase>()));
    gh.factory<_i659.GetSearchSuggestionsUseCase>(
        () => _i659.GetSearchSuggestionsUseCase(gh<_i410.MapsRepository>()));
    gh.factory<_i532.GetMapLocationAddressUseCase>(
        () => _i532.GetMapLocationAddressUseCase(gh<_i410.MapsRepository>()));
    gh.factory<_i10.GetMapsPlaceDetailsUseCase>(
        () => _i10.GetMapsPlaceDetailsUseCase(gh<_i410.MapsRepository>()));
    gh.factory<_i793.AddToCardUseCase>(
        () => _i793.AddToCardUseCase(gh<_i235.ProductRepo>()));
    gh.factory<_i428.GetProductDetailsUseCase>(
        () => _i428.GetProductDetailsUseCase(gh<_i235.ProductRepo>()));
    gh.factory<_i1.GetOfferPackageDetailsUseCase>(
        () => _i1.GetOfferPackageDetailsUseCase(gh<_i933.OffersRepo>()));
    gh.factory<_i170.GetOfferStatusUseCase>(
        () => _i170.GetOfferStatusUseCase(gh<_i933.OffersRepo>()));
    gh.factory<_i68.SubscribeNowUseCase>(
        () => _i68.SubscribeNowUseCase(gh<_i933.OffersRepo>()));
    gh.factory<_i914.ToggleFavoriteUseCase>(
        () => _i914.ToggleFavoriteUseCase(gh<_i235.ProductRepo>()));
    gh.factory<_i395.GetSystemProviderUseCase>(
        () => _i395.GetSystemProviderUseCase(gh<_i235.ProductRepo>()));
    gh.factory<_i351.ClearLanguageCacheUseCase>(() =>
        _i351.ClearLanguageCacheUseCase(gh<_i351.LanguageCacheRepository>()));
    gh.factory<_i351.GetCachedLanguageUseCase>(() =>
        _i351.GetCachedLanguageUseCase(gh<_i351.LanguageCacheRepository>()));
    gh.factory<_i351.GetDeviceLanguageUseCase>(() =>
        _i351.GetDeviceLanguageUseCase(gh<_i351.LanguageCacheRepository>()));
    gh.factory<_i351.SetCachedLanguageUseCase>(() =>
        _i351.SetCachedLanguageUseCase(gh<_i351.LanguageCacheRepository>()));
    gh.factory<_i314.GetCurrentUserLocationUseCase>(
        () => _i314.GetCurrentUserLocationUseCase(
              gh<_i923.EnableGpsAndHandlePermissionUseCase>(),
              gh<_i532.GetMapLocationAddressUseCase>(),
            ));
    gh.factory<_i635.GetEducationalYearsUseCase>(
        () => _i635.GetEducationalYearsUseCase(gh<_i92.CommonRepository>()));
    gh.factory<_i693.GetEducationalStageUseCase>(
        () => _i693.GetEducationalStageUseCase(gh<_i92.CommonRepository>()));
    gh.factory<_i990.GetSpecializationsUseCase>(
        () => _i990.GetSpecializationsUseCase(gh<_i92.CommonRepository>()));
    gh.factory<_i220.GetCountriesUseCase>(
        () => _i220.GetCountriesUseCase(gh<_i92.CommonRepository>()));
    gh.factory<_i513.GetLanguagesUseCase>(
        () => _i513.GetLanguagesUseCase(gh<_i92.CommonRepository>()));
    gh.factory<_i699.GetEducationalSubjectUseCase>(
        () => _i699.GetEducationalSubjectUseCase(gh<_i92.CommonRepository>()));
    gh.factory<_i300.AuthenticationRepository>(
        () => _i469.AuthenticationRepositoryImp(
              gh<_i351.DioHelper>(),
              gh<_i351.SecureStorageRepository>(),
            ));
    gh.factory<_i351.DeleteAllSecureCacheUseCase>(() =>
        _i351.DeleteAllSecureCacheUseCase(gh<_i351.SecureStorageRepository>()));
    gh.factory<_i351.DeleteCachedUserUseCase>(() =>
        _i351.DeleteCachedUserUseCase(gh<_i351.SecureStorageRepository>()));
    gh.factory<_i351.DeleteTokenUseCase>(
        () => _i351.DeleteTokenUseCase(gh<_i351.SecureStorageRepository>()));
    gh.factory<_i351.GetCachedUserUseCase>(
        () => _i351.GetCachedUserUseCase(gh<_i351.SecureStorageRepository>()));
    gh.factory<_i351.GetTokenUseCase>(
        () => _i351.GetTokenUseCase(gh<_i351.SecureStorageRepository>()));
    gh.factory<_i351.SetCachedUserUseCase>(
        () => _i351.SetCachedUserUseCase(gh<_i351.SecureStorageRepository>()));
    gh.factory<_i351.SetTokenUseCase>(
        () => _i351.SetTokenUseCase(gh<_i351.SecureStorageRepository>()));
    gh.factory<_i287.LogOutUseCase>(
        () => _i287.LogOutUseCase(gh<_i300.AuthenticationRepository>()));
    gh.factory<_i52.CanUpdateEmailUseCase>(
        () => _i52.CanUpdateEmailUseCase(gh<_i300.AuthenticationRepository>()));
    gh.factory<_i975.RegiserUseCase>(
        () => _i975.RegiserUseCase(gh<_i300.AuthenticationRepository>()));
    gh.factory<_i493.LoginUseCase>(
        () => _i493.LoginUseCase(gh<_i300.AuthenticationRepository>()));
    gh.factory<_i738.ResetPasswordUseCase>(
        () => _i738.ResetPasswordUseCase(gh<_i300.AuthenticationRepository>()));
    gh.factory<_i400.ResendOtpUseCase>(
        () => _i400.ResendOtpUseCase(gh<_i300.AuthenticationRepository>()));
    gh.factory<_i815.ForgotPasswordUseCase>(() =>
        _i815.ForgotPasswordUseCase(gh<_i300.AuthenticationRepository>()));
    gh.factory<_i467.UpdateNameUseCase>(
        () => _i467.UpdateNameUseCase(gh<_i300.AuthenticationRepository>()));
    gh.factory<_i902.VerifyOtpUseCase>(
        () => _i902.VerifyOtpUseCase(gh<_i300.AuthenticationRepository>()));
    gh.factory<_i447.DeleteAccountUseCase>(
        () => _i447.DeleteAccountUseCase(gh<_i300.AuthenticationRepository>()));
    gh.factory<_i439.CanUpdatePhoneUseCase>(() =>
        _i439.CanUpdatePhoneUseCase(gh<_i300.AuthenticationRepository>()));
    gh.factory<_i721.UpdatePhoneUseCase>(
        () => _i721.UpdatePhoneUseCase(gh<_i300.AuthenticationRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i913.RegisterModule {}
