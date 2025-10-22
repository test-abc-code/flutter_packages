package com.example.amps_sdk.view

import android.content.Context
import android.util.Log
import android.view.Gravity
import android.view.View
import android.widget.FrameLayout
import biz.beizi.adn.amps.ad.unified.view.AMPSUnifiedRootContainer
import com.example.amps_sdk.data.AD_ID
import com.example.amps_sdk.data.NATIVE_WIDTH
import com.example.amps_sdk.data.NativeUnifiedModule
import com.example.amps_sdk.manager.AdUnifiedWrapperManager
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.platform.PlatformView


private fun Int.dpToPx(context: Context): Int {
    val density = context.resources.displayMetrics.density
    return if (this == 0) 0 else (this * density + 0.5f).toInt()
}

class AMPSUnifiedView(
    private val context: Context,
    viewId: Int,
    binaryMessenger: BinaryMessenger,
    args: Any?
) : PlatformView, MethodChannel.MethodCallHandler {
    // FrameLayout 是最终暴露给 Flutter 的根视图
    private var rootView: AMPSUnifiedRootContainer
    private val adId: String?
    private var unifiedModule: NativeUnifiedModule?

    init {
        val creationArgs = parseCreationArgs(args)
        adId = creationArgs[AD_ID] as? String
        unifiedModule = NativeUnifiedModule(creationArgs["unifiedWidget"] as Map<String, Any>)
        rootView = createRootView(creationArgs)
        addAdViewToRoot()
    }

    /**
     * 解析从 Flutter 传递过来的初始化参数
     */
    private fun parseCreationArgs(args: Any?): Map<*, *> {
        return args as? Map<*, *> ?: emptyMap<Any, Any>()
    }

    /**
     * 创建根视图 FrameLayout 并设置其基本布局
     */
    private fun createRootView(args: Map<*, *>): AMPSUnifiedRootContainer {
        val nativeWidth = args[NATIVE_WIDTH] as? Double

        return AMPSUnifiedRootContainer(context).apply {
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.WRAP_CONTENT
            )
            val adViewWidth = nativeWidth?.toInt()?.dpToPx(context)
                ?: FrameLayout.LayoutParams.MATCH_PARENT // 默认填充宽度
            val adViewParams = FrameLayout.LayoutParams(
                adViewWidth,
                FrameLayout.LayoutParams.WRAP_CONTENT
            ).apply {
                gravity = Gravity.CENTER
            }
            tag = adViewParams
        }
    }

    /**
     * 获取广告视图并添加到根视图中
     */
    private fun addAdViewToRoot() {
        val adId = this.adId ?: return
        runCatching {
            val unifiedItem = AdUnifiedWrapperManager.getInstance().getAdItem(adId)
            val params = rootView.tag as? FrameLayout.LayoutParams
            // 确保 nativeView 和 params 都存在
            if (unifiedItem != null && params != null) {
                val nativeView = AmpsUnifiedFrameLayout(context)
                nativeView.render(unifiedModule, unifiedItem, adId)?.let { it ->
                    rootView.addView(nativeView)
                    unifiedItem.bindAdToRootContainer(
                        context.asActivity(),
                        rootView,
                        it.clickableViews,
                        it.creativeViews
                    )
                }
            }
        }.onFailure {
            Log.e("AMPSUnifiedView", "Failed to add ad view for adId: $adId", it)
        }
    }

    override fun getView(): View {
        return rootView
    }

    override fun dispose() {
        adId?.let {
            AdUnifiedWrapperManager.getInstance().removeAdItem(it) // 假设 Manager 有这样的清理方法
        }
        rootView.removeAllViews()
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        result.notImplemented()
    }
}