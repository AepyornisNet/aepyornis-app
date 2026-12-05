class HammerheadConnection {
  const HammerheadConnection({
    required this.connected,
    this.configured = true,
    this.hammerheadUserId,
  });

  final bool connected;
  final bool configured;
  final String? hammerheadUserId;

  factory HammerheadConnection.fromJson(Map<String, dynamic> json) {
    return HammerheadConnection(
      connected: json['connected'] == true,
      configured:
          json.containsKey('configured') ? json['configured'] == true : true,
      hammerheadUserId: json['hammerhead_user_id'] as String?,
    );
  }
}
