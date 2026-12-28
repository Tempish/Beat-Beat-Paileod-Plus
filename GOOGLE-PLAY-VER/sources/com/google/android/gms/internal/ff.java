package com.google.android.gms.internal;

/* JADX INFO: loaded from: classes.dex */
public final class ff {
    public static String at(int i) {
        switch (i) {
            case 0:
                return "PUBLIC";
            case 1:
                return "SOCIAL";
            default:
                throw new IllegalArgumentException("Unknown leaderboard collection: " + i);
        }
    }
}
