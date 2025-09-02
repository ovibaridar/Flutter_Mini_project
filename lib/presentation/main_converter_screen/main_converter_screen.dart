import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/clear_button_widget.dart';
import './widgets/conversion_type_dropdown.dart';
import './widgets/input_field_widget.dart';
import './widgets/result_display_widget.dart';

class MainConverterScreen extends StatefulWidget {
  const MainConverterScreen({super.key});

  @override
  State<MainConverterScreen> createState() => _MainConverterScreenState();
}

class _MainConverterScreenState extends State<MainConverterScreen> {
  final TextEditingController _inputController = TextEditingController();
  String _selectedConversion = 'celsius_to_fahrenheit';
  double? _result;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _inputController.addListener(_onInputChanged);
  }

  @override
  void dispose() {
    _inputController.removeListener(_onInputChanged);
    _inputController.dispose();
    super.dispose();
  }

  void _onInputChanged() {
    final input = _inputController.text.trim();

    if (input.isEmpty) {
      setState(() {
        _result = null;
        _errorText = null;
      });
      return;
    }

    try {
      final value = double.parse(input);
      _performConversion(value);
      setState(() {
        _errorText = null;
      });
    } catch (e) {
      setState(() {
        _result = null;
        _errorText = 'Please enter a valid number';
      });
    }
  }

  void _performConversion(double value) {
    double convertedValue;

    switch (_selectedConversion) {
      case 'celsius_to_fahrenheit':
        convertedValue = (value * 9 / 5) + 32;
        break;
      case 'meters_to_feet':
        convertedValue = value * 3.28084;
        break;
      default:
        convertedValue = 0;
    }

    setState(() {
      _result = convertedValue;
    });

    // Provide haptic feedback for successful conversion
    HapticFeedback.lightImpact();
  }

  void _onConversionTypeChanged(String? newValue) {
    if (newValue != null && newValue != _selectedConversion) {
      setState(() {
        _selectedConversion = newValue;
        _result = null;
        _errorText = null;
      });

      // Recalculate if there's input
      if (_inputController.text.trim().isNotEmpty) {
        _onInputChanged();
      }
    }
  }

  void _clearAll() {
    setState(() {
      _inputController.clear();
      _result = null;
      _errorText = null;
    });

    // Provide haptic feedback for clear action
    HapticFeedback.selectionClick();
  }

  bool get _isClearEnabled =>
      _inputController.text.trim().isNotEmpty || _result != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Unit Converter',
          style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppTheme.lightTheme.colorScheme.surface,
        foregroundColor: AppTheme.lightTheme.colorScheme.onSurface,
        elevation: 1.0,
        centerTitle: true,
        leading: CustomIconWidget(
          iconName: 'calculate',
          color: AppTheme.lightTheme.colorScheme.primary,
          size: 6.w,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 2.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quick & Reliable Conversions',
                        style:
                            AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                          color: AppTheme.lightTheme.colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        'Convert temperatures and distances with precision',
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 3.h),

                // Conversion Type Dropdown
                ConversionTypeDropdown(
                  selectedConversion: _selectedConversion,
                  onChanged: _onConversionTypeChanged,
                ),

                SizedBox(height: 3.h),

                // Input Field
                InputFieldWidget(
                  controller: _inputController,
                  selectedConversion: _selectedConversion,
                  errorText: _errorText,
                  onChanged: (value) => _onInputChanged(),
                ),

                SizedBox(height: 3.h),

                // Result Display
                ResultDisplayWidget(
                  result: _result,
                  selectedConversion: _selectedConversion,
                ),

                SizedBox(height: 4.h),

                // Clear Button
                ClearButtonWidget(
                  onPressed: _clearAll,
                  isEnabled: _isClearEnabled,
                ),

                SizedBox(height: 3.h),

                // Information Card
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(3.w),
                    border: Border.all(
                      color: AppTheme.lightTheme.colorScheme.outline
                          .withValues(alpha: 0.3),
                      width: 1.0,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CustomIconWidget(
                            iconName: 'info_outline',
                            color: AppTheme.lightTheme.colorScheme.primary,
                            size: 5.w,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            'Conversion Formulas',
                            style: AppTheme.lightTheme.textTheme.titleMedium
                                ?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        '• Celsius to Fahrenheit: (°C × 9/5) + 32\n• Meters to Feet: m × 3.28084',
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
