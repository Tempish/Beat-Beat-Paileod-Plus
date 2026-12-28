package com.google.android.gms.internal;

import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class am {
    public static final an fn = new an() { // from class: com.google.android.gms.internal.am.1
        @Override // com.google.android.gms.internal.an
        public void a(cv cvVar, Map<String, String> map) {
            String str = map.get("urls");
            if (str == null) {
                cs.v("URLs missing in canOpenURLs GMSG.");
                return;
            }
            String[] strArrSplit = str.split(",");
            HashMap map2 = new HashMap();
            PackageManager packageManager = cvVar.getContext().getPackageManager();
            for (String str2 : strArrSplit) {
                String[] strArrSplit2 = str2.split(";", 2);
                map2.put(str2, Boolean.valueOf(packageManager.resolveActivity(new Intent(strArrSplit2.length > 1 ? strArrSplit2[1].trim() : "android.intent.action.VIEW", Uri.parse(strArrSplit2[0].trim())), 65536) != null));
            }
            cvVar.a("openableURLs", map2);
        }
    };
    public static final an fo = new an() { // from class: com.google.android.gms.internal.am.2
        @Override // com.google.android.gms.internal.an
        public void a(cv cvVar, Map<String, String> map) {
            Uri uriA;
            String str = map.get("u");
            if (str == null) {
                cs.v("URL missing from click GMSG.");
                return;
            }
            Uri uri = Uri.parse(str);
            try {
                h hVarAC = cvVar.aC();
                uriA = (hVarAC == null || !hVarAC.a(uri)) ? uri : hVarAC.a(uri, cvVar.getContext());
            } catch (i e) {
                cs.v("Unable to append parameter to URL: " + str);
            }
            new cq(cvVar.getContext(), cvVar.aD().iF, uriA.toString()).start();
        }
    };
    public static final an fp = new an() { // from class: com.google.android.gms.internal.am.3
        @Override // com.google.android.gms.internal.an
        public void a(cv cvVar, Map<String, String> map) {
            bk bkVarAA = cvVar.aA();
            if (bkVarAA == null) {
                cs.v("A GMSG tried to close something that wasn't an overlay.");
            } else {
                bkVarAA.close();
            }
        }
    };
    public static final an fq = new an() { // from class: com.google.android.gms.internal.am.4
        @Override // com.google.android.gms.internal.an
        public void a(cv cvVar, Map<String, String> map) {
            bk bkVarAA = cvVar.aA();
            if (bkVarAA == null) {
                cs.v("A GMSG tried to use a custom close button on something that wasn't an overlay.");
            } else {
                bkVarAA.g("1".equals(map.get("custom_close")));
            }
        }
    };
    public static final an fr = new an() { // from class: com.google.android.gms.internal.am.5
        @Override // com.google.android.gms.internal.an
        public void a(cv cvVar, Map<String, String> map) {
            String str = map.get("u");
            if (str == null) {
                cs.v("URL missing from httpTrack GMSG.");
            } else {
                new cq(cvVar.getContext(), cvVar.aD().iF, str).start();
            }
        }
    };
    public static final an fs = new an() { // from class: com.google.android.gms.internal.am.6
        @Override // com.google.android.gms.internal.an
        public void a(cv cvVar, Map<String, String> map) {
            cs.t("Received log message: " + map.get("string"));
        }
    };
    public static final an ft = new ao();
    public static final an fu = new an() { // from class: com.google.android.gms.internal.am.7
        @Override // com.google.android.gms.internal.an
        public void a(cv cvVar, Map<String, String> map) {
            String str = map.get("tx");
            String str2 = map.get("ty");
            String str3 = map.get("td");
            try {
                int i = Integer.parseInt(str);
                int i2 = Integer.parseInt(str2);
                int i3 = Integer.parseInt(str3);
                h hVarAC = cvVar.aC();
                if (hVarAC != null) {
                    hVarAC.g().a(i, i2, i3);
                }
            } catch (NumberFormatException e) {
                cs.v("Could not parse touch parameters from gmsg.");
            }
        }
    };
    public static final an fv = new ap();
}
