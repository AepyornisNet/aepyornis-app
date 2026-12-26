import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/ui/user_avatar.dart';
import 'package:aepyornis_app/ui/settings/view_models/settings_viewmodel.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, required this.viewModel});

  final SettingsViewModel viewModel;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.logout.addListener(_onLogoutResult);
  }

  @override
  void didUpdateWidget(covariant SettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.logout.removeListener(_onLogoutResult);
    widget.viewModel.logout.addListener(_onLogoutResult);
  }

  @override
  void dispose() {
    widget.viewModel.logout.removeListener(_onLogoutResult);
    super.dispose();
  }

  void _onLogoutResult() {
    if (widget.viewModel.logout.value?.isSuccess() ?? false) {
      widget.viewModel.logout.clearErrors();
      context.go(Routes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final healthTitle = Platform.isIOS ? l10n.healthKit : l10n.healthConnect;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        children: [
          ListenableBuilder(
            listenable: widget.viewModel,
            builder: (context, _) {
              final user = widget.viewModel.currentUser;
              if (user == null) return const SizedBox.shrink();
              final name = widget.viewModel.displayName;
              final handle = widget.viewModel.fullHandle;
              final subtitle = handle.isNotEmpty
                  ? handle
                  : (user.email ?? l10n.profileSettingsSubtitle);
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  margin: EdgeInsets.zero,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 8.0,
                    ),
                    leading: UserAvatar(
                      displayName: name,
                      imageUrl: widget.viewModel.resolvedAvatarUrl,
                      headers: widget.viewModel.avatarHeaders,
                      radius: 26,
                    ),
                    title: Text(
                      name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    subtitle: Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => context.push(Routes.settingsProfile),
                  ),
                ),
              );
            },
          ),
          _buildSectionHeader(context, l10n.sectionIntegrations),
          const SizedBox(height: 6),
          Card(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.favorite_rounded,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              title: Text(healthTitle),
              subtitle: Text(l10n.healthConnectSubtitle),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push(Routes.settingsHealth),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.watch_rounded,
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
              title: Text(l10n.garminConnect),
              subtitle: Text(l10n.garminConnectSubtitle),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push(Routes.settingsGarmin),
            ),
          ),
          ListenableBuilder(
            listenable: widget.viewModel,
            builder: (context, _) {
              if (!widget.viewModel.isHammerheadAvailable) {
                return const SizedBox.shrink();
              }
              return Column(
                children: [
                  const SizedBox(height: 10),
                  Card(
                    clipBehavior: Clip.antiAlias,
                    margin: EdgeInsets.zero,
                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: colorScheme.tertiaryContainer,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.directions_bike_rounded,
                          color: colorScheme.onTertiaryContainer,
                        ),
                      ),
                      title: Text(l10n.hammerhead),
                      subtitle: Text(l10n.hammerheadSubtitle),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push(Routes.settingsHammerhead),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          _buildSectionHeader(context, l10n.sectionGeneral),
          const SizedBox(height: 6),
          Card(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.tune_rounded,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              title: Text(l10n.profileSettings),
              subtitle: Text(l10n.profileSettingsSubtitle),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push(Routes.settingsProfile),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.lock_outline_rounded,
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
              title: Text(l10n.privacySettings),
              subtitle: Text(l10n.privacySettingsSubtitle),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push(Routes.settingsPrivacy),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.people_outline_rounded,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              title: Text(l10n.followers),
              subtitle: Text(l10n.followersSubtitle),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push(Routes.followers),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.build_outlined,
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
              title: Text(l10n.actionsSettings),
              subtitle: Text(l10n.actionsSettingsSubtitle),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push(Routes.settingsActions),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.monitor_weight_outlined,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              title: Text(l10n.measurements),
              subtitle: Text(l10n.measurementsSubtitle),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push(Routes.measurements),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.backpack_outlined,
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
              title: Text(l10n.equipment),
              subtitle: Text(l10n.equipmentSubtitle),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push(Routes.equipment),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.tertiaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.info_outline_rounded,
                  color: colorScheme.onTertiaryContainer,
                ),
              ),
              title: Text(l10n.aboutTitle),
              subtitle: Text(l10n.aboutSubtitle),
            ),
          ),
          const SizedBox(height: 20),
          _buildSectionHeader(context, l10n.sectionAccount),
          const SizedBox(height: 6),
          Card(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.errorContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.logout_rounded,
                  color: colorScheme.onErrorContainer,
                ),
              ),
              title: Text(
                l10n.logout,
                style: TextStyle(color: colorScheme.error),
              ),
              onTap: () => widget.viewModel.logout.run(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, bottom: 4.0),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
      ),
    );
  }
}
