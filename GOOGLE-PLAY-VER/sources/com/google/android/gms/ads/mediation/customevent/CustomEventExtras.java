package com.google.android.gms.ads.mediation.customevent;

import com.google.ads.mediation.NetworkExtras;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class CustomEventExtras implements NetworkExtras {
    private final HashMap<String, Object> jf = new HashMap<>();

    public Object getExtra(String label) {
        return this.jf.get(label);
    }

    public void setExtra(String label, Object value) {
        this.jf.put(label, value);
    }
}
