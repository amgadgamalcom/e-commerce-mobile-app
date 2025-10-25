import 'package:balacona/material/inputs/app_text_form_field.dart';
import 'package:balacona/src/google_maps/presentation/search/maps_search_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../../core/core.dart';
import '../../../../material/toast/app_toast.dart';
import '../maps_main_cubit.dart';
import '../maps_main_state.dart';

class MapsAppBarWidget extends StatelessWidget {
  final MapsMainCubit cubit;
  final _searchController = TextEditingController();
  MapsAppBarWidget({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                style: const ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                  Colors.white,
                )),
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              const SizedBox(width: 16),
              Expanded(
                child: BlocConsumer<MapsMainCubit, MapsMainState>(
                  listenWhen: (previous, current) =>
                      previous.locationState != current.locationState,
                  listener: (context, state) {
                    if (state.locationState.isFailure) {
                      AppToasts.error(
                        context,
                        message: appLocalizer.unexpectedError,
                      );
                    }
                  },
                  buildWhen: (previous, current) =>
                      previous.locationState != current.locationState,
                  builder: (context, state) {
                    final locationState = state.locationState;
                    return Column(
                      children: [
                        Bounce(
                          onTap: () async {
                            await AppRouter.push(
                              MapsSearchPage(
                                initialAddress: locationState.data,
                              ),
                            );
                          },
                          child: IgnorePointer(
                            child: AppTextFormField(
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(50),
                              ),
                              controller: _searchController,
                              suffixIcon: locationState.isLoading
                                  ? const SizedBox(
                                      height: 12,
                                      width: 12,
                                      child: CircularProgressIndicator(
                                        //color: AppColors.mainColor,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : null,
                              prefixIcon: (isFocused) => Icon(
                                Iconsax.search_normal_1_copy,
                                size: 20,
                                color: AppColors.text4,
                              ),
                              hintText: appLocalizer.searchOnMap,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 6,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
          // Container(
          //   padding: const EdgeInsets.all(12),
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     borderRadius: BorderRadius.circular(50),
          //   ),
          //   child: Column(
          //     children: List.generate(
          //       5,
          //       (index) => ListTile(
          //         onTap: () {
          //           print("asdasd");
          //         },
          //         title: Text("الرياض"),
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
