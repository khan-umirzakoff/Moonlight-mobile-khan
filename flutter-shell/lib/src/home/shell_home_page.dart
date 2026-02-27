import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../bridge/moonlight_bridge.dart';
import '../models/stream_launch_request.dart';

class ShellHomePage extends StatefulWidget {
  const ShellHomePage({super.key});

  @override
  State<ShellHomePage> createState() => _ShellHomePageState();
}

class _ShellHomePageState extends State<ShellHomePage> {
  final MoonlightBridge _bridge = MoonlightBridge();
  bool _busy = false;
  bool _nativeAvailable = false;
  String _statusMessage = 'Bridge status not checked yet.';

  @override
  void initState() {
    super.initState();
    _checkBridge();
  }

  Future<void> _checkBridge() async {
    if (_busy) {
      return;
    }

    setState(() {
      _busy = true;
    });

    try {
      final available = await _bridge.isNativeBridgeAvailable();
      if (!mounted) {
        return;
      }
      setState(() {
        _nativeAvailable = available;
        _statusMessage = available
            ? 'Native bridge is available.'
            : 'Native bridge not found on this platform/device.';
      });
    } on PlatformException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _statusMessage = 'Bridge error: ${error.code} ${error.message ?? ''}'
            .trim();
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _statusMessage = 'Unexpected error: $error';
      });
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  Future<void> _openHostList() async {
    await _run(
      action: _bridge.openHostList,
      successMessage: 'Native Moonlight host list opened.',
    );
  }

  Future<void> _startStreamDemo() async {
    const request = StreamLaunchRequest(
      hostId: 'demo-host-id',
      appId: 'demo-app-id',
      displayName: 'Demo Launch Request',
      extra: <String, dynamic>{'source': 'flutter-shell'},
    );

    await _run(
      action: () => _bridge.startStream(request),
      successMessage: 'Start stream request sent to native bridge.',
    );
  }

  Future<void> _stopStream() async {
    await _run(
      action: _bridge.stopStream,
      successMessage: 'Stop stream request sent to native bridge.',
    );
  }

  Future<void> _run({
    required Future<void> Function() action,
    required String successMessage,
  }) async {
    if (_busy) {
      return;
    }

    setState(() {
      _busy = true;
    });

    try {
      await action();
      if (!mounted) {
        return;
      }
      setState(() {
        _statusMessage = successMessage;
      });
    } on PlatformException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _statusMessage = 'Bridge error: ${error.code} ${error.message ?? ''}'
            .trim();
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _statusMessage = 'Unexpected error: $error';
      });
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Moonlight Flutter Shell')),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              Color(0xFFE6F0F7),
              Color(0xFFF8FBFD),
              Color(0xFFEAF8F5),
            ],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'Shell Scope',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Flutter handles onboarding, host list UI, and settings. '
                        'Native Moonlight keeps stream and touch/gamepad input.',
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: <Widget>[
                          const Text('Native Bridge: '),
                          Text(
                            _nativeAvailable ? 'Available' : 'Unavailable',
                            style: TextStyle(
                              color: _nativeAvailable
                                  ? const Color(0xFF0D8A52)
                                  : const Color(0xFFB62F2F),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _busy ? null : _checkBridge,
                child: const Text('Check Native Bridge'),
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: _busy ? null : _openHostList,
                child: const Text('Open Native Host List'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _busy ? null : _startStreamDemo,
                child: const Text('Send Demo Start Stream Request'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _busy ? null : _stopStream,
                child: const Text('Send Stop Stream Request'),
              ),
              const SizedBox(height: 16),
              Text(
                'Status: $_statusMessage',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
