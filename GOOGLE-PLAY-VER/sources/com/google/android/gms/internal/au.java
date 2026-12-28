package com.google.android.gms.internal;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class au {
    public final List<at> fI;
    public final long fJ;
    public final List<String> fK;
    public final List<String> fL;
    public final List<String> fM;
    public final String fN;
    public final long fO;

    public au(String str) throws JSONException {
        JSONObject jSONObject = new JSONObject(str);
        if (cs.n(2)) {
            cs.u("Mediation Response JSON: " + jSONObject.toString(2));
        }
        JSONArray jSONArray = jSONObject.getJSONArray("ad_networks");
        ArrayList arrayList = new ArrayList(jSONArray.length());
        for (int i = 0; i < jSONArray.length(); i++) {
            arrayList.add(new at(jSONArray.getJSONObject(i)));
        }
        this.fI = Collections.unmodifiableList(arrayList);
        this.fN = jSONObject.getString("qdata");
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("settings");
        if (jSONObjectOptJSONObject == null) {
            this.fJ = -1L;
            this.fK = null;
            this.fL = null;
            this.fM = null;
            this.fO = -1L;
            return;
        }
        this.fJ = jSONObjectOptJSONObject.optLong("ad_network_timeout_millis", -1L);
        this.fK = az.a(jSONObjectOptJSONObject, "click_urls");
        this.fL = az.a(jSONObjectOptJSONObject, "imp_urls");
        this.fM = az.a(jSONObjectOptJSONObject, "nofill_urls");
        long jOptLong = jSONObjectOptJSONObject.optLong("refresh", -1L);
        this.fO = jOptLong > 0 ? 1000 * jOptLong : -1L;
    }
}
