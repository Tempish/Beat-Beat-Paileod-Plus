package com.google.android.gms.internal;

import com.google.android.gms.common.internal.safeparcel.SafeParcelable;

/* JADX INFO: loaded from: classes.dex */
public abstract class dj implements SafeParcelable {
    private static final Object mw = new Object();
    private static ClassLoader mx = null;
    private static Integer my = null;
    private boolean mz = false;

    protected static boolean D(String str) {
        ClassLoader classLoaderBx = bx();
        if (classLoaderBx == null) {
            return true;
        }
        try {
            return a(classLoaderBx.loadClass(str));
        } catch (Exception e) {
            return false;
        }
    }

    private static boolean a(Class<?> cls) {
        try {
            return SafeParcelable.NULL.equals(cls.getField("NULL").get(null));
        } catch (IllegalAccessException e) {
            return false;
        } catch (NoSuchFieldException e2) {
            return false;
        }
    }

    protected static ClassLoader bx() {
        ClassLoader classLoader;
        synchronized (mw) {
            classLoader = mx;
        }
        return classLoader;
    }

    protected static Integer by() {
        Integer num;
        synchronized (mw) {
            num = my;
        }
        return num;
    }

    protected boolean bz() {
        return this.mz;
    }
}
