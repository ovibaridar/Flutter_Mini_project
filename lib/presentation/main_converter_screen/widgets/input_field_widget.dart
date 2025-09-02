import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class InputFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String selectedConversion;
  final String? errorText;
  final Function(String) onChanged;

  const InputFieldWidget({
    super.key,
    required this.controller,
    required this.selectedConversion,
    this.errorText,
    required this.onChanged,
  });

  String _getInputLabel() {
    switch (selectedConversion) {
      case 'celsius_to_fahrenheit':
        return 'Enter temperature in Celsius';
      case 'meters_to_feet':
        return 'Enter distance in Meters';
      default:
        return 'Enter value';
    }
  }

  String _getInputUnit() {
    switch (selectedConversion) {
      case 'celsius_to_fahrenheit':
        return '°C';
      case 'meters_to_feet':
        return 'm';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
        ],
        decoration: InputDecoration(
          labelText: _getInputLabel(),
          hintText: 'Enter numeric value',
          suffixText: _getInputUnit(),
          suffixStyle: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
            color: AppTheme.lightTheme.colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.all(3.w),
            child: CustomIconWidget(
              iconName: selectedConversion == 'celsius_to_fahrenheit'
                  ? 'thermostat'
                  : 'straighten',
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 6.w,
            ),
          ),
          errorText: errorText,
          contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3.w),
            borderSide: BorderSide(
              color: AppTheme.lightTheme.colorScheme.outline,
              width: 1.0,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3.w),
            borderSide: BorderSide(
              color: AppTheme.lightTheme.colorScheme.outline,
              width: 1.0,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3.w),
            borderSide: BorderSide(
              color: AppTheme.lightTheme.colorScheme.primary,
              width: 2.0,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3.w),
            borderSide: BorderSide(
              color: AppTheme.lightTheme.colorScheme.error,
              width: 1.0,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3.w),
            borderSide: BorderSide(
              color: AppTheme.lightTheme.colorScheme.error,
              width: 2.0,
            ),
          ),
        ),
        style: AppTheme.lightTheme.textTheme.bodyLarge,
        onChanged: onChanged,
      ),
    );
  }
}
