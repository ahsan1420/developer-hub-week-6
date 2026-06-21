import 'package:flutter/widgets.dart';

class themeprovider extends ChangeNotifier {
  bool isdark = false;
  void changetheme() {
    isdark = !isdark;
    notifyListeners();
  }
}
