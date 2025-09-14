import 'package:flutter/material.dart';
import 'package:ganesh_marble/view/login_screen.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:ganesh_marble/view_model/login_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    //var meraColor = const Color.fromARGB(255, 243, 101, 19);
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=>LoginViewModel()),
      ],
      child: MaterialApp(
        title: 'Main Page',
        debugShowCheckedModeBanner: true,
        theme: ThemeData(
          primarySwatch: Colors.orange,
        ),
        // routes: {
        //   'home' :(context) => HomePage(),
        // },
        home: AnimatedSplashScreen(
          splash: Icons.home,
          duration: 3000,
          backgroundColor: Colors.orange,
          nextScreen: const LoginPage(),
        ),
      ),
    );
  }
}
