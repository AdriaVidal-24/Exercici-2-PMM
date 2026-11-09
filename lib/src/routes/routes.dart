import 'package:exercici2/src/screens/alert_screen.dart';
import 'package:exercici2/src/screens/avatar_screen.dart';
import 'package:exercici2/src/screens/home_screen.dart';
import 'package:flutter/material.dart';

Map<String, WidgetBuilder> getRoutes() {
  return <String, WidgetBuilder> {
    '/'         :(BuildContext context) => HomePage(),
    'alert'         :(BuildContext context) => AlertPage(),
    'avatar'         :(BuildContext context) => AvatarPage(),
  };
}
