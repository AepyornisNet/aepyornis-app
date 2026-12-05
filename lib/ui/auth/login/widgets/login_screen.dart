import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/auth/login/view_models/login_viewmodel.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.viewModel});

  final LoginViewModel viewModel;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _urlController = TextEditingController();

  List<String> _knownServers = const [];
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    widget.viewModel.login.addListener(_onResult);
    widget.viewModel.login.errors.addListener(_onCommandError);
    _loadKnownServers();
  }

  @override
  void didUpdateWidget(covariant LoginScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.login.removeListener(_onResult);
    oldWidget.viewModel.login.errors.removeListener(_onCommandError);
    widget.viewModel.login.addListener(_onResult);
    widget.viewModel.login.errors.addListener(_onCommandError);
  }

  @override
  void dispose() {
    widget.viewModel.login.removeListener(_onResult);
    widget.viewModel.login.errors.removeListener(_onCommandError);
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _loadKnownServers() async {
    final servers = await widget.viewModel.loadKnownServers();
    if (!mounted) return;
    setState(() {
      _knownServers = servers;
      if (_urlController.text.isEmpty && servers.isNotEmpty) {
        _urlController.text = servers.first;
      }
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final normalized = widget.viewModel.normalizeServerUrl(_urlController.text);
    _urlController.text = normalized;

    setState(() {
      _isSubmitting = true;
    });

    widget.viewModel.login.execute(normalized);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          'assets/icon/app_icon.png',
                          height: 80,
                          width: 80,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Aepyornis',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.signInWithServerHint,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 32),
                    TextFormField(
                      controller: _urlController,
                      enableSuggestions: false,
                      autocorrect: false,
                      keyboardType: TextInputType.url,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) {
                        if (!_isSubmitting) _submit();
                      },
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.dns_outlined),
                        labelText: l10n.url,
                        hintText: 'https://example.com',
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return l10n.serverUrlRequired;
                        }
                        final normalized =
                            widget.viewModel.normalizeServerUrl(value);
                        final uri = Uri.tryParse(normalized);
                        if (uri == null ||
                            (uri.scheme != 'https' && uri.scheme != 'http') ||
                            uri.host.isEmpty) {
                          return l10n.serverUrlInvalid;
                        }
                        return null;
                      },
                    ),
                    if (_knownServers.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        l10n.recentServers,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: _knownServers
                            .map(
                              (server) => ActionChip(
                                avatar:
                                    const Icon(Icons.dns_outlined, size: 16),
                                label: Text(server),
                                onPressed: _isSubmitting
                                    ? null
                                    : () {
                                        setState(() {
                                          _urlController.text = server;
                                        });
                                      },
                              ),
                            )
                            .toList(),
                      ),
                    ],
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: _isSubmitting ? null : _submit,
                      icon: _isSubmitting
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.login),
                      label: Text(
                        l10n.signIn,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onResult() {
    final commandValue = widget.viewModel.login.value;
    if (commandValue != null) {
      if (commandValue.isSuccess()) {
        setState(() {
          _isSubmitting = false;
        });
        widget.viewModel.login.clearErrors();
        context.go(Routes.home);
      } else if (commandValue.isError()) {
        setState(() {
          _isSubmitting = false;
        });
        final error = commandValue.exceptionOrNull();
        final errorMessage = error != null
            ? error.toString().replaceAll('Exception: ', '')
            : AppLocalizations.of(context)!.loginError;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  void _onCommandError() {
    final commandError = widget.viewModel.login.errors.value;
    if (commandError == null || !mounted) return;
    setState(() {
      _isSubmitting = false;
    });
    final message = commandError.error.toString().replaceAll('Exception: ', '');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message.isNotEmpty
            ? message
            : AppLocalizations.of(context)!.loginError),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }
}
