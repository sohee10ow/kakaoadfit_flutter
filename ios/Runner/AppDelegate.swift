import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    GeneratedPluginRegistrant.register(with: self)

    // PlatformView 등록 (Factory만 등록)
    if let reg = self.registrar(forPlugin: "adfit_banner") {
      reg.register(
        AdfitBannerFactory(messenger: reg.messenger()),
        withId: "adfit_banner"   // Flutter UiKitView viewType과 동일
      )
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
