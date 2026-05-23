import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:handintellect/app/constants/api_key.dart';
import 'package:handintellect/modules/auth/authProvider.dart';
import 'package:handintellect/modules/Home/screenHome.dart';
import 'package:handintellect/modules/Login/screenLogin.dart';
import 'package:handintellect/modules/Signup/screenSignup.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  //Bindings
  WidgetsFlutterBinding.ensureInitialized();
  final authProvider = AuthProvider();

  //API
  await authProvider.autoLogin();
  Gemini.init(apiKey: gemini_api_key);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => authProvider),
      ],
      child: MyApp(authProvider: authProvider),
    ),
  );
}



class MyApp extends StatelessWidget {
  final AuthProvider authProvider;
  const MyApp({super.key, required this.authProvider});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: '/',
          routes: {
            '/': (context) => authProvider.token != null
                ? const HomeScreen() //Login Screen - default option
                :  const LoginScreen(), //Login Screen - default option
            '/login': (context) => const LoginScreen(),
            '/signup': (context) => const SignupScreen(),
            '/home': (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}