import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class NativeViewModel extends ChangeNotifier {
  static const MethodChannel _channel = MethodChannel('com.example.methodchannel/native');

  String? lastError;

  Future<void> showToast() async {
    try {
      await _channel.invokeMethod('showToast');
      lastError = null;
      notifyListeners();
    } on PlatformException catch (e) {
      lastError = e.message ?? 'Erro desconhecido';
      notifyListeners();
    }
  }

  Future<void> showAlertDialog() async {
    try {
      await _channel.invokeMethod('showAlertDialog');
      lastError = null;
      notifyListeners();
    } on PlatformException catch (e) {
      lastError = e.message ?? 'Erro desconhecido';
      notifyListeners();
    }
  }
}
