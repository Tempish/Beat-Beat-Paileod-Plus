package com.google.android.gms.internal;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class bu {

    public interface a {
        void a(cj cjVar);
    }

    public static cl a(Context context, bz.a aVar, h hVar, cv cvVar, bb bbVar, a aVar2) {
        bv bvVar = new bv(context, aVar, hVar, cvVar, bbVar, aVar2);
        bvVar.start();
        return bvVar;
    }
}
