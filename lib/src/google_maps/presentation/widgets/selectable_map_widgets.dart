part of "../maps_main_page.dart";

class _SelectableMapWidgets extends StatelessWidget {
  const _SelectableMapWidgets();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MapsAppBarWidget(
              cubit: MapsMainCubit.of(context),
            ),
            const Spacer(),
            BlocBuilder<MapsMainCubit, MapsMainState>(
              buildWhen: (previous, current) =>
                  previous.locationState != current.locationState,
              builder: (context, state) {
                final locationData = state.locationState.data;
                return AppButton(
                  onPressed: locationData != null
                      ? () => AppRouter.pop(data: locationData)
                      : null,
                  text: appLocalizer.confirm,
                );
              },
            ),
            const SizedBox(height: 44),
          ],
        ),
      ),
    );
  }
}
