import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AdfitBanner extends StatefulWidget {
  final String clientId;
  final double minWidth;
  final double minHeight;
  final VoidCallback? onLoaded;
  final void Function(int code)? onFailed;

  const AdfitBanner({
    super.key,
    required this.clientId,
    this.minWidth = 320,
    this.minHeight = 50,
    this.onLoaded,
    this.onFailed,
  });

  @override
  State<AdfitBanner> createState() => _AdfitBannerState();
}

class _AdfitBannerState extends State<AdfitBanner> with WidgetsBindingObserver {
  static const _viewType = 'kakao/adfit_banner';
  MethodChannel? _ch;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_ch == null) return;
    switch (state) {
      case AppLifecycleState.resumed:
        _ch!.invokeMethod('resume');
        break;
      case AppLifecycleState.paused:
        _ch!.invokeMethod('pause');
        break;
      default:
        break;
    }
  }

  void _onCreated(int id) {
    _ch = MethodChannel('kakao/adfit_banner/methods_$id');
    _ch!.setMethodCallHandler((call) async {
      if (call.method == 'onLoaded') {
        widget.onLoaded?.call();
      } else if (call.method == 'onFailed') {
        final code = (call.arguments as Map?)?['code'] as int? ?? -1;
        widget.onFailed?.call(code);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return const SizedBox.shrink();
    }
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: widget.minWidth,
        minHeight: widget.minHeight,
      ),
      child: AndroidView(
        viewType: 'kakao/adfit_banner',
        onPlatformViewCreated: _onCreated,
        creationParams: {'clientId': widget.clientId},
        creationParamsCodec: const StandardMessageCodec(),
      ),
    );
  }
}
