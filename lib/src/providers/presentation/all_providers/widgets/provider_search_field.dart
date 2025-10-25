part of '../providers_page.dart';

class _ProviderSearchField extends StatefulWidget {
  final TextEditingController controller;
  const _ProviderSearchField({
    required this.onSearch,
    required this.controller,
  });

  final void Function(String? searchKey) onSearch;

  @override
  State<_ProviderSearchField> createState() => _ProviderSearchFieldState();
}

class _ProviderSearchFieldState extends State<_ProviderSearchField> {
  Timer? _timer;
  late final TextEditingController controller;

  void _onChanged(String? text) {
    _timer?.cancel();
    _timer = null;
    _timer = Timer(
      Durations.long1,
      () {
        widget.onSearch(text);
      },
    );
  }

  @override
  void initState() {
    super.initState();
    controller = widget.controller;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLength: 200,
      minLines: 1,
      onChanged: _onChanged,
      keyboardType: TextInputType.text,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      inputFormatters: [FilteringTextInputFormatter.deny("\t\t")],
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        // prefixIcon: Column(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: [
        //     FittedBox(
        //       fit: BoxFit.scaleDown,
        //       child: AppSvgIcon(
        //         path: widget.prefixIcon ?? AppIcons.searchIc,
        //         color: AppColors.hintColor,
        //       ),
        //     ),
        //   ],
        // ),
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ValueListenableBuilder(
              valueListenable: controller,
              builder: (context, value, child) {
                final bool show = value.text.isNotEmpty;
                return AnimatedOpacity(
                  duration: Durations.medium3,
                  opacity: show ? 1 : 0,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      controller.clear();
                      _onChanged(null);
                    },
                    child: Icon(
                      Icons.close,
                      color: AppColors.text1,
                      size: 16,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(
              width: 5,
            ),
            InkWell(
              onTap: () => widget.onSearch(controller.text),
              child: Container(
                height: 46,
                width: 47,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: const BorderRadiusDirectional.horizontal(
                    end: Radius.circular(12),
                  ),
                ),
                child: Center(
                  child: AppSvgIcon(
                    path: AppIcons.searchIc,
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
        isDense: true,
        counter: const SizedBox(),
        helper: const SizedBox(),
        hintText: "${appLocalizer.search} ...",
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    controller.dispose();
    super.dispose();
  }
}
