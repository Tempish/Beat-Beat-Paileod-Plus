package com.google.android.gms.internal;

import android.content.Context;
import android.graphics.Color;
import android.location.Location;
import android.text.TextUtils;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import org.anddev.andengine.entity.layer.tiled.tmx.util.constants.TMXConstants;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class cf {
    private static final SimpleDateFormat hH = new SimpleDateFormat("yyyyMMdd");

    public static cb a(Context context, bz bzVar, String str) {
        cb cbVar;
        List<String> list;
        List<String> list2;
        List<String> list3;
        try {
            JSONObject jSONObject = new JSONObject(str);
            String strOptString = jSONObject.optString("ad_base_url", null);
            String strOptString2 = jSONObject.optString("ad_url", null);
            String strOptString3 = jSONObject.optString("ad_size", null);
            String strOptString4 = jSONObject.optString("ad_html", null);
            long j = jSONObject.has("interstitial_timeout") ? (long) (jSONObject.getDouble("interstitial_timeout") * 1000.0d) : -1L;
            String strOptString5 = jSONObject.optString(TMXConstants.TAG_MAP_ATTRIBUTE_ORIENTATION, null);
            int iAt = -1;
            if ("portrait".equals(strOptString5)) {
                iAt = cn.au();
            } else if ("landscape".equals(strOptString5)) {
                iAt = cn.at();
            }
            if (TextUtils.isEmpty(strOptString4)) {
                if (TextUtils.isEmpty(strOptString2)) {
                    cs.v("Could not parse the mediation config: Missing required ad_html or ad_url field.");
                    return new cb(0);
                }
                cb cbVarA = ce.a(context, bzVar.ej.iF, strOptString2);
                strOptString = cbVarA.gK;
                strOptString4 = cbVarA.hu;
                cbVar = cbVarA;
            } else {
                if (TextUtils.isEmpty(strOptString)) {
                    cs.v("Could not parse the mediation config: Missing required ad_base_url field");
                    return new cb(0);
                }
                cbVar = null;
            }
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("click_urls");
            List<String> linkedList = cbVar == null ? null : cbVar.fK;
            if (jSONArrayOptJSONArray != null) {
                if (linkedList == null) {
                    linkedList = new LinkedList<>();
                }
                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                    linkedList.add(jSONArrayOptJSONArray.getString(i));
                }
                list = linkedList;
            } else {
                list = linkedList;
            }
            JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("impression_urls");
            List<String> linkedList2 = cbVar == null ? null : cbVar.fL;
            if (jSONArrayOptJSONArray2 != null) {
                if (linkedList2 == null) {
                    linkedList2 = new LinkedList<>();
                }
                for (int i2 = 0; i2 < jSONArrayOptJSONArray2.length(); i2++) {
                    linkedList2.add(jSONArrayOptJSONArray2.getString(i2));
                }
                list2 = linkedList2;
            } else {
                list2 = linkedList2;
            }
            JSONArray jSONArrayOptJSONArray3 = jSONObject.optJSONArray("manual_impression_urls");
            List<String> linkedList3 = cbVar == null ? null : cbVar.hy;
            if (jSONArrayOptJSONArray3 != null) {
                if (linkedList3 == null) {
                    linkedList3 = new LinkedList<>();
                }
                for (int i3 = 0; i3 < jSONArrayOptJSONArray3.length(); i3++) {
                    linkedList3.add(jSONArrayOptJSONArray3.getString(i3));
                }
                list3 = linkedList3;
            } else {
                list3 = linkedList3;
            }
            if (cbVar != null) {
                if (cbVar.orientation != -1) {
                    iAt = cbVar.orientation;
                }
                if (cbVar.hv > 0) {
                    j = cbVar.hv;
                }
            }
            return new cb(strOptString, strOptString4, list, list2, j, false, -1L, list3, -1L, iAt, strOptString3);
        } catch (JSONException e) {
            cs.v("Could not parse the mediation config: " + e.getMessage());
            return new cb(0);
        }
    }

    public static String a(bz bzVar, ci ciVar, Location location) {
        try {
            HashMap map = new HashMap();
            if (bzVar.ho != null) {
                map.put("ad_pos", bzVar.ho);
            }
            a((HashMap<String, Object>) map, bzVar.hp);
            map.put("format", bzVar.em.eF);
            if (bzVar.em.width == -1) {
                map.put("smart_w", "full");
            }
            if (bzVar.em.height == -2) {
                map.put("smart_h", "auto");
            }
            if (bzVar.em.eH != null) {
                StringBuilder sb = new StringBuilder();
                for (x xVar : bzVar.em.eH) {
                    if (sb.length() != 0) {
                        sb.append("|");
                    }
                    sb.append(xVar.width == -1 ? (int) (xVar.widthPixels / ciVar.im) : xVar.width);
                    sb.append(TMXConstants.TAG_OBJECT_ATTRIBUTE_X);
                    sb.append(xVar.height == -2 ? (int) (xVar.heightPixels / ciVar.im) : xVar.height);
                }
                map.put("sz", sb);
            }
            map.put("slotname", bzVar.adUnitId);
            map.put("pn", bzVar.applicationInfo.packageName);
            if (bzVar.hq != null) {
                map.put("vc", Integer.valueOf(bzVar.hq.versionCode));
            }
            map.put("ms", bzVar.hr);
            map.put("seq_num", bzVar.hs);
            map.put("session_id", bzVar.ht);
            map.put("js", bzVar.ej.iF);
            a((HashMap<String, Object>) map, ciVar);
            if (bzVar.hp.versionCode >= 2 && bzVar.hp.eE != null) {
                a((HashMap<String, Object>) map, bzVar.hp.eE);
            }
            if (cs.n(2)) {
                cs.u("Ad Request JSON: " + cn.m(map).toString(2));
            }
            return cn.m(map).toString();
        } catch (JSONException e) {
            cs.v("Problem serializing ad request to JSON: " + e.getMessage());
            return null;
        }
    }

    private static void a(HashMap<String, Object> map, Location location) {
        HashMap map2 = new HashMap();
        Float fValueOf = Float.valueOf(location.getAccuracy() * 1000.0f);
        Long lValueOf = Long.valueOf(location.getTime() * 1000);
        Long lValueOf2 = Long.valueOf((long) (location.getLatitude() * 1.0E7d));
        Long lValueOf3 = Long.valueOf((long) (location.getLongitude() * 1.0E7d));
        map2.put("radius", fValueOf);
        map2.put("lat", lValueOf2);
        map2.put("long", lValueOf3);
        map2.put("time", lValueOf);
        map.put("uule", map2);
    }

    private static void a(HashMap<String, Object> map, ai aiVar) {
        String str;
        String str2 = null;
        if (Color.alpha(aiVar.eZ) != 0) {
            map.put("acolor", m(aiVar.eZ));
        }
        if (Color.alpha(aiVar.backgroundColor) != 0) {
            map.put("bgcolor", m(aiVar.backgroundColor));
        }
        if (Color.alpha(aiVar.fa) != 0 && Color.alpha(aiVar.fb) != 0) {
            map.put("gradientto", m(aiVar.fa));
            map.put("gradientfrom", m(aiVar.fb));
        }
        if (Color.alpha(aiVar.fc) != 0) {
            map.put("bcolor", m(aiVar.fc));
        }
        map.put("bthick", Integer.toString(aiVar.fd));
        switch (aiVar.fe) {
            case 0:
                str = "none";
                break;
            case 1:
                str = "dashed";
                break;
            case 2:
                str = "dotted";
                break;
            case 3:
                str = "solid";
                break;
            default:
                str = null;
                break;
        }
        if (str != null) {
            map.put("btype", str);
        }
        switch (aiVar.ff) {
            case 0:
                str2 = "light";
                break;
            case 1:
                str2 = "medium";
                break;
            case 2:
                str2 = "dark";
                break;
        }
        if (str2 != null) {
            map.put("callbuttoncolor", str2);
        }
        if (aiVar.fg != null) {
            map.put("channel", aiVar.fg);
        }
        if (Color.alpha(aiVar.fh) != 0) {
            map.put("dcolor", m(aiVar.fh));
        }
        if (aiVar.fi != null) {
            map.put("font", aiVar.fi);
        }
        if (Color.alpha(aiVar.fj) != 0) {
            map.put("hcolor", m(aiVar.fj));
        }
        map.put("headersize", Integer.toString(aiVar.fk));
        if (aiVar.fl != null) {
            map.put("q", aiVar.fl);
        }
    }

    private static void a(HashMap<String, Object> map, ci ciVar) {
        map.put("am", Integer.valueOf(ciVar.hW));
        map.put("cog", j(ciVar.hX));
        map.put("coh", j(ciVar.hY));
        if (!TextUtils.isEmpty(ciVar.hZ)) {
            map.put("carrier", ciVar.hZ);
        }
        map.put("gl", ciVar.ia);
        if (ciVar.ib) {
            map.put("simulator", 1);
        }
        map.put("ma", j(ciVar.ic));
        map.put("sp", j(ciVar.id));
        map.put("hl", ciVar.ie);
        if (!TextUtils.isEmpty(ciVar.f1if)) {
            map.put("mv", ciVar.f1if);
        }
        map.put("muv", Integer.valueOf(ciVar.ig));
        if (ciVar.ih != -2) {
            map.put("cnt", Integer.valueOf(ciVar.ih));
        }
        map.put("gnt", Integer.valueOf(ciVar.ii));
        map.put("pt", Integer.valueOf(ciVar.ij));
        map.put("rm", Integer.valueOf(ciVar.ik));
        map.put("riv", Integer.valueOf(ciVar.il));
        map.put("u_sd", Float.valueOf(ciVar.im));
        map.put("sh", Integer.valueOf(ciVar.io));
        map.put("sw", Integer.valueOf(ciVar.in));
    }

    private static void a(HashMap<String, Object> map, v vVar) {
        if (vVar.ex != -1) {
            map.put("cust_age", hH.format(new Date(vVar.ex)));
        }
        if (vVar.extras != null) {
            map.put("extras", vVar.extras);
        }
        if (vVar.ey != -1) {
            map.put("cust_gender", Integer.valueOf(vVar.ey));
        }
        if (vVar.ez != null) {
            map.put("kw", vVar.ez);
        }
        if (vVar.tagForChildDirectedTreatment != -1) {
            map.put("tag_for_child_directed_treatment", Integer.valueOf(vVar.tagForChildDirectedTreatment));
        }
        if (vVar.eA) {
            map.put("adtest", "on");
        }
        if (vVar.versionCode >= 2) {
            if (vVar.eB) {
                map.put("d_imp_hdr", 1);
            }
            if (!TextUtils.isEmpty(vVar.eC)) {
                map.put("ppid", vVar.eC);
            }
            if (vVar.eD != null) {
                a(map, vVar.eD);
            }
        }
    }

    private static Integer j(boolean z) {
        return Integer.valueOf(z ? 1 : 0);
    }

    private static String m(int i) {
        return String.format(Locale.US, "#%06x", Integer.valueOf(16777215 & i));
    }
}
