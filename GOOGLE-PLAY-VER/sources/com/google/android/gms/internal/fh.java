package com.google.android.gms.internal;

/* JADX INFO: loaded from: classes.dex */
public final class fh {
    public static String at(int i) {
        switch (i) {
            case 0:
                return "DAILY";
            case 1:
                return "WEEKLY";
            case 2:
                return "ALL_TIME";
            default:
                throw new IllegalArgumentException("Unknown time span " + i);
        }
    }
}
