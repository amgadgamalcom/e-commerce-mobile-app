// FILEPATH: /Users/macos1/Desktop/flutter_projects/balacona/lib/src/main_page/presentation/home_page/home_page.dart

import 'dart:async';

import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/auth_states/guest_bottom_sheet.dart';
import 'package:balacona/src/cart/presentation/cart_cubit.dart';
import 'package:balacona/src/cart/presentation/cart_cubit_states.dart';
import 'package:balacona/src/cart/presentation/cart_page.dart';
import 'package:balacona/src/home/domain/entities/banner_entity.dart';
import 'package:balacona/src/home/domain/entities/main_category_entity.dart';
import 'package:balacona/src/home/presentation/home_cubit.dart';
import 'package:balacona/src/home/presentation/home_state.dart';
import 'package:balacona/src/home/presentation/widgets/location_name_text.dart';
import 'package:balacona/material/auth_states/logged_user_checker_widget.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:balacona/src/notifications/presentation/notifications_cubit.dart';
import 'package:balacona/src/products/presentation/all_products/all_products_page.dart';
import 'package:balacona/src/products/presentation/all_products/widgets/product_card/product_card.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
part 'widgets/custom_sliver_appbar.dart';
part 'widgets/shop_now_widget.dart';
part 'widgets/main_categories_widget.dart';

const kPadding = EdgeInsets.symmetric(
  horizontal: 20,
  vertical: 24,
);

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => await context.read<HomeCubit>().getHomeData(),
        child: const CustomScrollView(
          slivers: [
            _CustomSliverAppbar(),
            _MainCategoriesWidget(),
            _ShopNowWidget(),
          ],
        ),
      ),
    );
  }
}
