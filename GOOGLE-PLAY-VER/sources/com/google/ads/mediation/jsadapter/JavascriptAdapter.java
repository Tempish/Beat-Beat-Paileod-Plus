package com.google.ads.mediation.jsadapter;

import android.app.Activity;
import android.view.View;
import android.webkit.WebView;
import android.widget.FrameLayout;
import com.google.ads.AdRequest;
import com.google.ads.AdSize;
import com.google.ads.mediation.EmptyNetworkExtras;
import com.google.ads.mediation.MediationAdRequest;
import com.google.ads.mediation.MediationBannerAdapter;
import com.google.ads.mediation.MediationBannerListener;
import com.google.android.gms.internal.cs;

/* JADX INFO: loaded from: classes.dex */
public final class JavascriptAdapter implements MediationBannerAdapter<EmptyNetworkExtras, JavascriptServerParameters> {
    private WebView C;
    private FrameLayout D;
    private boolean E;
    private MediationBannerListener k;
    private int v;
    private int w;

    @Override // com.google.ads.mediation.MediationAdapter
    public void destroy() {
        this.E = true;
    }

    @Override // com.google.ads.mediation.MediationAdapter
    public Class<EmptyNetworkExtras> getAdditionalParametersType() {
        return EmptyNetworkExtras.class;
    }

    @Override // com.google.ads.mediation.MediationBannerAdapter
    public View getBannerView() {
        return this.D;
    }

    @Override // com.google.ads.mediation.MediationAdapter
    public Class<JavascriptServerParameters> getServerParametersType() {
        return JavascriptServerParameters.class;
    }

    public WebView getWebView() {
        return this.C;
    }

    public int getWebViewHeight() {
        return this.v;
    }

    public int getWebViewWidth() {
        return this.w;
    }

    public void passbackReceived() {
        cs.r("Passback received");
        sendAdNotReceivedUpdate();
    }

    @Override // com.google.ads.mediation.MediationBannerAdapter
    public void requestBannerAd(MediationBannerListener listener, Activity activity, JavascriptServerParameters serverParameters, AdSize adSize, MediationAdRequest mediationAdRequest, EmptyNetworkExtras extras) {
        this.k = listener;
        this.v = serverParameters.height != null ? serverParameters.height.intValue() : adSize.getHeightInPixels(activity);
        this.w = serverParameters.width != null ? serverParameters.width.intValue() : adSize.getWidthInPixels(activity);
        this.E = false;
        this.C = new WebView(activity);
        this.C.getSettings().setJavaScriptEnabled(true);
        this.C.setWebViewClient(new BannerWebViewClient(this, serverParameters.passBackUrl));
        this.C.setBackgroundColor(0);
        this.D = new FrameLayout(activity);
        this.D.addView(this.C, new FrameLayout.LayoutParams(this.w, this.v, 17));
        this.C.loadDataWithBaseURL(null, serverParameters.htmlScript, "text/html", "utf-8", null);
    }

    public void sendAdNotReceivedUpdate() {
        if (this.E) {
            return;
        }
        this.E = true;
        this.k.onFailedToReceiveAd(this, AdRequest.ErrorCode.NO_FILL);
    }

    public void sendAdReceivedUpdate() {
        if (this.E) {
            return;
        }
        this.E = true;
        this.k.onReceivedAd(this);
    }

    public boolean shouldStopAdCheck() {
        return this.E;
    }

    public void startCheckingForAd() {
        new AdViewCheckTask(this, 200L, 100L).start();
    }
}
