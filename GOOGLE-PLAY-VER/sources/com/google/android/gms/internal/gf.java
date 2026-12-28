package com.google.android.gms.internal;

import java.util.concurrent.BlockingQueue;

/* JADX INFO: loaded from: classes.dex */
public class gf {
    private static int xe = 10000;
    private static int xf = 1000;
    private final BlockingQueue<a> xg;

    private class a {
        public final String mTag;
        public final String xh;

        public a(String str, String str2, String str3) {
            this.xh = str;
            this.mTag = str2 + "." + str3;
        }
    }

    public void b(String str, String str2, String str3) {
        this.xg.offer(new a(str, str2, str3));
    }
}
