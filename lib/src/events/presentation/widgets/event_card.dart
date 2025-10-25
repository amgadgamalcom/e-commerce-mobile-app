part of '../all_events/events_page.dart';

class EventCard extends StatefulWidget {
  final EventsEntity model;
  const EventCard({
    super.key,
    required this.model,
  });

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  late EventsEntity model;
  @override
  void initState() {
    model = widget.model;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () async {
        final result = await AppRouter.pushNamed(
          EventDetailsPage.routeName,
          arguments: model.id,
        ) as bool?;
        if (context.mounted && result != null) {
          setState(() {
            model = model.copyWith(
              isFavorite: result,
            );
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.only(
          bottom: 16,
        ),
        height: 236,
        child: Stack(
          children: [
            Positioned.fill(
              child: AppImage(
                path: model.image,
                radius: 12,
              ),
            ),
            Positioned(
              left: 8,
              right: 8,
              top: 8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BlocProvider(
                    create: (context) => EventCardCubit(),
                    child: BlocConsumer<EventCardCubit, Async>(
                      listener: (ctx, state) {
                        if (state.isSuccess) {
                          AppToasts.success(context,
                              message:
                                  state.data ?? appLocalizer.doneSuccessfully);
                        }
                        if (state.isFailure) {
                          AppToasts.error(context,
                              message: state.failure?.message ??
                                  appLocalizer.unexpectedError);
                        }
                      },
                      builder: (ctx, state) {
                        return IconButton(
                          style: const ButtonStyle(
                            fixedSize: WidgetStatePropertyAll(Size(28, 28)),
                            minimumSize: WidgetStatePropertyAll(Size(28, 28)),
                            backgroundColor:
                                WidgetStatePropertyAll(Colors.white),
                          ),
                          onPressed: () {
                            if (AppAuthenticationBloc.of(context).isGuest) {
                              GuestBottomSheet.show(context);
                              return;
                            }
                            ctx.read<EventCardCubit>().toggleFavorite(model.id);
                            setState(() {
                              model = model.copyWith(
                                isFavorite: !model.isFavorite,
                              );
                            });
                          },
                          icon: Icon(
                            model.isFavorite
                                ?  Icons.bookmark : Icons.bookmark_border,
                            color: AppColors.red800,
                            size: 16,
                          ),
                        );
                      },
                    ),
                  ),
                  Bounce(
                    onTap: () {
                      AppRouter.push(
                        ProviderDetailsPage(
                          providerId: model.id,
                          mode: ProviderDisplayMode.centerMode,
                        ),
                      );
                    },
                    child: Container(
                      constraints: const BoxConstraints(
                        maxWidth: 200,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              model.sponsor.name,
                              style: TextStyles.semiBold14.copyWith(
                                color: AppColors.primary,
                                overflow: TextOverflow.ellipsis,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(
                            width: 3.5,
                          ),
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: const Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 8,
              right: 8,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            model.name,
                            maxLines: 2,
                            style: TextStyles.semiBold14.copyWith(
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Colors.amber,
                              size: 16,
                            ),
                            const SizedBox(
                              width: 2,
                            ),
                            Text(
                              model.rate.toString(),
                              style: TextStyles.regular14,
                            ),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Row(
                      children: [
                        RiyalPriceText(
                          price: model.price,
                          priceTextStyle: TextStyles.bold16.copyWith(
                            color: AppColors.secondary400,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          appLocalizer.bookEvent,
                          style: TextStyles.bold14.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        SizedBox(
                          width: 16,
                          child: Icon(
                            Icons.arrow_right,
                            color: AppColors.primary,
                            opticalSize: 28,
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
