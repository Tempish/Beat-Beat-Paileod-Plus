package com.google.android.gms.internal;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.DialogInterface;
import android.content.Intent;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class di implements DialogInterface.OnClickListener {
    private final Activity gr;
    private final Intent mIntent;
    private final int mv;

    public di(Activity activity, Intent intent, int i) {
        this.gr = activity;
        this.mIntent = intent;
        this.mv = i;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialog, int which) {
        try {
            if (this.mIntent != null) {
                this.gr.startActivityForResult(this.mIntent, this.mv);
            }
            dialog.dismiss();
        } catch (ActivityNotFoundException e) {
            Log.e("SettingsRedirect", "Can't redirect to app settings for Google Play services");
        }
    }
}
