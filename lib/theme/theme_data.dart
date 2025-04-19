import 'package:squareone_community/constants/app_exports.dart';

class AppTheme {
  static const Color lightGrey = Color(0xFFDFDFDF);
  static const Color grey = Color(0xFF757575);
  static const Color mediumGrey = Color(0xFFCDCDCD);
  static const Color white = Color(0xFFFFFFFF);
  static const Color green = Color(0xFF4CAF50);
  static const Color darkGrey = Color(0xFF000000);
  static const Color red = Color(0xFFC42737);
  static const Color transparent = Color(0x00000000);
  static TextStyle blackText({
    double? fontSize,
    FontWeight? fontWeight,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 18,
      fontWeight: fontWeight ?? FontWeight.normal,
      color: darkGrey,
    );
  }

  static TextStyle darkText({
    required context,
    double? fontSize,
    bool? isBold,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 18,
      fontWeight: isBold ?? false ? FontWeight.w500 : FontWeight.normal,
      color: Theme.of(context).colorScheme.tertiary,
    );
  }

  static TextStyle whiteText({
    double? fontSize,
    bool? isBold,
    required FontWeight? fontWeight,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 18,
      fontWeight: fontWeight,
      color: white,
    );
  }

  static TextStyle lightText({
    double? fontSize,
    bool? isBold,
    required context,
    FontWeight? fontWeight,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 18,
      fontWeight: fontWeight,
      color: Theme.of(context).colorScheme.inversePrimary,
    );
  }

  static TextStyle redText({
    double? fontSize,
    required context,
    bool? isBold,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 18,
      fontWeight: isBold ?? false ? FontWeight.w500 : FontWeight.normal,
      color: red,
    );
  }

  static TextStyle greyText({
    required context,
    double? fontSize,
    bool? isBold,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 18,
      fontWeight: isBold ?? false ? FontWeight.w500 : FontWeight.normal,
      color: Theme.of(context).colorScheme.tertiaryFixedDim,
    );
  }

  static ThemeData lightTheme = ThemeData(
    iconTheme: const IconThemeData(color: darkGrey),
    colorScheme: ColorScheme.light(
      onSurface: darkGrey,
      surface: white,
      primary: red,
      secondary: grey,
      onPrimary: Color(0xFFE0E0E0),
      tertiary: darkGrey,
      onTertiary: red,
      tertiaryFixedDim: const Color(0xFF616161),
      scrim: Colors.grey.shade300,
      onSecondary: Color(0xFFD3D3D3),
      inversePrimary: darkGrey,
      onPrimaryContainer: Colors.grey.shade200,
      brightness: Brightness.dark,
    ),
    brightness: Brightness.dark,
  );
  static ThemeData darkTheme = ThemeData(
    iconTheme: const IconThemeData(color: lightGrey),
    colorScheme: ColorScheme.dark(
      onSurface: lightGrey,
      surface: const Color(0xFF18181B),
      primary: red,
      secondary: Colors.black,
      tertiary: Colors.grey.shade300,
      onTertiary: Colors.grey.shade300,
      tertiaryFixedDim: const Color(0xFF757575),
      onPrimary: Colors.grey.shade900,
      onSecondary: Colors.grey.shade900,
      inversePrimary: lightGrey,
      onPrimaryContainer: Colors.grey.shade900,
      scrim: Colors.grey.shade800,
      brightness: Brightness.light,
    ),
    brightness: Brightness.light,
  );
}
