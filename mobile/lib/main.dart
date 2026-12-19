import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/app.dart';
import 'package:bioshield_ai/services/sync_observer.dart';
import 'package:bioshield_ai/providers/connectivity_provider.dart';
import 'package:bioshield_ai/providers/sync_status_provider.dart';
import 'package:bioshield_ai/providers/database_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: App()));
}
