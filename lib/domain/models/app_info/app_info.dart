class AppInfo {
  const AppInfo({
    this.version = '',
    this.versionSha = '',
    this.registrationDisabled = false,
    this.socialsDisabled = false,
    this.autoImportEnabled = false,
    this.activityPubActive = false,
    this.activityPubEnabled,
    this.activityPubAuthorizedFetch = false,
    this.activityPubAllowlistMode = false,
    this.instanceName,
    this.instanceDescription,
    this.fediverseLoginEnabled = false,
  });

  final String version;
  final String versionSha;
  final bool registrationDisabled;
  final bool socialsDisabled;
  final bool autoImportEnabled;
  final bool activityPubActive;
  final bool? activityPubEnabled;
  final bool activityPubAuthorizedFetch;
  final bool activityPubAllowlistMode;
  final String? instanceName;
  final String? instanceDescription;
  final bool fediverseLoginEnabled;

  factory AppInfo.fromJson(Map<String, dynamic> json) {
    return AppInfo(
      version: (json['version'] as String?) ?? '',
      versionSha: (json['version_sha'] as String?) ?? '',
      registrationDisabled: json['registration_disabled'] == true,
      socialsDisabled: json['socials_disabled'] == true,
      autoImportEnabled: json['auto_import_enabled'] == true,
      activityPubActive: json['activity_pub_active'] == true,
      activityPubEnabled: json['activity_pub_enabled'] as bool?,
      activityPubAuthorizedFetch: json['activity_pub_authorized_fetch'] == true,
      activityPubAllowlistMode: json['activity_pub_allowlist_mode'] == true,
      instanceName: json['instance_name'] as String?,
      instanceDescription: json['instance_description'] as String?,
      fediverseLoginEnabled: json['fediverse_login_enabled'] == true,
    );
  }
}
