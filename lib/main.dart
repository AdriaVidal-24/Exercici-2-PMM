import 'package:exercici2/src/routes/routes.dart';
import 'package:exercici2/src/screens/alert_screen.dart';
import 'package:exercici2/src/screens/avatar_screen.dart';
import 'package:exercici2/src/screens/home_screen.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute: (RouteSettings settings) {
        return MaterialPageRoute(
          builder: (BuildContext context) => AlertPage()
        );
      },
      debugShowCheckedModeBanner: false,
      title: 'Components',
      // home: HomePage(),
      initialRoute: '/',
      routes: getRoutes(),
    );
}
}