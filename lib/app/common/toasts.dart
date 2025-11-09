import 'dart:ui';

import 'package:fluttertoast/fluttertoast.dart';

Future<bool?> customToast({context, required String message, required Color textColor, required Color backgroundColor}) async {
  return Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 3,
      backgroundColor: backgroundColor,
      textColor: textColor,
      fontSize: 16.0);
}