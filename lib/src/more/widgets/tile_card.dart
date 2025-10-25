import 'package:balacona/core/core.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';

class TileCard extends StatelessWidget {
  final List<TileModel> items;
  final double padding;
  const TileCard({
    super.key,
    required this.items,
    this.padding = 12,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        padding: EdgeInsets.all(padding),
        margin: const EdgeInsets.all(20).copyWith(
          bottom: 0,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.grey2Color,
          ),
        ),
        child: ListView.builder(
          padding: EdgeInsets.zero,
          physics:
              const NeverScrollableScrollPhysics(), // disable inner scrolling
          shrinkWrap: true,
          itemCount: items.length,
          itemBuilder: (context, index) => _Tile(model: items[index]),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final TileModel model;
  const _Tile({
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      minTileHeight: 40,
      leading: (model.icon != null)
          ? Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: model.color?.withAlpha(15) ??
                    AppColors.primary.withAlpha(15),
                shape: BoxShape.circle,
              ),
              child: model.icon?.fold(
                (l) => Center(
                  child: SizedBox(
                    width: 16,
                    height: 16,
                    child: AppSvgIcon(
                      path: l,
                      width: 16,
                      height: 16,
                      size: 16,
                      color: model.color ?? AppColors.primary,
                    ),
                  ),
                ),
                (r) => Icon(
                  r,
                  size: 16,
                  color: model.color ?? AppColors.primary,
                ),
              ),
            )
          : null,
      title: Text(
        model.title,
        style: TextStyles.medium14.copyWith(
          color: model.color,
        ),
      ),
      trailing: model.trailing ??
          Icon(
            Icons.arrow_right,
            color: AppColors.primary,
            size: 24,
          ),
      onTap: model.onTap,
    );
  }
}

class TileModel {
  final String title;
  final Either<String, IconData>? icon;
  final void Function()? onTap;
  final Widget? trailing;
  final Color? color;
  TileModel({
    required this.title,
    this.icon,
    required this.onTap,
    this.color,
    this.trailing,
  });
}
