import 'package:flutter/material.dart';

// displays snackbar on potential error
Future<void> runAction(ScaffoldMessengerState messenger, Future<void> Function() action) async {
  try {
    await action();
  } on Exception catch (e) {
    // there should be logger
    print(e);
    messenger.showSnackBar(SnackBar(content: Text("Error ${e.toString()}")));
  }
}
