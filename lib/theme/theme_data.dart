import 'package:squareone_community/constants/app_exports.dart';

class AppTheme {
  static const Color lightGrey = Color(0xFFDFDFDF);
  static const Color grey = Color(0xFF757575);
  static const Color mediumGrey = Color(0xFFCDCDCD);
  static const Color white = Color(0xFFFFFFFF);
  static const Color green = Color(0xFF4CAF50);
  static const Color darkGrey = Color.fromARGB(255, 0, 0, 0);
  static const Color red = Color(0xFFC42737);
  static const Color transparent = Color(0x00000000);
  static TextStyle greenText({
    double? fontSize,
    bool? isBold,
  }) {
    return GoogleFonts.montserrat(
      fontSize: fontSize ?? 18,
      fontWeight: isBold ?? false ? FontWeight.w500 : FontWeight.normal,
      color: green,
    );
  }

  static TextStyle darkText({
    required context,
    double? fontSize,
    bool? isBold,
  }) {
    return GoogleFonts.montserrat(
      fontSize: fontSize ?? 18,
      fontWeight: isBold ?? false ? FontWeight.w600 : FontWeight.normal,
      color: Theme.of(context).colorScheme.tertiary,
    );
  }

  static TextStyle whiteText({
    double? fontSize,
    bool? isBold,
  }) {
    return GoogleFonts.montserrat(
      fontSize: fontSize ?? 18,
      fontWeight: isBold ?? false ? FontWeight.w500 : FontWeight.normal,
      color: white,
    );
  }

  static TextStyle redText({
    double? fontSize,
    bool? isBold,
  }) {
    return GoogleFonts.montserrat(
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
    return GoogleFonts.montserrat(
      fontSize: fontSize ?? 18,
      fontWeight: isBold ?? false ? FontWeight.w500 : FontWeight.normal,
      color: Theme.of(context).colorScheme.tertiary,
    );
  }

  static ThemeData lightTheme = ThemeData(
    iconTheme: const IconThemeData(color: red),
    colorScheme: const ColorScheme.light(
      surface: white,
      primary: red,
      secondary: grey,
      onPrimary: white,
      tertiary: darkGrey,
      inversePrimary: lightGrey,
      brightness: Brightness.light,
    ),
  );
  // static ThemeData darkTheme = ThemeData(
  //   colorScheme: ColorScheme.dark(
  //     surface: Colors.grey.shade900,
  //     primary: green,
  //     secondary: Colors.black,
  //     tertiary: const Color(0xFFFFFFFF),
  //     onPrimary: Colors.grey.shade900,
  //     inversePrimary: lightGrey,
  //   brightness: Brightness.light
  //   ),
  // );
}
