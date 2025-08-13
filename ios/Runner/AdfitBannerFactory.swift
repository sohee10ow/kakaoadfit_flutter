import Flutter
import UIKit

final class AdfitBannerFactory: NSObject, FlutterPlatformViewFactory {
  private let messenger: FlutterBinaryMessenger

  init(messenger: FlutterBinaryMessenger) {
    self.messenger = messenger
    super.init()
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }

  func create(withFrame frame: CGRect,
              viewIdentifier viewId: Int64,
              arguments args: Any?) -> FlutterPlatformView {
    let dict = args as? [String: Any]
    let clientId = dict?["clientId"] as? String ?? ""
    let adUnitSize = dict?["adUnitSize"] as? String ?? "320x50"
    return AdfitBannerPlatformView(
      frame: frame,
      viewId: viewId,
      clientId: clientId,
      adUnitSize: adUnitSize,
      messenger: messenger
    )
  }
}
