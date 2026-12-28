package com.google.android.gms.internal;

import android.content.Context;
import android.text.TextUtils;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class ce extends cd.a {
    private static final Object hA = new Object();
    private static ce hB;
    private final aq hC;
    private final Context mContext;

    private ce(Context context, aq aqVar) {
        this.mContext = context;
        this.hC = aqVar;
    }

    private static cb a(final Context context, aq aqVar, final bz bzVar) {
        String string;
        cs.r("Starting ad request from service.");
        aqVar.init();
        ci ciVar = new ci(context);
        if (ciVar.ih == -1) {
            cs.r("Device is offline.");
            return new cb(2);
        }
        final cg cgVar = new cg();
        if (bzVar.hp.extras != null && (string = bzVar.hp.extras.getString("_ad")) != null) {
            return cf.a(context, bzVar, string);
        }
        final String strA = cf.a(bzVar, ciVar, aqVar.a(250L));
        if (strA == null) {
            return new cb(0);
        }
        cr.iE.post(new Runnable() { // from class: com.google.android.gms.internal.ce.1
            @Override // java.lang.Runnable
            public void run() {
                cv cvVarA = cv.a(context, new x(), false, false, null, bzVar.ej);
                cvVarA.setWillNotDraw(true);
                cgVar.b(cvVarA);
                cw cwVarAB = cvVarA.aB();
                cwVarAB.a("/invalidRequest", cgVar.hJ);
                cwVarAB.a("/loadAdURL", cgVar.hK);
                cwVarAB.a("/log", am.fs);
                cs.r("Getting the ad request URL.");
                cvVarA.loadDataWithBaseURL("http://googleads.g.doubleclick.net", "<!DOCTYPE html><html><head><script src=\"http://googleads.g.doubleclick.net/mads/static/sdk/native/sdk-core-v40.js\"></script><script>AFMA_buildAdURL(" + strA + ");</script></head><body></body></html>", "text/html", "UTF-8", null);
            }
        });
        String strAp = cgVar.ap();
        return TextUtils.isEmpty(strAp) ? new cb(cgVar.getErrorCode()) : a(context, bzVar.ej.iF, strAp);
    }

    public static cb a(Context context, String str, String str2) {
        try {
            ch chVar = new ch();
            URL url = new URL(str2);
            int i = 0;
            while (true) {
                HttpURLConnection httpURLConnection = (HttpURLConnection) url.openConnection();
                try {
                    cn.a(context, str, false, httpURLConnection);
                    int responseCode = httpURLConnection.getResponseCode();
                    Map<String, List<String>> headerFields = httpURLConnection.getHeaderFields();
                    if (responseCode >= 200 && responseCode < 300) {
                        String string = url.toString();
                        String strA = cn.a(new InputStreamReader(httpURLConnection.getInputStream()));
                        a(string, headerFields, strA, responseCode);
                        chVar.a(string, headerFields, strA);
                        cb cbVarAq = chVar.aq();
                        httpURLConnection.disconnect();
                        return cbVarAq;
                    }
                    a(url.toString(), headerFields, null, responseCode);
                    if (responseCode < 300 || responseCode >= 400) {
                        cs.v("Received error HTTP response code: " + responseCode);
                        cb cbVar = new cb(0);
                        httpURLConnection.disconnect();
                        return cbVar;
                    }
                    String headerField = httpURLConnection.getHeaderField("Location");
                    if (TextUtils.isEmpty(headerField)) {
                        cs.v("No location header to follow redirect.");
                        cb cbVar2 = new cb(0);
                        httpURLConnection.disconnect();
                        return cbVar2;
                    }
                    url = new URL(headerField);
                    i++;
                    if (i > 5) {
                        cs.v("Too many redirects.");
                        cb cbVar3 = new cb(0);
                        httpURLConnection.disconnect();
                        return cbVar3;
                    }
                    chVar.d(headerFields);
                    httpURLConnection.disconnect();
                } catch (Throwable th) {
                    httpURLConnection.disconnect();
                    throw th;
                }
            }
        } catch (IOException e) {
            cs.v("Error while connecting to ad server: " + e.getMessage());
            return new cb(2);
        }
    }

    public static ce a(Context context, aq aqVar) {
        ce ceVar;
        synchronized (hA) {
            if (hB == null) {
                hB = new ce(context.getApplicationContext(), aqVar);
            }
            ceVar = hB;
        }
        return ceVar;
    }

    private static void a(String str, Map<String, List<String>> map, String str2, int i) {
        if (cs.n(2)) {
            cs.u("Http Response: {\n  URL:\n    " + str + "\n  Headers:");
            if (map != null) {
                for (String str3 : map.keySet()) {
                    cs.u("    " + str3 + ":");
                    Iterator<String> it = map.get(str3).iterator();
                    while (it.hasNext()) {
                        cs.u("      " + it.next());
                    }
                }
            }
            cs.u("  Body:");
            if (str2 != null) {
                for (int i2 = 0; i2 < Math.min(str2.length(), 100000); i2 += 1000) {
                    cs.u(str2.substring(i2, Math.min(str2.length(), i2 + 1000)));
                }
            } else {
                cs.u("    null");
            }
            cs.u("  Response Code:\n    " + i + "\n}");
        }
    }

    @Override // com.google.android.gms.internal.cd
    public cb b(bz bzVar) {
        return a(this.mContext, this.hC, bzVar);
    }
}
