import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ConversionTypeDropdown extends StatelessWidget {
  final String selectedConversion;
  final Function(String?) onChanged;

  const ConversionTypeDropdown({
    super.key,
    required this.selectedConversion,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: DropdownButtonFormField<String>(
        value: selectedConversion,
        decoration: InputDecoration(
          labelText: 'Select Conversion Type',
          prefixIcon: Padding(
            padding: EdgeInsets.all(3.w),
            child: CustomIconWidget(
              iconName: 'swap_horiz',
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 6.w,
            ),
          ),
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
        ),
        items: const [
          DropdownMenuItem(
            value: 'celsius_to_fahrenheit',
            child: Text('Celsius to Fahrenheit'),
          ),
          DropdownMenuItem(
            value: 'meters_to_feet',
            child: Text('Meters to Feet'),
          ),
        ],
        onChanged: onChanged,
        style: AppTheme.lightTheme.textTheme.bodyLarge,
        dropdownColor: AppTheme.lightTheme.colorScheme.surface,
        icon: CustomIconWidget(
          iconName: 'keyboard_arrow_down',
          color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          size: 6.w,
        ),
      ),
    );
  }
}
