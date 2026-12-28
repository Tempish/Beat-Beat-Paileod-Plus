package com.google.android.gms.internal;

import android.app.Activity;
import android.content.Intent;
import android.os.IBinder;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class br extends com.google.android.gms.dynamic.e<bt> {
    private static final br gZ = new br();

    private static final class a extends Exception {
        public a(String str) {
            super(str);
        }
    }

    private br() {
        super("com.google.android.gms.ads.AdOverlayCreatorImpl");
    }

    public static bs a(Activity activity) {
        bs bsVarC;
        try {
            if (b(activity)) {
                cs.r("Using AdOverlay from the client jar.");
                bsVarC = new bk(activity);
            } else {
                bsVarC = gZ.c(activity);
            }
            return bsVarC;
        } catch (a e) {
            cs.v(e.getMessage());
            return null;
        }
    }

    private static boolean b(Activity activity) throws a {
        Intent intent = activity.getIntent();
        if (intent.hasExtra("com.google.android.gms.ads.internal.overlay.useClientJar")) {
            return intent.getBooleanExtra("com.google.android.gms.ads.internal.overlay.useClientJar", false);
        }
        throw new a("Ad overlay requires the useClientJar flag in intent extras.");
    }

    private bs c(Activity activity) {
        try {
            return bs.a.m(t(activity).a(com.google.android.gms.dynamic.c.h(activity)));
        } catch (RemoteException e) {
            cs.b("Could not create remote AdOverlay.", e);
            return null;
        } catch (com.google.android.gms.dynamic.e.a e2) {
            cs.b("Could not create remote AdOverlay.", e2);
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.google.android.gms.dynamic.e
    /* JADX INFO: renamed from: l, reason: merged with bridge method [inline-methods] */
    public bt d(IBinder iBinder) {
        return bt.a.n(iBinder);
    }
}
