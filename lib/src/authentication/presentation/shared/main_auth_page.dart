import 'dart:developer';

import 'package:balacona/src/authentication/presentation/register/register_tab.dart';
import 'package:flutter/material.dart';
import 'package:balacona/core/core.dart';

import 'package:balacona/src/authentication/presentation/widgets/authentication_header_widget.dart';

import '../../../../material/sliver/sliver_presistent_header_custom_delegate.dart';
import '../login/login_tab.dart';

typedef TabIndex = int;
TabIndex get loginTab => 0;
TabIndex get registerTab => 1;

class MainAuthPage extends StatefulWidget {
  const MainAuthPage({super.key});

  @override
  State<MainAuthPage> createState() => _MainAuthPageState();
}

class _MainAuthPageState extends State<MainAuthPage>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  TabController? tabController;
  TabIndex currentTabIndex = loginTab;
  bool _iskeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeMetrics() {
    final bottomInset = View.of(context).viewInsets.bottom;
    if (bottomInset > 0) {
      // Keyboard is open
      _iskeyboardVisible = true;
      log('Keyboard is open with bottom inset: $bottomInset');
    } else {
      // Keyboard is closed
      log('Keyboard is closed');
      _iskeyboardVisible = false;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const AuthenticationHeaderWidget(
            padding: EdgeInsets.only(
              top: 100,
            ),
            wrapWithSafeArea: true,
            bottom: false,
          ),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: AnimatedCrossFade(
                    crossFadeState: _iskeyboardVisible
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    secondChild: const SizedBox.shrink(),
                    firstChild: Column(
                      children: [
                        Center(
                          child: AuthenticationHeaderWidget(
                            hasLogo: false,
                            header: Text.rich(
                              TextSpan(children: [
                                TextSpan(
                                  text: appLocalizer.welcomeIn,
                                  style: TextStyles.bold20,
                                ),
                                const TextSpan(text: ' '),
                                TextSpan(
                                  text: appLocalizer.appName,
                                  style: TextStyles.bold20.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ], style: TextStyles.bold20),
                            ),
                            subHeader: appLocalizer.loginDescription,
                          ),
                        ),
                        const SizedBox(
                          height: 32,
                        ),
                      ],
                    ),
                    duration: const Duration(milliseconds: 500),
                  ),
                ),
                SliverPersistentHeader(
                  pinned: true,
                  floating: true,
                  delegate: SliverPersistentHeaderCustomDelegate(
                    // height: MediaQuery.of(context).viewPadding.top + 48,
                    widget: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: TabBar(
                        padding: const EdgeInsets.all(
                          4,
                        ),
                        unselectedLabelStyle: TextStyles.semiBold14
                            .copyWith(color: AppColors.text2),
                        labelStyle:
                            TextStyles.semiBold14.copyWith(color: Colors.black),
                        dividerHeight: 0,
                        indicator: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        onTap: _onChangeTab,
                        indicatorSize: TabBarIndicatorSize.tab,
                        controller: tabController,
                        tabs: [
                          Tab(text: appLocalizer.login),
                          Tab(text: appLocalizer.createAccount),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: AnimatedCrossFade(
                    firstChild: const LoginTab(),
                    secondChild: const RegisterTab(),
                    crossFadeState: currentTabIndex == loginTab
                        ? CrossFadeState.showFirst
                        : CrossFadeState.showSecond,
                    duration: const Duration(milliseconds: 500),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _onChangeTab(int index) {
    setState(() {
      currentTabIndex = index;
    });
  }
}
