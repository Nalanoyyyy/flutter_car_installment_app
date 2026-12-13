import 'package:material_ui/material_ui.dart';
import 'views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const CarInstallmentApp());
}

class CarInstallmentApp extends StatelessWidget {
  const CarInstallmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'คำนวณงวดรถ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF071626)),
        textTheme: GoogleFonts.kanitTextTheme(),
        useMaterial3: true,
      ),
      home: const SplashScreenUi(),
    );
  }
}