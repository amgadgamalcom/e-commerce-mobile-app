import 'dart:developer';
import 'dart:ui' as ui;

import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/app_text_form_field.dart';
import 'package:balacona/src/cart/domain/entity/selected_location_entity.dart';
import 'package:balacona/src/cart/presentation/cart_cubit.dart';
import 'package:balacona/src/cart/presentation/cart_cubit_states.dart';
import 'package:balacona/src/cart/presentation/cart_payment_page.dart';
import 'package:balacona/src/common/presentation/app_styled_radio_button/app_styled_radio_button.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/google_maps/domain/models/address_entity.dart';
import 'package:balacona/src/google_maps/presentation/maps_main_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:location/location.dart' as location_package;
part 'widgets/google_maps_widget.dart';

class CartProceedPage extends StatefulWidget {
  static const routeName = "/CartProceedPage";
  final CartCubit cubit;

  const CartProceedPage({
    super.key,
    required this.cubit,
  });

  @override
  State<CartProceedPage> createState() => _CartProceedPageState();
}

class _CartProceedPageState extends State<CartProceedPage> {
  final _addressController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool showError = false;
  @override
  void dispose() {
    _addressController.dispose();
    widget.cubit.setSelectedLocation(const SelectedLocationEntity());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text(
          appLocalizer.proceedCart,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: CardContainer(
          child: Form(
            key: _formKey,
            child: BlocConsumer<CartCubit, CartCubitState>(
              listener: (context, state) {
                if (state.selectedLocation.address != null) {
                  _addressController.text = state.selectedLocation.address!;
                  showError = false;
                }
              },
              bloc: widget.cubit,
              builder: (ctx, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      appLocalizer.chooseDeliveryType,
                      style: TextStyles.semiBold16,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    IgnorePointer(
                      ignoring: state.selectedLocation.latlng != null,
                      child: Row(
                        children: [
                          Expanded(
                            child: AppStyledRadioButton(
                              title: appLocalizer.outsideOfAbhaCity,
                              initialValue:
                                  state.selectedLocation.outsideOfAbhaCity,
                              onChanged: (isSelected) {
                                widget.cubit.switchAbhaCity(true);
                              },
                            ),
                          ),
                          const SizedBox(
                            width: 12,
                          ),
                          Expanded(
                            child: AppStyledRadioButton(
                              title: appLocalizer.insideOfAbhaCity,
                              initialValue:
                                  !state.selectedLocation.outsideOfAbhaCity,
                              onChanged: (isSelected) {
                                widget.cubit.switchAbhaCity(false);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Text(
                      "${appLocalizer.addressDetails}:",
                      style: TextStyles.semiBold16,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    AppTextFormField(
                      controller: _addressController,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      hintText: appLocalizer.enterAddressDetails,
                      minLines: 4,
                      maxLines: 6,
                      onChanged: (text) {
                        widget.cubit.setSelectedLocation(
                          widget.cubit.state.selectedLocation.copyWith(
                            address: text,
                          ),
                        );
                      },
                      validate: (text) => text?.isEmpty == true ||
                              text == null ||
                              text.replaceAll(" ", "").isEmpty ||
                              text.replaceAll("\n", "").isEmpty
                          ? appLocalizer.fieldRequired
                          : null,
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Text(
                      appLocalizer.locateOnMap,
                      style: TextStyles.semiBold16,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    SizedBox(
                      height: 180,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: showError
                                ? AppColors.error
                                : Colors.transparent,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: GoogleMapsWidget(
                            cubit: widget.cubit,
                          ),
                        ),
                      ),
                    ),
                    if (showError)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 5,
                        ),
                        child: Text(
                          appLocalizer.fieldRequired,
                          style: TextStyles.regular10.copyWith(
                            color: AppColors.error,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: AppButton(
            text: appLocalizer.confirm,
            onPressed: () {
              if (widget.cubit.state.selectedLocation.latlng == null) {
                setState(() {
                  showError = true;
                });
                _formKey.currentState?.validate();
                return;
              }

              if (_formKey.currentState?.validate() == true) {
                AppRouter.pushNamed(
                  CartPaymentPage.routeName,
                  arguments: widget.cubit,
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
