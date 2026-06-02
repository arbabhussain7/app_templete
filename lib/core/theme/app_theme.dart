// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import '../../config/constants/app_colors.dart';
// import '../../config/constants/app_text_styles.dart';
// import '../../config/constants/app_constants.dart';

// class AppTheme {
//   AppTheme._();

//   // ─── Light Theme ────────────────────────────────────────────
//   static ThemeData get lightTheme {
//     return ThemeData(
//       useMaterial3: true,
//       brightness: Brightness.light,
//       primaryColor: AppColors.primary,
//       scaffoldBackgroundColor: AppColors.background,
//       colorScheme: const ColorScheme.light(
//         primary: AppColors.primary,
//         secondary: AppColors.secondary,
//         error: AppColors.error,
//         surface: AppColors.surface,
//         onPrimary: AppColors.white,
//         onSecondary: AppColors.white,
//         onSurface: AppColors.textPrimary,
//         onError: AppColors.white,
//       ),
//       appBarTheme: const AppBarTheme(
//         backgroundColor: AppColors.surface,
//         foregroundColor: AppColors.textPrimary,
//         elevation: 0,
//         centerTitle: true,
//         systemOverlayStyle: SystemUiOverlayStyle(
//           statusBarColor: Colors.transparent,
//           statusBarIconBrightness: Brightness.dark,
//         ),
//         titleTextStyle: AppTextStyles.headlineMedium,
//       ),
//       cardTheme: CardTheme(
//         color: AppColors.surface,
//         elevation: AppConstants.cardElevation,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppConstants.borderRadius),
//         ),
//         shadowColor: AppColors.shadow,
//       ),
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: AppColors.primary,
//           foregroundColor: AppColors.white,
//           minimumSize: const Size(double.infinity, 52),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
//           ),
//           textStyle: AppTextStyles.labelLarge,
//           elevation: 2,
//         ),
//       ),
//       outlinedButtonTheme: OutlinedButtonThemeData(
//         style: OutlinedButton.styleFrom(
//           foregroundColor: AppColors.primary,
//           minimumSize: const Size(double.infinity, 52),
//           side: const BorderSide(color: AppColors.primary),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
//           ),
//           textStyle: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
//         ),
//       ),
//       textButtonTheme: TextButtonThemeData(
//         style: TextButton.styleFrom(
//           foregroundColor: AppColors.primary,
//           textStyle: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
//         ),
//       ),
//       inputDecorationTheme: InputDecorationTheme(
//         fillColor: AppColors.surface,
//         filled: true,
//         contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppConstants.inputBorderRadius),
//           borderSide: const BorderSide(color: AppColors.border),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppConstants.inputBorderRadius),
//           borderSide: const BorderSide(color: AppColors.border),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppConstants.inputBorderRadius),
//           borderSide: const BorderSide(color: AppColors.primary, width: 2),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppConstants.inputBorderRadius),
//           borderSide: const BorderSide(color: AppColors.error),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppConstants.inputBorderRadius),
//           borderSide: const BorderSide(color: AppColors.error, width: 2),
//         ),
//         hintStyle: AppTextStyles.hint,
//         labelStyle: AppTextStyles.bodyMedium,
//         errorStyle: AppTextStyles.error,
//       ),
//       dividerTheme: const DividerThemeData(
//         color: AppColors.divider,
//         thickness: 1,
//         space: 1,
//       ),
//       bottomNavigationBarTheme: const BottomNavigationBarThemeData(
//         backgroundColor: AppColors.surface,
//         selectedItemColor: AppColors.primary,
//         unselectedItemColor: AppColors.textHint,
//         type: BottomNavigationBarType.fixed,
//         elevation: 8,
//       ),
//       snackBarTheme: SnackBarThemeData(
//         backgroundColor: AppColors.textPrimary,
//         contentTextStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.white),
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//       dialogTheme: DialogTheme(
//         backgroundColor: AppColors.surface,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppConstants.borderRadius),
//         ),
//         titleTextStyle: AppTextStyles.headlineSmall,
//         contentTextStyle: AppTextStyles.bodyMedium,
//       ),
//       checkboxTheme: CheckboxThemeData(
//         fillColor: WidgetStateProperty.resolveWith((states) {
//           if (states.contains(WidgetState.selected)) return AppColors.primary;
//           return AppColors.transparent;
//         }),
//       ),
//     );
//   }

//   // ─── Dark Theme ─────────────────────────────────────────────
//   static ThemeData get darkTheme {
//     return ThemeData(
//       useMaterial3: true,
//       brightness: Brightness.dark,
//       primaryColor: AppColors.primary,
//       scaffoldBackgroundColor: AppColors.backgroundDark,
//       colorScheme: const ColorScheme.dark(
//         primary: AppColors.primary,
//         secondary: AppColors.secondary,
//         error: AppColors.error,
//         surface: AppColors.surfaceDark,
//         onPrimary: AppColors.white,
//         onSecondary: AppColors.white,
//         onSurface: AppColors.textPrimaryDark,
//         onError: AppColors.white,
//       ),
//       appBarTheme: const AppBarTheme(
//         backgroundColor: AppColors.surfaceDark,
//         foregroundColor: AppColors.textPrimaryDark,
//         elevation: 0,
//         centerTitle: true,
//         systemOverlayStyle: SystemUiOverlayStyle(
//           statusBarColor: Colors.transparent,
//           statusBarIconBrightness: Brightness.light,
//         ),
//         titleTextStyle: TextStyle(
//           fontSize: 20,
//           fontWeight: FontWeight.w600,
//           color: AppColors.textPrimaryDark,
//         ),
//       ),
//       cardTheme: CardTheme(
//         color: AppColors.cardDark,
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppConstants.borderRadius),
//         ),
//       ),
//       inputDecorationTheme: InputDecorationTheme(
//         fillColor: AppColors.surfaceDark,
//         filled: true,
//         contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppConstants.inputBorderRadius),
//           borderSide: const BorderSide(color: AppColors.borderDark),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppConstants.inputBorderRadius),
//           borderSide: const BorderSide(color: AppColors.borderDark),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppConstants.inputBorderRadius),
//           borderSide: const BorderSide(color: AppColors.primary, width: 2),
//         ),
//       ),
//     );
//   }
// }
