part of '../providers_page.dart';

class _ProviderCard extends StatelessWidget {
  final ProviderEntity providerModel;
  const _ProviderCard({
    required this.providerModel,
  });
  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () => AppRouter.push(
        ProviderDetailsPage(
          providerId: providerModel.id,
        ),
      ),
      child: Container(
        height: 240,
        margin: const EdgeInsets.all(20).copyWith(
          bottom: 16,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),
        width: MediaQuery.of(context).size.width,
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AppImage(
                  path: providerModel.image,
                ),
              ),
            ),
            Positioned.directional(
              top: 8,
              end: 8,
              textDirection: Directionality.of(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  providerModel.featuredTag,
                  style: TextStyles.medium14.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            Positioned.directional(
              textDirection: Directionality.of(context),
              start: 8,
              end: 8,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        providerModel.name,
                        style: TextStyles.medium16
                            .copyWith(overflow: TextOverflow.ellipsis),
                        maxLines: 2,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star_rate_rounded,
                          color: AppColors.warning500,
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Text(
                          providerModel.rate.toString(),
                          style: TextStyles.medium14,
                        ),
                        const SizedBox(
                          width: 2,
                        ),
                        Text(
                          "(${providerModel.reviews.toInt()} ${appLocalizer.rate})",
                          style: TextStyles.regular14.copyWith(
                            color: AppColors.primary900,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
