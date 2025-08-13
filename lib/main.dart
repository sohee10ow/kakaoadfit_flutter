import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:kakaoadfit_sample/adfit_banner_ios.dart';
import 'adfit_banner.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void handleLoaded() {
    debugPrint('✅ AdFit loaded');
  }

  void handleFailed(int code) {
    debugPrint('❌ AdFit failed: $code');
  }

  Widget buildAdfitBanner() {
    return const Center(
      child: SizedBox(
        height: 50, // ✅ 반드시 유한한 높이
        width: 320, // 가로도 명시 추천(또는 MediaQuery로 계산)
        child: AndroidView(
          viewType: 'adfit_banner',
          creationParams: {
            'clientId': 'DAN-2D6OUVkOeYrswqp5',
            'size': '320x50',
          },
          creationParamsCodec: StandardMessageCodec(),
          hitTestBehavior: PlatformViewHitTestBehavior.opaque,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AdFit sample')),
      body: /* 나머지 콘텐츠는 스크롤 or Expanded로 제약 */
          SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text('AdFit Banner Example'),
            const SizedBox(height: 20),
            SizedBox(
              width: 350,
              height: 100,
              child: AdfitBanner(
                clientId: 'DAN-2D6OUVkOeYrswqp5',
                minWidth: 350,
                minHeight: 100,
                onLoaded: handleLoaded,
                onFailed: handleFailed,
              ),
            ),
            SizedBox(
              width: 320, // 가로도 명시 추천(또는 MediaQuery로 계산)
              height: 100,
              child: AdfitBannerIOS(
                clientId: 'DAN-7f0rWCnseFmKhs50',
                minWidth: 320,
                minHeight: 100,
                onLoaded: handleLoaded,
                onFailed: handleFailed,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
