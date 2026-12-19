import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/theme/theme.dart';
import 'package:bioshield_ai/providers/auth_provider.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/features/worker/worker_home_screen.dart';
import 'package:bioshield_ai/features/vet/vet_dashboard_screen.dart';
import 'package:bioshield_ai/features/manager/manager_dashboard_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  final String role;

  const LoginScreen({super.key, required this.role});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _idController;
  late TextEditingController _passwordController;
  bool _isLoading = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _idController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isWorker = widget.role == 'worker';

    String getRoleTitle() {
      switch (widget.role) {
        case 'vet':
          return '${l10n.login} - ${l10n.roleVet}';
        case 'manager':
          return '${l10n.login} - ${l10n.roleManager}';
        default:
          return '${l10n.login} - ${l10n.roleWorker}';
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(getRoleTitle()),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: _idController,
                decoration: InputDecoration(
                  labelText: isWorker ? l10n.workerId : widget.role == 'vet' ? l10n.vetId : l10n.managerId,
                  prefixIcon: const Icon(Icons.person),
                  errorText: _errorText,
                ),
                validator: (value) => value?.isEmpty ?? true ? 'Enter ID' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: isWorker ? l10n.pin : l10n.password,
                  prefixIcon: const Icon(Icons.lock),
                ),
                validator: (value) => value?.isEmpty ?? true ? 'Enter password/PIN' : null,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : Text(l10n.login),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(onPressed: () {}, child: Text(l10n.forgotPassword)),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isLoading = true;
      _errorText = null;
    });

    final success = await ref.read(authProvider.notifier).login(
          widget.role,
          _idController.text.trim(),
          _passwordController.text.trim(),
        );

    setState(() => _isLoading = false);

    if (!mounted) return;

    if (success) {
      if (widget.role == 'vet') {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const VetDashboardScreen(role: 'vet')));
      } else if (widget.role == 'manager') {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ManagerDashboardScreen(role: 'manager')));
      } else {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const WorkerHomeScreen(role: 'worker')));
      }
    } else {
      setState(() => _errorText = context.l10n.invalidCredentials);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.invalidCredentials)),
      );
    }
  }
}
