package com.google.android.gms.internal;

import android.content.Context;
import com.google.android.gms.common.GooglePlayServicesUtil;

/* JADX INFO: loaded from: classes.dex */
public final class bw {

    public interface a {
        void a(cb cbVar);
    }

    public static cl a(Context context, bz bzVar, a aVar) {
        return bzVar.ej.iI ? b(context, bzVar, aVar) : c(context, bzVar, aVar);
    }

    private static cl b(Context context, bz bzVar, a aVar) {
        cs.r("Fetching ad response from local ad request service.");
        bx.a aVar2 = new bx.a(context, bzVar, aVar);
        aVar2.start();
        return aVar2;
    }

    private static cl c(Context context, bz bzVar, a aVar) {
        cs.r("Fetching ad response from remote ad request service.");
        if (GooglePlayServicesUtil.isGooglePlayServicesAvailable(context) == 0) {
            return new bx.b(context, bzVar, aVar);
        }
        cs.v("Failed to connect to remote ad request service.");
        return null;
    }
}
