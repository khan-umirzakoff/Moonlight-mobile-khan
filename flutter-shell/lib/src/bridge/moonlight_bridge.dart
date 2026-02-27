import 'package:flutter/services.dart';

import '../models/stream_launch_request.dart';

class MoonlightBridge {
  static const String _channelName = 'com.limelight.shell/bridge';
  static const MethodChannel _channel = MethodChannel(_channelName);

  Future<bool> isNativeBridgeAvailable() async {
    try {
      final available = await _channel.invokeMethod<bool>(
        'isNativeBridgeAvailable',
      );
      return available ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<void> openHostList() async {
    await _channel.invokeMethod<void>('openHostList');
  }

  Future<void> startStream(StreamLaunchRequest request) async {
    await _channel.invokeMethod<void>('startStream', request.toMap());
  }

  Future<void> stopStream() async {
    await _channel.invokeMethod<void>('stopStream');
  }
}
