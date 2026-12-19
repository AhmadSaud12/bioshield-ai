import 'package:bioshield_ai/services/background_sync_service.dart';
import 'package:flutter/widgets.dart';

class SyncObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _triggerSync();
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _triggerSync();
  }

  Future<void> _triggerSync() async {
    await BackgroundSyncService().processPendingSync();
  }
}
