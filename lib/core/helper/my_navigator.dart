import 'package:flutter/material.dart';

enum NavigatorStatee { push, pushReplace, pushRemove }

Future<T?> goTo<T>(
  BuildContext context, {
  required Widget page,
  NavigatorStatee state = NavigatorStatee.push,
}) async {
  var pageRoute = MaterialPageRoute<T>(builder: (context) => page);

  switch (state) {
    case NavigatorStatee.push:
      return Navigator.push<T>(context, pageRoute);
    case NavigatorStatee.pushReplace:
      return Navigator.pushReplacement(context, pageRoute);
    case NavigatorStatee.pushRemove:
      return Navigator.pushAndRemoveUntil<T>(context, pageRoute, (r) => false);
  }
}
