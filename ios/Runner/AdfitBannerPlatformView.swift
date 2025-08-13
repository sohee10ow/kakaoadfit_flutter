import Flutter
import UIKit
import AdFitSDK

final class AdfitBannerPlatformView: NSObject, FlutterPlatformView {
  private let bannerView: AdFitBannerAdView
  private let channel: FlutterMethodChannel

  init(frame: CGRect,
       viewId: Int64,
       clientId: String,
       adUnitSize: String,
       messenger: FlutterBinaryMessenger) {

    self.channel = FlutterMethodChannel(
      name: "adfit_banner/methods_\(viewId)",
      binaryMessenger: messenger
    )
    self.bannerView = AdFitBannerAdView(clientId: clientId, adUnitSize: adUnitSize)
    super.init()

    var w = frame.width; var h = frame.height
    if w < 1 { w = 320 }; if h < 1 { h = 50 }
    bannerView.frame = CGRect(x: 0, y: 0, width: w, height: h)
    bannerView.rootViewController = Self.topVC()
    bannerView.delegate = self
    bannerView.loadAd()

    channel.setMethodCallHandler { [weak self] call, result in
      guard self != nil else { return }
      switch call.method {
      case "resume": result(nil)
      case "pause":  result(nil)
      default: result(FlutterMethodNotImplemented)
      }
    }
  }

  func view() -> UIView { bannerView }

  deinit { channel.setMethodCallHandler(nil) }
}

extension AdfitBannerPlatformView: AdFitBannerAdViewDelegate {
  func adViewDidReceiveAd(_ bannerAdView: AdFitBannerAdView) {
    channel.invokeMethod("onLoaded", arguments: nil)
  }
  func adViewDidFailToReceiveAd(_ bannerAdView: AdFitBannerAdView, error: Error) {
    let ns = error as NSError
    channel.invokeMethod("onFailed", arguments: ["code": ns.code, "message": ns.localizedDescription])
  }
  func adViewDidClickAd(_ bannerAdView: AdFitBannerAdView) { }
}

private extension AdfitBannerPlatformView {
  static func topVC(base: UIViewController? = UIApplication.shared
    .connectedScenes.compactMap { $0 as? UIWindowScene }
    .flatMap { $0.windows }
    .first { $0.isKeyWindow }?.rootViewController) -> UIViewController? {
    if let nav = base as? UINavigationController { return topVC(base: nav.visibleViewController) }
    if let tab = base as? UITabBarController { return topVC(base: tab.selectedViewController) }
    if let presented = base?.presentedViewController { return topVC(base: presented) }
    return base
  }
}
