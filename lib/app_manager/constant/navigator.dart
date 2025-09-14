import 'package:flutter/material.dart';

class MyNavigator {
  static void pop(context) {
    Navigator.pop(context);
  }

  static Future push(context, Widget route, {Object? arguments}) async {
    var data = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) {
          return route;
        },
        settings: RouteSettings(
          arguments: arguments,
        ),
      ),
    );
    return data;
  }

  static pushReplacement(context, route, {String? routeName}) async {
    var data = await Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            settings: routeName != null ? RouteSettings(name: routeName) : null,
            builder: (BuildContext context) {
              return route;
            }));
    return data;
  }

  static pushAndRemoveUntil(context, Widget route) async {
    var data = await Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) => route,
      ),
      (route) => false,
    );
    return data;
  }

  static navigateTransparent(context, route) async {
    var data = await Navigator.push(
        context,
        PageRouteBuilder(
          opaque: false,
          pageBuilder: (BuildContext context, Animation<double> animation,
              Animation<double> secondaryAnimation) {
            return route;
          },
          transitionsBuilder: (context, a1, a2, widget) {
            const begin = Offset(0.0, 1.0);
            const end = Offset.zero;
            const curve = Curves.ease;

            var tweenVar = Tween(begin: begin, end: end);
            final curvedAnimatio = CurvedAnimation(parent: a1, curve: curve);

            return SlideTransition(position: tweenVar.animate(curvedAnimatio));

            // return widget;
          },
          transitionDuration: const Duration(milliseconds: 200),
        ));
    return data;
  }
}
