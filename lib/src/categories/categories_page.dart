import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/src/home/domain/entities/main_category_entity.dart';
import 'package:balacona/src/home/presentation/home_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
part "main_categories_widget.dart";

class CategoriesPage extends StatelessWidget {
  static const routeName = "/CategoriesPage";
  final List<MainCategoryEntity> allItems;
  const CategoriesPage({super.key, required this.allItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(appLocalizer.categories),
      ),
      body: CustomScrollView(
        // physics: ClampingScrollPhysics(),
        slivers: [
          _MainCategoriesWidget(allItems),
        ],
      ),
    );
  }
}
