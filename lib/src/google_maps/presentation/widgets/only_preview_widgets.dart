part of "../maps_main_page.dart";

class _OnlyMapAddressPreviewWidget extends StatelessWidget {
  const _OnlyMapAddressPreviewWidget({
    required this.addressEntity,
    required this.onAddressTapped,
  });
  final MapAddressEntity addressEntity;
  final void Function() onAddressTapped;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppBar(
          title: const Text('appLocalizer.maps'),
          centerTitle: true,
        ),
        InkWell(
          onTap: onAddressTapped,
          child: Container(
            alignment: AlignmentDirectional.centerStart,
            padding: const EdgeInsets.all(16),
            width: MediaQuery.of(context).size.width,
            decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20))),
            child: SafeArea(
              top: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'appLocalizer.addressDetails',
                    style: TextStyles.medium16,
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Container(
                      width: MediaQuery.of(context).size.width,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          //color: AppColors.bg2,
                          borderRadius: BorderRadius.circular(12)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 4.0),
                            child: Icon(Iconsax.location),
                          ),
                          // const Icon(
                          //   Icons.location_on_outlined,
                          //   size: 22,
                          // color: AppColors.text,
                          // ),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                            child: Text(
                              addressEntity.address,
                              maxLines: 5,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyles.regular14,
                            ),
                          )
                        ],
                      )),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
