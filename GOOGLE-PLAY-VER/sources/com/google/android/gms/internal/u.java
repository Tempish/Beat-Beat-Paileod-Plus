package com.google.android.gms.internal;

import android.content.Context;
import android.os.IBinder;
import android.os.RemoteException;
import com.google.android.gms.common.GooglePlayServicesUtil;

/* JADX INFO: loaded from: classes.dex */
public final class u extends com.google.android.gms.dynamic.e<ad> {
    private static final u ew = new u();

    private u() {
        super("com.google.android.gms.ads.AdManagerCreatorImpl");
    }

    public static ac a(Context context, x xVar, String str, ba baVar) {
        ac acVarB;
        if (GooglePlayServicesUtil.isGooglePlayServicesAvailable(context) == 0 && (acVarB = ew.b(context, xVar, str, baVar)) != null) {
            return acVarB;
        }
        cs.r("Using AdManager from the client jar.");
        return new r(context, xVar, str, baVar, new ct(GooglePlayServicesUtil.GOOGLE_PLAY_SERVICES_VERSION_CODE, GooglePlayServicesUtil.GOOGLE_PLAY_SERVICES_VERSION_CODE, true));
    }

    private ac b(Context context, x xVar, String str, ba baVar) {
        try {
            return ac.a.f(t(context).a(com.google.android.gms.dynamic.c.h(context), xVar, str, baVar, GooglePlayServicesUtil.GOOGLE_PLAY_SERVICES_VERSION_CODE));
        } catch (RemoteException e) {
            cs.b("Could not create remote AdManager.", e);
            return null;
        } catch (com.google.android.gms.dynamic.e.a e2) {
            cs.b("Could not create remote AdManager.", e2);
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.google.android.gms.dynamic.e
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public ad d(IBinder iBinder) {
        return ad.a.g(iBinder);
    }
}
