import 'package:flutter/material.dart';
import 'package:balacona/core/core.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this)
    ..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _onSplashComplete();
      }
    });

  /// Invoked when the splash screen's delay is completed.
  ///
  /// This method adds an [AppStartedEvent] to the [AppAuthenticationBloc],
  /// notifying the app that the splash screen is finished and the user can be
  /// authenticated.
  void _onSplashComplete() {
    AppAuthenticationBloc.of(context).add(AppStartedEvent());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvasBackgroundColor,
        body: const Center(
        child: Padding(
              padding: EdgeInsets.all(24.0),
              child: CircularProgressIndicator.adaptive()),
        ) 
    );
  }
}
