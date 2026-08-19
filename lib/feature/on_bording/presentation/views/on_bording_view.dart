import 'package:e_commerce/feature/on_bording/presentation/widgets/onboarding_view_body.dart';
import 'package:flutter/material.dart';

class OnBordingView extends StatelessWidget {
  const OnBordingView({super.key});
static const routeName="onBoardingView";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:OnboardingViewBody()
    );
  }
}