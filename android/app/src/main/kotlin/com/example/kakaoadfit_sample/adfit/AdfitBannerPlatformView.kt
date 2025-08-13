import android.app.Activity                   // ✅ 추가
import android.view.View                      // ✅ 추가
import android.widget.FrameLayout             // ✅ 추가
import android.util.TypedValue                // ✅ 추가import android.content.Context

import com.kakao.adfit.ads.AdListener
import com.kakao.adfit.ads.ba.BannerAdView
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.platform.PlatformView

class AdfitBannerPlatformView(
  private val activity: Activity,          // ✅ Activity
  messenger: BinaryMessenger,
  viewId: Int,
  clientId: String
) : PlatformView {

  private val container = FrameLayout(activity)
  private val banner = BannerAdView(activity) // ✅ Activity context 필수
  private val channel = MethodChannel(messenger, "kakao/adfit_banner/methods_$viewId")

  init {
    val heightPx = TypedValue.applyDimension(
      TypedValue.COMPLEX_UNIT_DIP, 100f, activity.resources.displayMetrics
    ).toInt()
    val lp = FrameLayout.LayoutParams(FrameLayout.LayoutParams.WRAP_CONTENT, heightPx)

    banner.layoutParams = lp
    banner.setClientId(clientId)
    banner.setAdListener(object : AdListener {
      override fun onAdLoaded() { channel.invokeMethod("onLoaded", null) }
      override fun onAdFailed(errorCode: Int) {
        channel.invokeMethod("onFailed", mapOf("code" to errorCode))
      }
      override fun onAdClicked() { /* optional */ }
    })

    container.addView(banner)
    banner.loadAd()

    channel.setMethodCallHandler { call, result ->
      when (call.method) {
        "resume" -> { banner.resume(); result.success(null) }
        "pause"  -> { banner.pause();  result.success(null) }
        else -> result.notImplemented()
      }
    }

    // 뷰가 붙고/떨어질 때 생명주기 연동 (안정성 ↑)
    container.addOnAttachStateChangeListener(object : View.OnAttachStateChangeListener {
      override fun onViewAttachedToWindow(v: View) { banner.resume() }
      override fun onViewDetachedFromWindow(v: View) { banner.pause() }
    })
  }

  override fun getView(): View = container

  override fun dispose() {
    channel.setMethodCallHandler(null)
    banner.destroy()
  }
}