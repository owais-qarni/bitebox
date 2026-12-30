import 'package:flutter/material.dart';
import '../../Core/ constants/app_assets/app-img.dart';
import '../../Core/ theme/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // 3D Food Illustration with Circle Accent Background
              Stack(
                alignment: Alignment.center,
                children: [
                  // Circle Accent Behind Food Image
                  Container(
                    width: screenSize.width * 0.72,
                    height: screenSize.width * 0.72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFD44B15).withValues(alpha: 0.5),
                    ),
                  ),

                  // Food Render Image
                  Image.asset(
                    AppImages.renderImg,
                    width: screenSize.width * 0.85,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.fastfood_rounded,
                        size: screenSize.width * 0.5,
                        color: Colors.white,
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 36),

              // App Name
              const Text(
                'FoodNest',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.3,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),

              // Subtitle / Tagline
              Text(
                'Fresh food, delivered to your door',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.9),
                  letterSpacing: 0.2,
                ),
                textAlign: TextAlign.center,
              ),

              const Spacer(flex: 3),
            ],
          ),
        ),
      ),
    );
  }
}
