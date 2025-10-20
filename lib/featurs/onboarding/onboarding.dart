import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../generated/assets.dart';
import '../../injection_contanier.dart';
import 'controller/cubit/on_boarding_controller_cubit.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    // Trigger the fade-in animation after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _opacity = 1.0;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocBuilder<OnBoardingControllerCubit, SplashState>(
          bloc: sl<OnBoardingControllerCubit>()..loadData(context),
          builder: (context, state) {
            return Center(
              child: AnimatedOpacity(
                opacity: _opacity,
                duration: const Duration(seconds: 3), // 🔥 3 seconds fade
                curve: Curves.easeInOut, // smoother transition
                child: Image.asset(
                  Assets.logo,
                  fit: BoxFit.contain,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
