package com.google.android.gms.internal;

import android.os.SystemClock;
import android.util.DisplayMetrics;
import android.view.MotionEvent;
import java.util.Map;
import org.anddev.andengine.entity.layer.tiled.tmx.util.constants.TMXConstants;

/* JADX INFO: loaded from: classes.dex */
public final class ap implements an {
    private static int a(DisplayMetrics displayMetrics, Map<String, String> map, String str, int i) {
        String str2 = map.get(str);
        if (str2 == null) {
            return i;
        }
        try {
            return cr.a(displayMetrics, Integer.parseInt(str2));
        } catch (NumberFormatException e) {
            cs.v("Could not parse " + str + " in a video GMSG: " + str2);
            return i;
        }
    }

    @Override // com.google.android.gms.internal.an
    public void a(cv cvVar, Map<String, String> map) {
        String str = map.get("action");
        if (str == null) {
            cs.v("Action missing from video GMSG.");
            return;
        }
        bk bkVarAA = cvVar.aA();
        if (bkVarAA == null) {
            cs.v("Could not get ad overlay for a video GMSG.");
            return;
        }
        boolean zEqualsIgnoreCase = "new".equalsIgnoreCase(str);
        boolean zEqualsIgnoreCase2 = "position".equalsIgnoreCase(str);
        if (zEqualsIgnoreCase || zEqualsIgnoreCase2) {
            DisplayMetrics displayMetrics = cvVar.getContext().getResources().getDisplayMetrics();
            int iA = a(displayMetrics, map, TMXConstants.TAG_OBJECT_ATTRIBUTE_X, 0);
            int iA2 = a(displayMetrics, map, TMXConstants.TAG_OBJECT_ATTRIBUTE_Y, 0);
            int iA3 = a(displayMetrics, map, "w", -1);
            int iA4 = a(displayMetrics, map, "h", -1);
            if (zEqualsIgnoreCase && bkVarAA.W() == null) {
                bkVarAA.c(iA, iA2, iA3, iA4);
                return;
            } else {
                bkVarAA.b(iA, iA2, iA3, iA4);
                return;
            }
        }
        bo boVarW = bkVarAA.W();
        if (boVarW == null) {
            bo.a(cvVar, "no_video_view", (String) null);
            return;
        }
        if ("click".equalsIgnoreCase(str)) {
            DisplayMetrics displayMetrics2 = cvVar.getContext().getResources().getDisplayMetrics();
            int iA5 = a(displayMetrics2, map, TMXConstants.TAG_OBJECT_ATTRIBUTE_X, 0);
            int iA6 = a(displayMetrics2, map, TMXConstants.TAG_OBJECT_ATTRIBUTE_Y, 0);
            long jUptimeMillis = SystemClock.uptimeMillis();
            MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 0, iA5, iA6, 0);
            boVarW.b(motionEventObtain);
            motionEventObtain.recycle();
            return;
        }
        if ("controls".equalsIgnoreCase(str)) {
            String str2 = map.get("enabled");
            if (str2 == null) {
                cs.v("Enabled parameter missing from controls video GMSG.");
                return;
            } else {
                boVarW.i(Boolean.parseBoolean(str2));
                return;
            }
        }
        if ("currentTime".equalsIgnoreCase(str)) {
            String str3 = map.get("time");
            if (str3 == null) {
                cs.v("Time parameter missing from currentTime video GMSG.");
                return;
            }
            try {
                boVarW.seekTo((int) (Float.parseFloat(str3) * 1000.0f));
                return;
            } catch (NumberFormatException e) {
                cs.v("Could not parse time parameter from currentTime video GMSG: " + str3);
                return;
            }
        }
        if ("hide".equalsIgnoreCase(str)) {
            boVarW.setVisibility(4);
            return;
        }
        if ("load".equalsIgnoreCase(str)) {
            boVarW.af();
            return;
        }
        if ("pause".equalsIgnoreCase(str)) {
            boVarW.pause();
            return;
        }
        if ("play".equalsIgnoreCase(str)) {
            boVarW.play();
            return;
        }
        if ("show".equalsIgnoreCase(str)) {
            boVarW.setVisibility(0);
        } else if ("src".equalsIgnoreCase(str)) {
            boVarW.n(map.get("src"));
        } else {
            cs.v("Unknown video action: " + str);
        }
    }
}
