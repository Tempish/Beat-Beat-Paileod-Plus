package com.google.ads.mediation.admob;

import com.google.ads.mediation.MediationServerParameters;
import com.kestrel.BBVP.iap.Base64;

/* JADX INFO: loaded from: classes.dex */
public final class AdMobServerParameters extends MediationServerParameters {
    public String adJson;

    @MediationServerParameters.Parameter(name = "pubid")
    public String adUnitId;

    @MediationServerParameters.Parameter(name = "mad_hac", required = Base64.DECODE)
    public String allowHouseAds = null;
    public int tagForChildDirectedTreatment = -1;
}
