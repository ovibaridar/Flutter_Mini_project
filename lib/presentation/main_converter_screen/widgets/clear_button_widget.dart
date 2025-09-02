import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ClearButtonWidget extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isEnabled;

  const ClearButtonWidget({
    super.key,
    required this.onPressed,
    required this.isEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: ElevatedButton.icon(
        onPressed: isEnabled ? onPressed : null,
        icon: CustomIconWidget(
          iconName: 'clear',
          color: isEnabled
              ? Colors.white
              : AppTheme.lightTheme.colorScheme.onSurface
                  .withValues(alpha: 0.38),
          size: 5.w,
        ),
        label: Text(
          'Clear All',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            color: isEnabled
                ? Colors.white
                : AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.38),
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: isEnabled
              ? AppTheme.lightTheme.colorScheme.primary
              : AppTheme.lightTheme.colorScheme.onSurface
                  .withValues(alpha: 0.12),
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
          elevation: isEnabled ? 2.0 : 0.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(3.w),
          ),
          minimumSize: Size(double.infinity, 6.h),
        ),
      ),
    );
  }
}
