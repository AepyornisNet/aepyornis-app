import 'package:freezed_annotation/freezed_annotation.dart';

part 'oauth_models.freezed.dart';
part 'oauth_models.g.dart';

@freezed
abstract class OAuthServerMetadata with _$OAuthServerMetadata {
  const factory OAuthServerMetadata({
    required String issuer,
    @JsonKey(name: 'authorization_endpoint')
    required String authorizationEndpoint,
    @JsonKey(name: 'token_endpoint') required String tokenEndpoint,
    @JsonKey(name: 'registration_endpoint') String? registrationEndpoint,
    @JsonKey(name: 'revocation_endpoint') String? revocationEndpoint,
    @JsonKey(name: 'response_types_supported')
    @Default([])
    List<String> responseTypesSupported,
    @JsonKey(name: 'grant_types_supported')
    @Default([])
    List<String> grantTypesSupported,
    @JsonKey(name: 'code_challenge_methods_supported')
    @Default([])
    List<String> codeChallengeMethodsSupported,
    @JsonKey(name: 'token_endpoint_auth_methods_supported')
    @Default([])
    List<String> tokenEndpointAuthMethodsSupported,
    @JsonKey(name: 'scopes_supported')
    @Default([])
    List<String> scopesSupported,
  }) = _OAuthServerMetadata;

  factory OAuthServerMetadata.fromJson(Map<String, dynamic> json) =>
      _$OAuthServerMetadataFromJson(json);
}

@freezed
abstract class OAuthClientRegistration with _$OAuthClientRegistration {
  const factory OAuthClientRegistration({
    required String serverUrl,
    required String clientId,
    required String redirectUri,
    required OAuthServerMetadata metadata,
  }) = _OAuthClientRegistration;

  factory OAuthClientRegistration.fromJson(Map<String, dynamic> json) =>
      _$OAuthClientRegistrationFromJson(json);
}

@freezed
abstract class AuthTokens with _$AuthTokens {
  const factory AuthTokens({
    required String accessToken,
    required String refreshToken,
    required DateTime expiresAt,
    @Default('Bearer') String tokenType,
    String? scope,
  }) = _AuthTokens;

  factory AuthTokens.fromJson(Map<String, dynamic> json) =>
      _$AuthTokensFromJson(json);
}
