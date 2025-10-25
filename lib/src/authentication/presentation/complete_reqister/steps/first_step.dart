part of '../complete_register_page.dart';

// class _FirstStepWidget extends StatelessWidget {
//   const _FirstStepWidget();

//   @override
//   Widget build(BuildContext context) {
//     return BlocSelector<CompleteRegisterCubit, CompleteRegisterState, Async>(
//       selector: (state) {
//         return state.saveState;
//       },
//       builder: (context, params) {
//         return Form(
//           child: SingleChildScrollView(
//             padding: Dimensions.pageMargins,
//             physics: const ClampingScrollPhysics(),
//             child: Column(children: [
//               AuthenticationHeaderWidget(
//                 header: Text(appLocalizer.newRegister),
//                 subHeader: appLocalizer.teacherRegisterWelcome,
//               ),
//               const SizedBox(height: 24),
//               const SizedBox(height: 8),
//               ProfileAvatarWidget(
//                 path: '',
//                 onSelect: (image) {
//                   // cubit.updateFirstStep(params.copyWith(avatar: image));
//                 },
//               ),
//               const SizedBox(height: 8),
//               const SizedBox(height: 12),
//               GenderField(
//                 onChanged: (value) {
//                   // cubit.updateFirstStep(params.copyWith(gender: value));
//                 },
//                 // selectedGender: params.gender,
//               ),
//               const SizedBox(height: 12),
//               const IdentityNumberField(
//                   // controller: params.identityController,
//                   ),
//               CountriesDropDown(
//                 // country: params.country,
//                 onChanged: (value) {
//                   // cubit.updateFirstStep(params.copyWith(country: value));
//                 },
//               ),
//               LanguagesDropDown(
//                 // language: params.languages,
//                 onChanged: (value) {
//                   // cubit.updateFirstStep(params.copyWith(languages: value));
//                 },
//               ),
//               const SizedBox(height: 32),
//               AppButton(
//                 text: appLocalizer.next,
//                 // onPressed: cubit.onNext,
//               ),
//             ]),
//           ),
//         );
//       },
//     );
//   }
// }
