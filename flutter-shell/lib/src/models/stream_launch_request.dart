class StreamLaunchRequest {
  const StreamLaunchRequest({
    required this.hostId,
    required this.appId,
    this.displayName,
    this.extra = const <String, dynamic>{},
  });

  final String hostId;
  final String appId;
  final String? displayName;
  final Map<String, dynamic> extra;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostId': hostId,
      'appId': appId,
      'displayName': displayName,
      'extra': extra,
    };
  }
}
