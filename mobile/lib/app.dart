import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:bioshield_ai/core/theme/theme.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/providers/language_provider.dart';
import 'package:bioshield_ai/features/splash/splash_screen.dart';
import 'package:bioshield_ai/features/onboarding/onboarding_screen.dart';
import 'package:bioshield_ai/features/role_selection/role_selection_screen.dart';
import 'package:bioshield_ai/features/worker/worker_home_screen.dart';
import 'package:bioshield_ai/features/worker/scan_qr_screen.dart';
import 'package:bioshield_ai/features/worker/add_log_screen.dart';
import 'package:bioshield_ai/features/worker/disinfection_log_screen.dart';
import 'package:bioshield_ai/features/worker/carcass_disposal_log_screen.dart';
import 'package:bioshield_ai/features/worker/my_logs_screen.dart';
import 'package:bioshield_ai/features/worker/alerts_screen.dart';
import 'package:bioshield_ai/features/worker/profile_screen.dart';
import 'package:bioshield_ai/features/vet/vet_dashboard_screen.dart';
import 'package:bioshield_ai/features/vet/animal_details_screen.dart';
import 'package:bioshield_ai/features/vet/health_history_screen.dart';
import 'package:bioshield_ai/features/vet/farm_details_screen.dart';
import 'package:bioshield_ai/features/vet/exposure_check_screen.dart';
import 'package:bioshield_ai/features/vet/visit_case_report_screen.dart';
import 'package:bioshield_ai/features/vet/alerts_screen.dart';
import 'package:bioshield_ai/features/vet/profile_screen.dart';
import 'package:bioshield_ai/features/manager/manager_dashboard_screen.dart';
import 'package:bioshield_ai/features/manager/farm_map_screen.dart';
import 'package:bioshield_ai/features/manager/reports_screen.dart';
import 'package:bioshield_ai/features/manager/alerts_screen.dart';
import 'package:bioshield_ai/features/manager/profile_screen.dart';

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  String _role = 'worker';

  @override
  Widget build(BuildContext context) {
    final language = ref.watch(languageProviderNotifier);

    return MaterialApp(
      title: 'Biosheild AI',
      theme: AppTheme.lightTheme(_role),
      locale: Locale(language),
      supportedLocales: const [
        Locale('en'),
        Locale('hi'),
        Locale('kn'),
        Locale('mr'),
        Locale('pa'),
        Locale('or'),
        Locale('bn'),
        Locale('gu'),
        Locale('ml'),
        Locale('as'),
        Locale('ta'),
        Locale('te'),
        Locale('ks'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/role-selection': (context) => const RoleSelectionScreen(),
        '/worker-home': (context) => const WorkerHomeScreen(role: 'worker'),
        '/vet-dashboard': (context) => const VetDashboardScreen(role: 'vet'),
        '/manager-dashboard': (context) => const ManagerDashboardScreen(role: 'manager'),
        '/scan-qr': (context) => const ScanQrScreen(role: 'worker'),
        '/add-log': (context) => const AddLogScreen(role: 'worker'),
        '/disinfection-log': (context) => const DisinfectionLogScreen(role: 'worker'),
        '/carcass-log': (context) => const CarcassDisposalLogScreen(role: 'worker'),
        '/my-logs': (context) => const MyLogsScreen(role: 'worker'),
        '/worker-alerts': (context) => const AlertsScreen(role: 'worker'),
        '/worker-profile': (context) => const ProfileScreen(role: 'worker'),
        '/animal-details': (context) => const AnimalDetailsScreen(role: 'vet', animalId: 'IND-12345'),
        '/health-history': (context) => const HealthHistoryScreen(role: 'vet', animalId: 'IND-12345'),
        '/farm-details': (context) => const FarmDetailsScreen(role: 'vet', farmId: 'FARM-1'),
        '/exposure-check': (context) => const ExposureCheckScreen(role: 'vet'),
        '/visit-report': (context) => const VisitCaseReportScreen(role: 'vet'),
        '/vet-alerts': (context) => const VetAlertsScreen(role: 'vet'),
        '/vet-profile': (context) => const VetProfileScreen(role: 'vet'),
        '/farm-map': (context) => const FarmMapScreen(role: 'manager'),
        '/manager-reports': (context) => const ManagerReportsScreen(role: 'manager'),
        '/manager-alerts': (context) => const ManagerAlertsScreen(role: 'manager'),
        '/manager-profile': (context) => const ManagerProfileScreen(role: 'manager'),
      },
    );
  }
}
