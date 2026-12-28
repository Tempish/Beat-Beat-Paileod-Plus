package com.google.android.gms.internal;

import android.R;
import android.app.Activity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageButton;

/* JADX INFO: loaded from: classes.dex */
public final class bp extends FrameLayout implements View.OnClickListener {
    private final ImageButton gY;
    private final Activity gr;

    public bp(Activity activity, int i) {
        super(activity);
        this.gr = activity;
        setOnClickListener(this);
        this.gY = new ImageButton(activity);
        this.gY.setImageResource(R.drawable.btn_dialog);
        this.gY.setBackgroundColor(0);
        this.gY.setOnClickListener(this);
        this.gY.setPadding(0, 0, 0, 0);
        int iA = cr.a(activity, i);
        addView(this.gY, new FrameLayout.LayoutParams(iA, iA, 17));
    }

    public void g(boolean z) {
        this.gY.setVisibility(z ? 4 : 0);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.gr.finish();
    }
}
