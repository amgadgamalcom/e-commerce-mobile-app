part of "../search/maps_search_page.dart";

class _MapsSearchAppBarWidget extends StatelessWidget {
  const _MapsSearchAppBarWidget(
      {required this.searchController, required this.onChange});
  final TextEditingController searchController;
  final void Function(String? text) onChange;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(8), bottomRight: Radius.circular(8))),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Container(
                constraints: const BoxConstraints(minHeight: 45, maxHeight: 55),
                decoration: BoxDecoration(
                    // color: AppColors.bg2,
                    borderRadius: BorderRadius.circular(50)),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextFormField(
                  onChanged: onChange,
                  controller: searchController,
                  autofocus: true,
                  // cursorColor: AppColors.mainColor,
                  // style: TextStyles.bold14(
                  // color: AppColors.headline,
                  //     ),
                  cursorHeight: 20,
                  onTapOutside: (_) {
                    FocusScope.of(context).requestFocus(FocusNode());
                  },
                  decoration: const InputDecoration(
                    // hintText: appLocalizer.searchForAddres,
                    // hintStyle: TextStyles.medium14(
                    //   color: AppColors.state300,
                    // ),
                    counter: SizedBox(),
                    helperText: '',
                    isDense: false,
                    filled: false,
                    contentPadding: EdgeInsets.zero,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(
              width: 16,
            ),
          ],
        ),
      ),
    );
  }
}
