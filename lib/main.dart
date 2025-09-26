 //import 'package:carcheck/screens/login/login_screen.dart';
  //import 'package:carcheck/screens/home/car_details_page.dart';
 import 'package:carcheck/screens/lottie/first_lottie.dart';
 //import 'package:carcheck/screens/home/home_screen.dart';
 //import 'package:carcheck/screens/login/otp_screen.dart';
 import 'package:flutter/material.dart';
 //import 'screens/register/register_screen.dart';
 //import 'package:carcheck/screens/login/forget_pass.dart';
 //import 'package:carcheck/screens/login/change_pass.dart';
 //import 'package:carcheck/screens/menu/contact_us.dart';
 //import 'package:carcheck/screens/menu/menu_secreen.dart';
 //import 'package:carcheck/screens/menu/profile.dart';
 //import 'package:carcheck/screens/menu/change_password.dart';
 void main() {
   runApp(const MyApp());
 }

 class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override Widget build(BuildContext context) {
     return MaterialApp(
       debugShowCheckedModeBanner: false,
       //home:const HomeScreen(),
       //home: const ForgotPasswordScreen(),
       //home: const RegisterScreen(),
       //home: const LoginScreen(),
      // home: const ChangePassForgot(),
       // home:  ContactUsPage(),
        // home: SettingsMenuPage(),
       //home: ProfileScreen( initialName: 'haneen bunyan', initialEmail: 'haneen@yahoo.com', initialZip: '962',),
       //home: ChangePass1(),
      // home:OTPScreen(),
       home: FirstLottie(),
       //home: CarInfoScreen(vin: '', ),


     );
   }
 }
