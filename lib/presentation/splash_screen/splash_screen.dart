import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoAnimationController;
  late AnimationController _progressAnimationController;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoOpacityAnimation;
  late Animation<double> _progressAnimation;

  bool _initializationComplete = false;
  bool _hasError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
  }

  void _setupAnimations() {
    // Logo animation controller
    _logoAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Progress animation controller
    _progressAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Logo scale animation
    _logoScaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.elasticOut,
    ));

    // Logo opacity animation
    _logoOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.easeInOut,
    ));

    // Progress animation
    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _progressAnimationController,
      curve: Curves.easeInOut,
    ));

    // Start logo animation
    _logoAnimationController.forward();
  }

  Future<void> _initializeApp() async {
    try {
      // Start progress animation
      _progressAnimationController.forward();

      // Simulate initialization tasks
      await Future.wait([
        _loadConversionFormulas(),
        _initializeDropdownOptions(),
        _prepareNumberFormatting(),
        _checkSystemSettings(),
      ]);

      // Ensure minimum splash duration for better UX
      await Future.delayed(const Duration(milliseconds: 2500));

      setState(() {
        _initializationComplete = true;
      });

      // Navigate to main converter screen
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/main-converter-screen');
      }
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMessage = 'Failed to initialize app. Please try again.';
      });

      // Auto-retry after 3 seconds
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted && _hasError) {
          _retryInitialization();
        }
      });
    }
  }

  Future<void> _loadConversionFormulas() async {
    // Simulate loading conversion formulas
    await Future.delayed(const Duration(milliseconds: 500));
    // Temperature: (Celsius * 9/5) + 32
    // Distance: Meters * 3.28084
  }

  Future<void> _initializeDropdownOptions() async {
    // Simulate initializing dropdown options
    await Future.delayed(const Duration(milliseconds: 400));
    // Celsius to Fahrenheit, Meters to Feet
  }

  Future<void> _prepareNumberFormatting() async {
    // Simulate preparing number formatting configurations
    await Future.delayed(const Duration(milliseconds: 300));
    // Decimal precision, locale-specific formatting
  }

  Future<void> _checkSystemSettings() async {
    // Simulate checking system settings
    await Future.delayed(const Duration(milliseconds: 200));
    // Accessibility settings, reduced motion preferences
  }

  void _retryInitialization() {
    setState(() {
      _hasError = false;
      _errorMessage = '';
      _initializationComplete = false;
    });

    // Reset animations
    _progressAnimationController.reset();
    _logoAnimationController.reset();

    // Restart animations and initialization
    _logoAnimationController.forward();
    _initializeApp();
  }

  @override
  void dispose() {
    _logoAnimationController.dispose();
    _progressAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: AppTheme.lightTheme.colorScheme.primary,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
        child: SafeArea(
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppTheme.lightTheme.colorScheme.primary,
                  AppTheme.lightTheme.colorScheme.primary
                      .withValues(alpha: 0.8),
                ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Spacer to push content to center
                const Spacer(flex: 2),

                // App Logo Section
                AnimatedBuilder(
                  animation: _logoAnimationController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _logoScaleAnimation.value,
                      child: Opacity(
                        opacity: _logoOpacityAnimation.value,
                        child: _buildAppLogo(),
                      ),
                    );
                  },
                ),

                SizedBox(height: 4.h),

                // App Name
                AnimatedBuilder(
                  animation: _logoAnimationController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _logoOpacityAnimation.value,
                      child: Text(
                        'Unit Converter',
                        style: AppTheme.lightTheme.textTheme.headlineLarge
                            ?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                ),

                SizedBox(height: 1.h),

                // App Tagline
                AnimatedBuilder(
                  animation: _logoAnimationController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _logoOpacityAnimation.value * 0.8,
                      child: Text(
                        'Temperature & Distance Conversions',
                        style:
                            AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                ),

                const Spacer(flex: 1),

                // Loading Section
                _hasError ? _buildErrorSection() : _buildLoadingSection(),

                const Spacer(flex: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppLogo() {
    return Container(
      width: 25.w,
      height: 25.w,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Temperature icon
          Positioned(
            top: 3.w,
            left: 3.w,
            child: CustomIconWidget(
              iconName: 'thermostat',
              color: Colors.white,
              size: 6.w,
            ),
          ),
          // Distance/ruler icon
          Positioned(
            bottom: 3.w,
            right: 3.w,
            child: CustomIconWidget(
              iconName: 'straighten',
              color: Colors.white,
              size: 6.w,
            ),
          ),
          // Center conversion icon
          CustomIconWidget(
            iconName: 'swap_horiz',
            color: Colors.white,
            size: 8.w,
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingSection() {
    return Column(
      children: [
        // Progress Indicator
        SizedBox(
          width: 60.w,
          child: AnimatedBuilder(
            animation: _progressAnimation,
            builder: (context, child) {
              return LinearProgressIndicator(
                value: _progressAnimation.value,
                backgroundColor: Colors.white.withValues(alpha: 0.3),
                valueColor: AlwaysStoppedAnimation<Color>(
                  Colors.white,
                ),
                minHeight: 4,
              );
            },
          ),
        ),

        SizedBox(height: 2.h),

        // Loading Text
        AnimatedBuilder(
          animation: _progressAnimation,
          builder: (context, child) {
            String loadingText = 'Initializing...';
            if (_progressAnimation.value > 0.25) {
              loadingText = 'Loading conversion formulas...';
            }
            if (_progressAnimation.value > 0.5) {
              loadingText = 'Preparing interface...';
            }
            if (_progressAnimation.value > 0.75) {
              loadingText = 'Almost ready...';
            }

            return Text(
              loadingText,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.8),
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            );
          },
        ),
      ],
    );
  }

  Widget _buildErrorSection() {
    return Column(
      children: [
        // Error Icon
        CustomIconWidget(
          iconName: 'error_outline',
          color: Colors.white,
          size: 8.w,
        ),

        SizedBox(height: 2.h),

        // Error Message
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Text(
            _errorMessage,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        SizedBox(height: 3.h),

        // Retry Button
        ElevatedButton(
          onPressed: _retryInitialization,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: AppTheme.lightTheme.colorScheme.primary,
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.5.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomIconWidget(
                iconName: 'refresh',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 5.w,
              ),
              SizedBox(width: 2.w),
              Text(
                'Retry',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
