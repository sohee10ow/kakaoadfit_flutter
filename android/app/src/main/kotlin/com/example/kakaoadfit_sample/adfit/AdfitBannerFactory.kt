
import android.app.Activity                    // ✅ 추가
import android.content.Context                 // ✅ 추가
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory


// AdfitBannerFactory.kt (messenger 받는 시그니처)
class AdfitBannerFactory(
  private val activity: Activity,
  private val messenger: BinaryMessenger
) : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
  override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
    val map = args as? Map<*, *>
    val clientId = map?.get("clientId") as? String ?: "YOUR_CLIENT_ID"
    return AdfitBannerPlatformView(activity, messenger, viewId, clientId)
  }
}