package com.example.kakaoadfit_sample

import AdfitBannerFactory
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine // ✅ 필수 임포트
class MainActivity: FlutterActivity() {
    override fun configureFlutterEngine(engine: FlutterEngine) {
      super.configureFlutterEngine(engine)
// MainActivity.kt (messenger 전달하는 버전)
engine.platformViewsController.registry.registerViewFactory(
  "kakao/adfit_banner",
  AdfitBannerFactory(this, engine.dartExecutor.binaryMessenger)
)
    }
  }