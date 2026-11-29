import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:delossantos_mobprog/screens/home_screen.dart';
import 'package:delossantos_mobprog/screens/newsfeed_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:delossantos_mobprog/screens/notification_screen.dart';
import 'package:delossantos_mobprog/constant.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Lab Activity",
          initialRoute: "/home",
          routes: {
            "/newsfeed": (context) => const NewsfeedScreen(),
            "/home": (context) => const HomeScreen(),
            "/notifications": (context) => const NotificationScreen(),
          },
                  theme: ThemeData(
            scaffoldBackgroundColor: fbBackground,
            primaryColor: fbPrimary,
            appBarTheme: const AppBarTheme(
              backgroundColor: fbCardColor,
              foregroundColor: fbPrimary,
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: fbCardColor,
              selectedItemColor: fbPrimary,
              unselectedItemColor: fbAccent,
            ),
            cardColor: fbCardColor,
          ),  
        );
      },
    );
  }
}