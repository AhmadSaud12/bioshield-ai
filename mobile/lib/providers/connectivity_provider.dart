import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

enum ConnectivityStatus { online, offline, unknown }

class ConnectivityProvider extends StateNotifier<ConnectivityStatus> {
  ConnectivityProvider() : super(ConnectivityStatus.unknown) {
    _init();
  }

  Future<void> _init() async {
    try {
      final result = await Connectivity().checkConnectivity();
      if (result.any((r) => r != ConnectivityResult.none)) {
        state = ConnectivityStatus.online;
      } else {
        state = ConnectivityStatus.offline;
      }

      Connectivity().onConnectivityChanged.listen((results) {
        if (results.any((r) => r != ConnectivityResult.none)) {
          state = ConnectivityStatus.online;
        } else {
          state = ConnectivityStatus.offline;
        }
      });
    } catch (e) {
      state = ConnectivityStatus.offline;
    }
  }
}

final connectivityProvider = StateNotifierProvider<ConnectivityProvider, ConnectivityStatus>((ref) {
  return ConnectivityProvider();
});
