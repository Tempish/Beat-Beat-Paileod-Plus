package com.google.android.gms.internal;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.os.RemoteException;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ViewSwitcher;
import org.anddev.andengine.entity.layer.tiled.tmx.util.constants.TMXConstants;

/* JADX INFO: loaded from: classes.dex */
public final class r extends ac.a implements al, av, bn, bq, bu.a, q {
    private final bb ed;
    private final a ee;
    private final s ef = new s(this);

    private static final class a {
        public final String adUnitId;
        public final ViewSwitcher eg;
        public final Context eh;
        public final h ei;
        public final ct ej;
        public ab ek;
        public cl el;
        public x em;
        public cj en;
        public ae eo;

        public a(Context context, x xVar, String str, ct ctVar) {
            if (xVar.eG) {
                this.eg = null;
            } else {
                this.eg = new ViewSwitcher(context);
                this.eg.setMinimumWidth(xVar.widthPixels);
                this.eg.setMinimumHeight(xVar.heightPixels);
                this.eg.setVisibility(4);
            }
            this.em = xVar;
            this.adUnitId = str;
            this.eh = context;
            this.ei = new h(g.a(ctVar.iF, context));
            this.ej = ctVar;
        }
    }

    public r(Context context, x xVar, String str, bb bbVar, ct ctVar) {
        this.ee = new a(context, xVar, str, ctVar);
        this.ed = bbVar;
        cs.t("Use AdRequest.Builder.addTestDevice(\"" + cr.l(context) + "\") to get test ads on this device.");
        cn.i(context);
    }

    private void I() {
        cs.t("Ad closing.");
        if (this.ee.ek != null) {
            try {
                this.ee.ek.onAdClosed();
            } catch (RemoteException e) {
                cs.b("Could not call AdListener.onAdClosed().", e);
            }
        }
    }

    private void J() {
        cs.t("Ad leaving application.");
        if (this.ee.ek != null) {
            try {
                this.ee.ek.onAdLeftApplication();
            } catch (RemoteException e) {
                cs.b("Could not call AdListener.onAdLeftApplication().", e);
            }
        }
    }

    private void K() {
        cs.t("Ad opening.");
        if (this.ee.ek != null) {
            try {
                this.ee.ek.onAdOpened();
            } catch (RemoteException e) {
                cs.b("Could not call AdListener.onAdOpened().", e);
            }
        }
    }

    private void L() {
        cs.t("Ad finished loading.");
        if (this.ee.ek != null) {
            try {
                this.ee.ek.onAdLoaded();
            } catch (RemoteException e) {
                cs.b("Could not call AdListener.onAdLoaded().", e);
            }
        }
    }

    private boolean M() {
        boolean z = true;
        if (!cn.a(this.ee.eh.getPackageManager(), this.ee.eh.getPackageName(), "android.permission.INTERNET")) {
            if (!this.ee.em.eG) {
                cr.a(this.ee.eg, this.ee.em, "Missing internet permission in AndroidManifest.xml.", "Missing internet permission in AndroidManifest.xml. You must have the following declaration: <uses-permission android:name=\"android.permission.INTERNET\" />");
            }
            z = false;
        }
        if (!cn.h(this.ee.eh)) {
            if (!this.ee.em.eG) {
                cr.a(this.ee.eg, this.ee.em, "Missing AdActivity with android:configChanges in AndroidManifest.xml.", "Missing AdActivity with android:configChanges in AndroidManifest.xml. You must have the following declaration within the <application> element: <activity android:name=\"com.google.android.gms.ads.AdActivity\" android:configChanges=\"keyboard|keyboardHidden|orientation|screenLayout|uiMode|screenSize|smallestScreenSize\" />");
            }
            z = false;
        }
        if (!z && !this.ee.em.eG) {
            this.ee.eg.setVisibility(0);
        }
        return z;
    }

    private void N() {
        if (this.ee.en == null) {
            cs.v("Ad state was null when trying to ping click URLs.");
            return;
        }
        cs.r("Pinging click URLs.");
        if (this.ee.en.fK != null) {
            cn.a(this.ee.eh, this.ee.ej.iF, this.ee.en.fK);
        }
        if (this.ee.en.ip == null || this.ee.en.ip.fK == null) {
            return;
        }
        az.a(this.ee.eh, this.ee.ej.iF, this.ee.en, this.ee.adUnitId, false, this.ee.en.ip.fK);
    }

    private void O() {
        if (this.ee.en != null) {
            this.ee.en.gI.destroy();
            this.ee.en = null;
        }
    }

    private void a(int i) {
        cs.v("Failed to load ad: " + i);
        if (this.ee.ek != null) {
            try {
                this.ee.ek.onAdFailedToLoad(i);
            } catch (RemoteException e) {
                cs.b("Could not call AdListener.onAdFailedToLoad().", e);
            }
        }
    }

    private void b(View view) {
        this.ee.eg.addView(view, new ViewGroup.LayoutParams(-2, -2));
    }

    private void b(boolean z) {
        if (this.ee.en == null) {
            cs.v("Ad state was null when trying to ping impression URLs.");
            return;
        }
        cs.r("Pinging Impression URLs.");
        if (this.ee.en.fL != null) {
            cn.a(this.ee.eh, this.ee.ej.iF, this.ee.en.fL);
        }
        if (this.ee.en.ip != null && this.ee.en.ip.fL != null) {
            az.a(this.ee.eh, this.ee.ej.iF, this.ee.en, this.ee.adUnitId, z, this.ee.en.ip.fL);
        }
        if (this.ee.en.ga == null || this.ee.en.ga.fG == null) {
            return;
        }
        az.a(this.ee.eh, this.ee.ej.iF, this.ee.en, this.ee.adUnitId, z, this.ee.en.ga.fG);
    }

    private boolean b(cj cjVar) {
        if (cjVar.hw) {
            try {
                View view = (View) com.google.android.gms.dynamic.c.b(cjVar.gb.getView());
                View nextView = this.ee.eg.getNextView();
                if (nextView != null) {
                    this.ee.eg.removeView(nextView);
                }
                try {
                    b(view);
                } catch (Throwable th) {
                    cs.b("Could not add mediation view to view hierarchy.", th);
                    return false;
                }
            } catch (RemoteException e) {
                cs.b("Could not get View from mediation adapter.", e);
                return false;
            }
        } else if (cjVar.iq != null) {
            cjVar.gI.a(cjVar.iq);
            this.ee.eg.removeAllViews();
            this.ee.eg.setMinimumWidth(cjVar.iq.widthPixels);
            this.ee.eg.setMinimumHeight(cjVar.iq.heightPixels);
            b(cjVar.gI);
        }
        if (this.ee.eg.getChildCount() > 1) {
            this.ee.eg.showNext();
        }
        if (this.ee.en != null) {
            View nextView2 = this.ee.eg.getNextView();
            if (nextView2 instanceof cv) {
                ((cv) nextView2).a(this.ee.eh, this.ee.em);
            } else if (nextView2 != null) {
                this.ee.eg.removeView(nextView2);
            }
            if (this.ee.en.gb != null) {
                try {
                    this.ee.en.gb.destroy();
                } catch (RemoteException e2) {
                    cs.v("Could not destroy previous mediation adapter.");
                }
            }
        }
        this.ee.eg.setVisibility(0);
        return true;
    }

    private bz.a c(v vVar) {
        PackageInfo packageInfo;
        Bundle bundle;
        ApplicationInfo applicationInfo = this.ee.eh.getApplicationInfo();
        try {
            packageInfo = this.ee.eh.getPackageManager().getPackageInfo(applicationInfo.packageName, 0);
        } catch (PackageManager.NameNotFoundException e) {
            packageInfo = null;
        }
        if (this.ee.em.eG || this.ee.eg.getParent() == null) {
            bundle = null;
        } else {
            int[] iArr = new int[2];
            this.ee.eg.getLocationOnScreen(iArr);
            int i = iArr[0];
            int i2 = iArr[1];
            DisplayMetrics displayMetrics = this.ee.eh.getResources().getDisplayMetrics();
            int width = this.ee.eg.getWidth();
            int height = this.ee.eg.getHeight();
            int i3 = (!this.ee.eg.isShown() || i + width <= 0 || i2 + height <= 0 || i > displayMetrics.widthPixels || i2 > displayMetrics.heightPixels) ? 0 : 1;
            bundle = new Bundle(5);
            bundle.putInt(TMXConstants.TAG_OBJECT_ATTRIBUTE_X, i);
            bundle.putInt(TMXConstants.TAG_OBJECT_ATTRIBUTE_Y, i2);
            bundle.putInt("width", width);
            bundle.putInt("height", height);
            bundle.putInt(TMXConstants.TAG_LAYER_ATTRIBUTE_VISIBLE, i3);
        }
        return new bz.a(bundle, vVar, this.ee.em, this.ee.adUnitId, applicationInfo, packageInfo, ck.ar(), ck.ir, this.ee.ej);
    }

    @Override // com.google.android.gms.internal.bn
    public void A() {
        if (this.ee.em.eG) {
            O();
        }
        I();
    }

    @Override // com.google.android.gms.internal.bn
    public void B() {
        if (this.ee.em.eG) {
            b(false);
        }
        K();
    }

    @Override // com.google.android.gms.internal.av
    public void C() {
        w();
    }

    @Override // com.google.android.gms.internal.av
    public void D() {
        A();
    }

    @Override // com.google.android.gms.internal.av
    public void E() {
        z();
    }

    @Override // com.google.android.gms.internal.av
    public void F() {
        B();
    }

    @Override // com.google.android.gms.internal.av
    public void G() {
        if (this.ee.en != null) {
            cs.v("Mediation adapter " + this.ee.en.gc + " refreshed, but mediation adapters should never refresh.");
        }
        b(true);
        L();
    }

    @Override // com.google.android.gms.internal.ac
    public void H() {
        du.B("recordManualImpression must be called on the main UI thread.");
        if (this.ee.en == null) {
            cs.v("Ad state was null when trying to ping manual tracking URLs.");
            return;
        }
        cs.r("Pinging manual tracking URLs.");
        if (this.ee.en.hy != null) {
            cn.a(this.ee.eh, this.ee.ej.iF, this.ee.en.hy);
        }
    }

    @Override // com.google.android.gms.internal.ac
    public void a(ab abVar) {
        du.B("setAdListener must be called on the main UI thread.");
        this.ee.ek = abVar;
    }

    @Override // com.google.android.gms.internal.ac
    public void a(ae aeVar) {
        du.B("setAppEventListener must be called on the main UI thread.");
        this.ee.eo = aeVar;
    }

    @Override // com.google.android.gms.internal.bu.a
    public void a(cj cjVar) {
        this.ee.el = null;
        if (cjVar.errorCode == -1) {
            return;
        }
        boolean z = cjVar.hp.extras != null ? cjVar.hp.extras.getBoolean("_noRefresh", false) : false;
        if (this.ee.em.eG) {
            cn.a(cjVar.gI);
        } else if (!z) {
            if (cjVar.fO > 0) {
                this.ef.a(cjVar.hp, cjVar.fO);
            } else if (cjVar.ip != null && cjVar.ip.fO > 0) {
                this.ef.a(cjVar.hp, cjVar.ip.fO);
            } else if (!cjVar.hw && cjVar.errorCode == 2) {
                this.ef.d(cjVar.hp);
            }
        }
        if (cjVar.errorCode == 3 && cjVar.ip != null && cjVar.ip.fM != null) {
            cs.r("Pinging no fill URLs.");
            az.a(this.ee.eh, this.ee.ej.iF, cjVar, this.ee.adUnitId, false, cjVar.ip.fM);
        }
        if (cjVar.errorCode != -2) {
            a(cjVar.errorCode);
            return;
        }
        if (!this.ee.em.eG && !b(cjVar)) {
            a(0);
            return;
        }
        if (this.ee.en != null && this.ee.en.gd != null) {
            this.ee.en.gd.a((av) null);
        }
        if (cjVar.gd != null) {
            cjVar.gd.a(this);
        }
        this.ee.en = cjVar;
        if (cjVar.iq != null) {
            this.ee.em = cjVar.iq;
        }
        if (!this.ee.em.eG) {
            b(false);
        }
        L();
    }

    @Override // com.google.android.gms.internal.ac
    public void a(x xVar) {
        du.B("setAdSize must be called on the main UI thread.");
        this.ee.em = xVar;
        if (this.ee.en != null) {
            this.ee.en.gI.a(xVar);
        }
        if (this.ee.eg.getChildCount() > 1) {
            this.ee.eg.removeView(this.ee.eg.getNextView());
        }
        this.ee.eg.setMinimumWidth(xVar.widthPixels);
        this.ee.eg.setMinimumHeight(xVar.heightPixels);
        this.ee.eg.requestLayout();
    }

    @Override // com.google.android.gms.internal.ac
    public boolean a(v vVar) {
        cv cvVarA;
        cv cvVar;
        du.B("loadAd must be called on the main UI thread.");
        if (this.ee.el != null) {
            cs.v("An ad request is already in progress. Aborting.");
            return false;
        }
        if (this.ee.em.eG && this.ee.en != null) {
            cs.v("An interstitial is already loading. Aborting.");
            return false;
        }
        if (!M()) {
            return false;
        }
        cs.t("Starting ad request.");
        this.ef.cancel();
        bz.a aVarC = c(vVar);
        if (this.ee.em.eG) {
            cv cvVarA2 = cv.a(this.ee.eh, this.ee.em, false, false, this.ee.ei, this.ee.ej);
            cvVarA2.aB().a(this, null, this, this, true);
            cvVar = cvVarA2;
        } else {
            View nextView = this.ee.eg.getNextView();
            if (nextView instanceof cv) {
                cvVarA = (cv) nextView;
                cvVarA.a(this.ee.eh, this.ee.em);
            } else {
                if (nextView != null) {
                    this.ee.eg.removeView(nextView);
                }
                cvVarA = cv.a(this.ee.eh, this.ee.em, false, false, this.ee.ei, this.ee.ej);
                if (this.ee.em.eH == null) {
                    b(cvVarA);
                }
            }
            cvVarA.aB().a(this, this, this, this, false);
            cvVar = cvVarA;
        }
        this.ee.el = bu.a(this.ee.eh, aVarC, this.ee.ei, cvVar, this.ed, this);
        return true;
    }

    public void b(v vVar) {
        Object parent = this.ee.eg.getParent();
        if ((parent instanceof View) && ((View) parent).isShown() && cn.as()) {
            a(vVar);
        } else {
            cs.t("Ad is not visible. Not refreshing ad.");
            this.ef.d(vVar);
        }
    }

    @Override // com.google.android.gms.internal.ac
    public void destroy() {
        du.B("destroy must be called on the main UI thread.");
        this.ee.ek = null;
        this.ee.eo = null;
        this.ef.cancel();
        stopLoading();
        if (this.ee.eg != null) {
            this.ee.eg.removeAllViews();
        }
        if (this.ee.en == null || this.ee.en.gI == null) {
            return;
        }
        this.ee.en.gI.destroy();
    }

    @Override // com.google.android.gms.internal.ac
    public boolean isReady() {
        du.B("isLoaded must be called on the main UI thread.");
        return this.ee.el == null && this.ee.en != null;
    }

    @Override // com.google.android.gms.internal.al
    public void onAppEvent(String name, String info) {
        if (this.ee.eo != null) {
            try {
                this.ee.eo.onAppEvent(name, info);
            } catch (RemoteException e) {
                cs.b("Could not call the AppEventListener.", e);
            }
        }
    }

    @Override // com.google.android.gms.internal.ac
    public void pause() {
        du.B("pause must be called on the main UI thread.");
        if (this.ee.en != null) {
            cn.a(this.ee.en.gI);
        }
    }

    @Override // com.google.android.gms.internal.ac
    public void resume() {
        du.B("resume must be called on the main UI thread.");
        if (this.ee.en != null) {
            cn.b(this.ee.en.gI);
        }
    }

    @Override // com.google.android.gms.internal.ac
    public void showInterstitial() {
        du.B("showInterstitial must be called on the main UI thread.");
        if (!this.ee.em.eG) {
            cs.v("Cannot call showInterstitial on a banner ad.");
            return;
        }
        if (this.ee.en == null) {
            cs.v("The interstitial has not loaded.");
            return;
        }
        if (this.ee.en.gI.aE()) {
            cs.v("The interstitial is already showing.");
            return;
        }
        this.ee.en.gI.l(true);
        if (!this.ee.en.hw) {
            bk.a(this.ee.eh, new bm(this, this, this, this.ee.en.gI, this.ee.en.orientation, this.ee.ej));
            return;
        }
        try {
            this.ee.en.gb.showInterstitial();
        } catch (RemoteException e) {
            cs.b("Could not show interstitial.", e);
            O();
        }
    }

    @Override // com.google.android.gms.internal.ac
    public void stopLoading() {
        du.B("stopLoading must be called on the main UI thread.");
        if (this.ee.en != null) {
            this.ee.en.gI.stopLoading();
            this.ee.en = null;
        }
        if (this.ee.el != null) {
            this.ee.el.cancel();
        }
    }

    @Override // com.google.android.gms.internal.q
    public void w() {
        N();
    }

    @Override // com.google.android.gms.internal.ac
    public com.google.android.gms.dynamic.b x() {
        du.B("getAdFrame must be called on the main UI thread.");
        return com.google.android.gms.dynamic.c.h(this.ee.eg);
    }

    @Override // com.google.android.gms.internal.ac
    public x y() {
        du.B("getAdSize must be called on the main UI thread.");
        return this.ee.em;
    }

    @Override // com.google.android.gms.internal.bq
    public void z() {
        J();
    }
}
