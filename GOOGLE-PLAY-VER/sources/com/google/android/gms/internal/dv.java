package com.google.android.gms.internal;

import android.content.Context;
import android.os.IBinder;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class dv extends com.google.android.gms.dynamic.e<dr> {
    private static final dv nj = new dv();

    private dv() {
        super("com.google.android.gms.common.ui.SignInButtonCreatorImpl");
    }

    public static View d(Context context, int i, int i2) throws com.google.android.gms.dynamic.e.a {
        return nj.e(context, i, i2);
    }

    private View e(Context context, int i, int i2) throws com.google.android.gms.dynamic.e.a {
        try {
            return (View) com.google.android.gms.dynamic.c.b(t(context).a(com.google.android.gms.dynamic.c.h(context), i, i2));
        } catch (Exception e) {
            throw new com.google.android.gms.dynamic.e.a("Could not get button with size " + i + " and color " + i2, e);
        }
    }

    @Override // com.google.android.gms.dynamic.e
    /* JADX INFO: renamed from: y, reason: merged with bridge method [inline-methods] */
    public dr d(IBinder iBinder) {
        return dr.a.x(iBinder);
    }
}
