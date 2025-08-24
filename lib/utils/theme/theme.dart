import 'package:flip/utils/theme/palette.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    return _buildTheme(context, isDark: false);
  }

  static ThemeData darkTheme(BuildContext context) {
    return _buildTheme(context, isDark: true);
  }

  static ThemeData _buildTheme(BuildContext context, {required bool isDark}) {
    final TextTheme interTextTheme = GoogleFonts.interTextTheme(
      Theme.of(context).textTheme,
    );

    return ThemeData(
      // pageTransitionsTheme: PageTransitionsTheme(
      //   builders: {
      //     TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
      //     TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      //   },
      // ),
      dialogTheme: DialogThemeData(backgroundColor: Colors.white),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
      ),
      timePickerTheme: TimePickerThemeData(backgroundColor: Colors.white),
      datePickerTheme: DatePickerThemeData(backgroundColor: Colors.white),
      scaffoldBackgroundColor: Colors.white,
      colorScheme: ColorScheme.fromSeed(seedColor: AppPalette.green),
      textTheme: interTextTheme,
      dividerTheme: DividerThemeData(thickness: 0.3),
      appBarTheme: AppBarTheme(
        elevation: 0,
        titleTextStyle: interTextTheme.titleLarge!.copyWith(
          fontWeight: FontWeight.w600,
        ),
        scrolledUnderElevation: 0,
        centerTitle: false,
        backgroundColor: Colors.white,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: Colors.white,
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white,
        padding: EdgeInsets.all(4),
        side: BorderSide(color: AppPalette.black.withAlpha(50)),
        labelStyle: TextStyle(fontSize: 12, color: Colors.black),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      ),
      listTileTheme: ListTileThemeData(
        titleTextStyle: TextStyle(fontSize: 14, color: Colors.black),
      ),
      dividerColor: Colors.blueGrey,
      splashFactory: NoSplash.splashFactory,
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: Size(double.infinity, 56),
          foregroundColor: AppPalette.black,
          side: BorderSide(color: AppPalette.black.withAlpha(50)),
          textStyle: GoogleFonts.inter(fontWeight: FontWeight.w400),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: Size(double.infinity, 56),
          textStyle: GoogleFonts.inter(fontWeight: FontWeight.w400),
          backgroundColor: AppPalette.darkgreen,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
