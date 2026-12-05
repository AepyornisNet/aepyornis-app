// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'oauth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OAuthServerMetadata _$OAuthServerMetadataFromJson(Map<String, dynamic> json) =>
    _OAuthServerMetadata(
      issuer: json['issuer'] as String,
      authorizationEndpoint: json['authorization_endpoint'] as String,
      tokenEndpoint: json['token_endpoint'] as String,
      registrationEndpoint: json['registration_endpoint'] as String?,
      revocationEndpoint: json['revocation_endpoint'] as String?,
      responseTypesSupported:
          (json['response_types_supported'] as List<dynamic>?)
                  ?.map((e) => e as String)
                  .toList() ??
              const [],
      grantTypesSupported: (json['grant_types_supported'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      codeChallengeMethodsSupported:
          (json['code_challenge_methods_supported'] as List<dynamic>?)
                  ?.map((e) => e as String)
                  .toList() ??
              const [],
      tokenEndpointAuthMethodsSupported:
          (json['token_endpoint_auth_methods_supported'] as List<dynamic>?)
                  ?.map((e) => e as String)
                  .toList() ??
              const [],
      scopesSupported: (json['scopes_supported'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$OAuthServerMetadataToJson(
        _OAuthServerMetadata instance) =>
    <String, dynamic>{
      'issuer': instance.issuer,
      'authorization_endpoint': instance.authorizationEndpoint,
      'token_endpoint': instance.tokenEndpoint,
      'registration_endpoint': instance.registrationEndpoint,
      'revocation_endpoint': instance.revocationEndpoint,
      'response_types_supported': instance.responseTypesSupported,
      'grant_types_supported': instance.grantTypesSupported,
      'code_challenge_methods_supported':
          instance.codeChallengeMethodsSupported,
      'token_endpoint_auth_methods_supported':
          instance.tokenEndpointAuthMethodsSupported,
      'scopes_supported': instance.scopesSupported,
    };

_OAuthClientRegistration _$OAuthClientRegistrationFromJson(
        Map<String, dynamic> json) =>
    _OAuthClientRegistration(
      serverUrl: json['serverUrl'] as String,
      clientId: json['clientId'] as String,
      redirectUri: json['redirectUri'] as String,
      metadata: OAuthServerMetadata.fromJson(
          json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OAuthClientRegistrationToJson(
        _OAuthClientRegistration instance) =>
    <String, dynamic>{
      'serverUrl': instance.serverUrl,
      'clientId': instance.clientId,
      'redirectUri': instance.redirectUri,
      'metadata': instance.metadata,
    };

_AuthTokens _$AuthTokensFromJson(Map<String, dynamic> json) => _AuthTokens(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      tokenType: json['tokenType'] as String? ?? 'Bearer',
      scope: json['scope'] as String?,
    );

Map<String, dynamic> _$AuthTokensToJson(_AuthTokens instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'tokenType': instance.tokenType,
      'scope': instance.scope,
    };
