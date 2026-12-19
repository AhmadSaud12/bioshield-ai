import 'package:bioshield_ai/providers/sync_provider.dart';

class DemoDataService {
  static Future<void> seedDemoData(SyncService syncService) async {
    final demoLogs = [
      {'type': 'routine', 'category': 'feeding', 'description': 'Feed distributed to Shed 1 - 50kg', 'severity': 'normal'},
      {'type': 'routine', 'category': 'watering', 'description': 'Water supply checked - all tanks full', 'severity': 'normal'},
      {'type': 'routine', 'category': 'cleaning', 'description': 'Shed 2 disinfection completed', 'severity': 'normal'},
      {'type': 'alert', 'category': 'mortality', 'description': '2 mortalities in Shed 3 - under observation', 'severity': 'high'},
      {'type': 'routine', 'category': 'vaccination', 'description': 'FMD vaccine administered to batch A', 'severity': 'normal'},
      {'type': 'alert', 'category': 'feeding', 'description': 'Feed intake drop detected in Shed 1', 'severity': 'medium'},
      {'type': 'routine', 'category': 'medication', 'description': 'Deworming medication given to Shed 2', 'severity': 'normal'},
      {'type': 'routine', 'category': 'cleaning', 'description': 'Daily cleaning completed for all sheds', 'severity': 'normal'},
      {'type': 'alert', 'category': 'watering', 'description': 'Water pH abnormal in Shed 4', 'severity': 'medium'},
      {'type': 'routine', 'category': 'vaccination', 'description': 'Newcastle disease vaccine - batch B', 'severity': 'normal'},
    ];

    for (final log in demoLogs) {
      await syncService.enqueueLog(
        type: log['type'] as String,
        category: log['category'] as String,
        description: log['description'] as String,
        severity: log['severity'] as String,
      );
    }
  }
}
