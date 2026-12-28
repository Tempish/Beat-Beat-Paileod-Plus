package org.anddev.andengine.extension.input.touch.controller;

import android.content.Context;
import org.anddev.andengine.util.SystemUtils;

/* JADX INFO: loaded from: classes.dex */
public class MultiTouch {
    private static Boolean SUPPORTED = null;
    private static Boolean SUPPORTED_DISTINCT = null;

    public static boolean isSupportedByAndroidVersion() {
        return SystemUtils.isAndroidVersionOrHigher(5);
    }

    public static boolean isSupported(Context pContext) {
        if (SUPPORTED == null) {
            SUPPORTED = Boolean.valueOf(SystemUtils.isAndroidVersionOrHigher(5) && SystemUtils.hasSystemFeature(pContext, "android.hardware.touchscreen.multitouch"));
        }
        return SUPPORTED.booleanValue();
    }

    public static boolean isSupportedDistinct(Context pContext) {
        if (SUPPORTED_DISTINCT == null) {
            SUPPORTED_DISTINCT = Boolean.valueOf(SystemUtils.isAndroidVersionOrHigher(7) && SystemUtils.hasSystemFeature(pContext, "android.hardware.touchscreen.multitouch.distinct"));
        }
        return SUPPORTED_DISTINCT.booleanValue();
    }
}
