package com.google.android.gms.ads.mediation.admob;

import android.os.Bundle;
import com.google.ads.mediation.NetworkExtras;

/* JADX INFO: loaded from: classes.dex */
public final class AdMobExtras implements NetworkExtras {
    private final Bundle je;

    public AdMobExtras(Bundle extras) {
        this.je = extras != null ? new Bundle(extras) : null;
    }

    public Bundle getExtras() {
        return this.je;
    }
}
