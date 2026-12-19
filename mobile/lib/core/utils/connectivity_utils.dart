import 'package:connectivity_plus/connectivity_plus.dart' as connectivity_plus;

class Connectivity {
  static Future<List<connectivity_plus.ConnectivityResult>> checkConnectivity() {
    return connectivity_plus.Connectivity().checkConnectivity();
  }

  static Stream<List<connectivity_plus.ConnectivityResult>> get onConnectivityChanged {
    return connectivity_plus.Connectivity().onConnectivityChanged;
  }
}
