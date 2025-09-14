import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  _navigateToHome() {
    Future.delayed(const Duration(milliseconds: 1500), () {});
    Navigator.of(context).push(_createRoute());

    // Navigator.push(
    //     context, MaterialPageRoute(builder: (context) => const LoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    return null!;

    // return const Center(
    //   child: Text('Splash'),
    // );
  }

  Route _createRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const LoginPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        var tweenVar = Tween(begin: begin, end: end);
        final curvedAnimatio = CurvedAnimation(parent: animation, curve: curve);
        // .chain(CurveTween(curve: curve));
        return SlideTransition(
          position: tweenVar.animate(curvedAnimatio),
          // animation.drive(tweenVar),
          child: child,
        );
      },
    );
  }
}
