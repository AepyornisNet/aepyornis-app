import 'dart:async';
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
  Timer? _infoDebounce;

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
    _infoDebounce?.cancel();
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
    if (_urlController.text.isNotEmpty) {
      widget.viewModel.fetchServerInfo(_urlController.text);
    }
  }

  void _onUrlChanged(String value) {
    _infoDebounce?.cancel();
    _infoDebounce = Timer(const Duration(milliseconds: 500), () {
      if (mounted && value.trim().isNotEmpty) {
        widget.viewModel.fetchServerInfo(value);
      }
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final normalized = widget.viewModel.normalizeServerUrl(_urlController.text);
    _urlController.text = normalized;
    widget.viewModel.clearError();

    setState(() {
      _isSubmitting = true;
    });

    widget.viewModel.login.run(normalized);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: ListenableBuilder(
                listenable: widget.viewModel,
                builder: (context, _) {
                  final info = widget.viewModel.serverInfo;
                  final heroTitle = (info?.instanceName != null &&
                          info!.instanceName!.trim().isNotEmpty)
                      ? info.instanceName!.trim()
                      : 'Aepyornis';
                  final heroSubtitle = (info?.instanceDescription != null &&
                          info!.instanceDescription!.trim().isNotEmpty)
                      ? info.instanceDescription!.trim()
                      : l10n.signInWithServerHint;
                  final errorText = widget.viewModel.errorMessage;

                  return Column(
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
                        heroTitle,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        heroSubtitle,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Card(
                        elevation: 1,
                        margin: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (errorText != null &&
                                    errorText.isNotEmpty) ...[
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(
                                        12, 10, 4, 10),
                                    decoration: BoxDecoration(
                                      color: colorScheme.errorContainer,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.error_outline_rounded,
                                          size: 20,
                                          color: colorScheme.onErrorContainer,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            errorText,
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                              color:
                                                  colorScheme.onErrorContainer,
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                          icon: Icon(
                                            Icons.close_rounded,
                                            size: 18,
                                            color: colorScheme.onErrorContainer,
                                          ),
                                          onPressed:
                                              widget.viewModel.clearError,
                                          visualDensity: VisualDensity.compact,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                TextFormField(
                                  controller: _urlController,
                                  enableSuggestions: false,
                                  autocorrect: false,
                                  keyboardType: TextInputType.url,
                                  textInputAction: TextInputAction.done,
                                  onChanged: _onUrlChanged,
                                  onFieldSubmitted: (_) {
                                    if (!_isSubmitting) _submit();
                                  },
                                  decoration: InputDecoration(
                                    border: const OutlineInputBorder(),
                                    prefixIcon: const Icon(Icons.dns_outlined),
                                    suffixIcon: widget
                                            .viewModel.isLoadingServerInfo
                                        ? const Padding(
                                            padding: EdgeInsets.all(14),
                                            child: SizedBox(
                                              width: 16,
                                              height: 16,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                            ),
                                          )
                                        : null,
                                    labelText: l10n.url,
                                    hintText: 'https://example.com',
                                  ),
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return l10n.serverUrlRequired;
                                    }
                                    final normalized = widget.viewModel
                                        .normalizeServerUrl(value);
                                    final uri = Uri.tryParse(normalized);
                                    if (uri == null ||
                                        (uri.scheme != 'https' &&
                                            uri.scheme != 'http') ||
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
                                    style:
                                        theme.textTheme.labelMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 4,
                                    children: _knownServers
                                        .map(
                                          (server) => ActionChip(
                                            avatar: const Icon(
                                                Icons.dns_outlined,
                                                size: 16),
                                            label: Text(server),
                                            onPressed: _isSubmitting
                                                ? null
                                                : () {
                                                    setState(() {
                                                      _urlController.text =
                                                          server;
                                                    });
                                                    widget.viewModel
                                                        .fetchServerInfo(
                                                            server);
                                                  },
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ],
                                const SizedBox(height: 20),
                                FilledButton.icon(
                                  style: FilledButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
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
                    ],
                  );
                },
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
        widget.viewModel.setErrorMessage(errorMessage);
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
    widget.viewModel.setErrorMessage(
      message.isNotEmpty ? message : AppLocalizations.of(context)!.loginError,
    );
  }
}
