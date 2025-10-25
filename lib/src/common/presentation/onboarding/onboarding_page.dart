import 'package:flutter/material.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/change_language/change_language_bottom_sheet.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

const int _kOnbordingPageCount = 3;

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int _currentPage = 0;
  final PageController _pageController = PageController();

  bool get getIsLastPage => _currentPage == _kOnbordingPageCount - 1;
  bool get getIsFirstPage => _currentPage == 0;

  void _onNext() {
    if (getIsLastPage) {
      _onSkip();
    } else {
      _currentPage++;
      if (_pageController.hasClients) {
        _pageController.nextPage(
          duration: Durations.medium3,
          curve: Curves.easeInOut,
        );
      }
      setState(() {});
    }
  }

  void _onPrevious() {
    if (!getIsFirstPage) {
      _currentPage--;
      if (_pageController.hasClients) {
        _pageController.previousPage(
          duration: Durations.medium3,
          curve: Curves.easeInOut,
        );
      }
      setState(() {});
    }
  }

  void _onSkip() {
    AppRouter.popUntil();
    AppAuthenticationBloc.of(context).add(OnFinishWalkThrowEvent());
  }

  List<String> get headerTexts => [
        appLocalizer.onboardingHeaderOne,
        appLocalizer.onboardingHeaderTwo,
        appLocalizer.onboardingHeaderThree,
      ];
  List<String> get headerSpans => [
        appLocalizer.onboardingHeaderOne1,
        appLocalizer.onboardingHeaderTwo2,
        appLocalizer.onboardingHeaderThree1,
      ];

  List<String> get subHeaderTexts => [
        appLocalizer.onboardingSubHeaderOne,
        appLocalizer.onboardingSubHeaderTwo,
        appLocalizer.onboardingSubHeaderThree,
      ];

  void _selectLanguage() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ChangeLanguageBottomSheet.show(context);
    });
  }

  final List<Widget> images = [
    _OnboardingImage(
      lottiePath: AppAnimations.searchAnimation,
    ),
    _OnboardingImage(
      lottiePath: AppAnimations.giftBoxAnimation,
    ),
    _OnboardingImage(
      lottiePath: AppAnimations.couponAnimation,
    ),
  ];

  @override
  void initState() {
    super.initState();
    // _selectLanguage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                GestureDetector(
                  onTap: _selectLanguage,
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      AppSvgIcon(path: AppIcons.languageIc),
                      const SizedBox(width: 8),
                      BlocBuilder<AppLanguageCubit, AppLanguageState>(
                        builder: (context, state) {
                          return Text(
                            state.langCode.displayName,
                            style: TextStyles.regular16,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (!getIsLastPage) _SkipButton(onSkip: _onSkip),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: _AnimatedPageView(
                controller: _pageController,
                children: images,
              ),
            ),
            const SizedBox(height: 32),
            _PageProgressInductor(
              currentPage: _currentPage,
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: _TextWidget(
                header: headerTexts[_currentPage],
                headerSpan: headerSpans[_currentPage],
                subHeader: subHeaderTexts[_currentPage],
              ),
            ),
            const SizedBox(height: 40),
            _ControllsButtons(
              isFirst: getIsFirstPage,
              isLast: getIsLastPage,
              onBack: _onPrevious,
              onNext: _onNext,
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingImage extends StatelessWidget {
  final String lottiePath;
  const _OnboardingImage({required this.lottiePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: 250,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
      ),
      child: LottieBuilder.asset(
        lottiePath,
        height: 187,
        fit: BoxFit.scaleDown,
      ),
    );
  }
}

class _ControllsButtons extends StatelessWidget {
  const _ControllsButtons({
    required this.isFirst,
    required this.isLast,
    required this.onBack,
    required this.onNext,
  });
  final bool isFirst;
  final bool isLast;
  final VoidCallback onBack;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onNext,
            child: AnimatedSize(
              duration: Durations.medium3,
              alignment: AlignmentDirectional.centerEnd,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: AppColors.primary,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: Durations.medium2,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(6),
                      child: const Icon(
                        Icons.arrow_forward_rounded,
                        size: 20,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PageProgressInductor extends StatelessWidget {
  const _PageProgressInductor({required this.currentPage});
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_kOnbordingPageCount, (index) {
        final bool isSelected = index == currentPage;
        return Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: isSelected
                ? Border.all(
                    width: 1.5,
                    color: AppColors.secondary400,
                  )
                : null,
          ),
          child: AnimatedContainer(
            duration: Durations.medium2,
            height: 8,
            width: 8,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    isSelected ? AppColors.secondary400 : AppColors.primary100),
          ),
        );
      }),
    );
  }
}

class _SkipButton extends StatelessWidget {
  const _SkipButton({required this.onSkip});
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSkip,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(6.0),
        decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.primary500,
            ),
            borderRadius: BorderRadius.circular(8)),
        child: Text(
          appLocalizer.skip,
          style: TextStyles.regular14.copyWith(color: AppColors.primary500),
        ),
      ),
    );
  }
}

class _TextWidget extends StatelessWidget {
  const _TextWidget({
    required this.header,
    required this.subHeader,
    required this.headerSpan,
  });
  final String header;
  final String subHeader;
  final String headerSpan;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: Durations.medium1,
      reverseDuration: Durations.medium1,
      child: SizedBox(
        key: ValueKey(header + subHeader),
        child: Column(
          children: [
            Text.rich(
              TextSpan(
                text: header,
                style: TextStyles.bold18,
                children: [
                  TextSpan(
                    text: ' $headerSpan',
                    style: TextStyles.bold18.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              subHeader,
              overflow: TextOverflow.ellipsis,
              maxLines: 20,
              softWrap: true,
              textAlign: TextAlign.center,
              style: TextStyles.regular14.copyWith(color: AppColors.text2),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedPageView extends StatelessWidget {
  const _AnimatedPageView({
    required this.controller,
    required this.children,
  });
  final PageController controller;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: PageView.builder(
        controller: controller,
        itemCount: children.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final child = children[index];
          return AnimatedBuilder(
            animation: controller,
            child: child,
            builder: (context, child) {
              double scale = 1.0;
              double translationY = 0.0;

              if (controller.position.haveDimensions) {
                final double pageOffset = controller.page ?? index.toDouble();
                final double difference = (index - pageOffset).abs();

                scale = 1 - (difference * 0.3);
                translationY = 100 * difference;
              }

              return Transform.translate(
                offset: Offset(0, translationY),
                child: Transform.scale(
                    scale: scale,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: child,
                    )),
              );
            },
          );
        },
      ),
    );
  }
}
