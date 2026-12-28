package com.google.android.gms.internal;

import java.util.Arrays;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class ch {
    private String hM;
    private String hN;
    private String hO;
    private List<String> hP;
    private List<String> hQ;
    private List<String> hU;
    private long hR = -1;
    private boolean hS = false;
    private final long hT = -1;
    private long hV = -1;
    private int mOrientation = -1;

    private static long a(Map<String, List<String>> map, String str) {
        List<String> list = map.get(str);
        if (list != null && !list.isEmpty()) {
            String str2 = list.get(0);
            try {
                return (long) (Float.parseFloat(str2) * 1000.0f);
            } catch (NumberFormatException e) {
                cs.v("Could not parse float from " + str + " header: " + str2);
            }
        }
        return -1L;
    }

    private static List<String> b(Map<String, List<String>> map, String str) {
        String str2;
        List<String> list = map.get(str);
        if (list == null || list.isEmpty() || (str2 = list.get(0)) == null) {
            return null;
        }
        return Arrays.asList(str2.trim().split("\\s+"));
    }

    private void e(Map<String, List<String>> map) {
        List<String> list = map.get("X-Afma-Ad-Size");
        if (list == null || list.isEmpty()) {
            return;
        }
        this.hM = list.get(0);
    }

    private void f(Map<String, List<String>> map) {
        List<String> listB = b(map, "X-Afma-Click-Tracking-Urls");
        if (listB != null) {
            this.hP = listB;
        }
    }

    private void g(Map<String, List<String>> map) {
        List<String> listB = b(map, "X-Afma-Tracking-Urls");
        if (listB != null) {
            this.hQ = listB;
        }
    }

    private void h(Map<String, List<String>> map) {
        long jA = a(map, "X-Afma-Interstitial-Timeout");
        if (jA != -1) {
            this.hR = jA;
        }
    }

    private void i(Map<String, List<String>> map) {
        List<String> list = map.get("X-Afma-Mediation");
        if (list == null || list.isEmpty()) {
            return;
        }
        this.hS = Boolean.valueOf(list.get(0)).booleanValue();
    }

    private void j(Map<String, List<String>> map) {
        List<String> listB = b(map, "X-Afma-Manual-Tracking-Urls");
        if (listB != null) {
            this.hU = listB;
        }
    }

    private void k(Map<String, List<String>> map) {
        long jA = a(map, "X-Afma-Refresh-Rate");
        if (jA != -1) {
            this.hV = jA;
        }
    }

    private void l(Map<String, List<String>> map) {
        List<String> list = map.get("X-Afma-Orientation");
        if (list == null || list.isEmpty()) {
            return;
        }
        String str = list.get(0);
        if ("portrait".equalsIgnoreCase(str)) {
            this.mOrientation = cn.au();
        } else if ("landscape".equalsIgnoreCase(str)) {
            this.mOrientation = cn.at();
        }
    }

    public void a(String str, Map<String, List<String>> map, String str2) {
        this.hN = str;
        this.hO = str2;
        d(map);
    }

    public cb aq() {
        return new cb(this.hN, this.hO, this.hP, this.hQ, this.hR, this.hS, -1L, this.hU, this.hV, this.mOrientation, this.hM);
    }

    public void d(Map<String, List<String>> map) {
        e(map);
        f(map);
        g(map);
        h(map);
        i(map);
        j(map);
        k(map);
        l(map);
    }
}
