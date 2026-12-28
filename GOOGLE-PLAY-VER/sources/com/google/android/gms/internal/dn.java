package com.google.android.gms.internal;

import android.content.Intent;
import android.net.Uri;
import android.support.v4.view.accessibility.AccessibilityEventCompat;
import com.google.android.gms.common.GooglePlayServicesUtil;
import org.anddev.andengine.entity.layer.tiled.tmx.util.constants.TMXConstants;

/* JADX INFO: loaded from: classes.dex */
public class dn {
    private static final Uri ne = Uri.parse("http://plus.google.com/");
    private static final Uri nf = ne.buildUpon().appendPath("circles").appendPath("find").build();

    public static Intent E(String str) {
        Uri uriFromParts = Uri.fromParts("package", str, null);
        Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
        intent.setData(uriFromParts);
        return intent;
    }

    private static Uri F(String str) {
        return Uri.parse("market://details").buildUpon().appendQueryParameter(TMXConstants.TAG_TILE_ATTRIBUTE_ID, str).build();
    }

    public static Intent G(String str) {
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setData(F(str));
        intent.setPackage(GooglePlayServicesUtil.GOOGLE_PLAY_STORE_PACKAGE);
        intent.addFlags(AccessibilityEventCompat.TYPE_GESTURE_DETECTION_END);
        return intent;
    }

    public static Intent H(String str) {
        Uri uri = Uri.parse("bazaar://search?q=pname:" + str);
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setData(uri);
        intent.setFlags(AccessibilityEventCompat.TYPE_GESTURE_DETECTION_END);
        return intent;
    }

    public static Intent bK() {
        return new Intent("android.settings.DATE_SETTINGS");
    }
}
