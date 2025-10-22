package com.example.amps_sdk.utils

import android.text.TextUtils
import biz.beizi.adn.amps.ad.unified.inter.AMPSAppDetail


fun isDownloadAd(appDetail: AMPSAppDetail?): Boolean {
    if (appDetail == null) {
        return false
    }
    if (TextUtils.isEmpty(appDetail.appName)) {
        return false
    }
    if (TextUtils.isEmpty(appDetail.appVersion)) {
        return false
    }
    if (TextUtils.isEmpty(appDetail.appDeveloper)) {
        return false
    }
    if (TextUtils.isEmpty(appDetail.appPermissionInfo)) {
        return false
    }
    if (TextUtils.isEmpty(appDetail.appPrivacyPolicy)) {
        return false
    }
    if (TextUtils.isEmpty(appDetail.appDescription)) {
        return false
    }
    return true
}