package com.google.android.gms.internal;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.anddev.andengine.entity.layer.tiled.tmx.util.constants.TMXConstants;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class at {
    public final String adJson;
    public final String fD;
    public final List<String> fE;
    public final String fF;
    public final List<String> fG;
    public final String fH;

    public at(JSONObject jSONObject) throws JSONException {
        this.fD = jSONObject.getString(TMXConstants.TAG_TILE_ATTRIBUTE_ID);
        JSONArray jSONArray = jSONObject.getJSONArray("adapters");
        ArrayList arrayList = new ArrayList(jSONArray.length());
        for (int i = 0; i < jSONArray.length(); i++) {
            arrayList.add(jSONArray.getString(i));
        }
        this.fE = Collections.unmodifiableList(arrayList);
        this.fF = jSONObject.optString("allocation_id", null);
        this.fG = az.a(jSONObject, "imp_urls");
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("ad");
        this.adJson = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.toString() : null;
        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject(TMXConstants.TAG_DATA);
        this.fH = jSONObjectOptJSONObject2 != null ? jSONObjectOptJSONObject2.toString() : null;
    }
}
