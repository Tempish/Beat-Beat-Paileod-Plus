package com.google.android.gms.common;

import android.content.Context;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import com.google.android.gms.dynamic.e;
import com.google.android.gms.internal.du;
import com.google.android.gms.internal.dv;
import com.google.android.gms.internal.dw;

/* JADX INFO: loaded from: classes.dex */
public final class SignInButton extends FrameLayout implements View.OnClickListener {
    public static final int COLOR_DARK = 0;
    public static final int COLOR_LIGHT = 1;
    public static final int SIZE_ICON_ONLY = 2;
    public static final int SIZE_STANDARD = 0;
    public static final int SIZE_WIDE = 1;
    private int kn;
    private View ko;
    private View.OnClickListener kp;
    private int mSize;

    public SignInButton(Context context) {
        this(context, null);
    }

    public SignInButton(Context context, AttributeSet attrs) {
        this(context, attrs, 0);
    }

    public SignInButton(Context context, AttributeSet attrs, int defStyle) {
        super(context, attrs, defStyle);
        this.kp = null;
        setStyle(0, 0);
    }

    private static Button c(Context context, int i, int i2) {
        dw dwVar = new dw(context);
        dwVar.a(context.getResources(), i, i2);
        return dwVar;
    }

    private void p(Context context) {
        if (this.ko != null) {
            removeView(this.ko);
        }
        try {
            this.ko = dv.d(context, this.mSize, this.kn);
        } catch (e.a e) {
            Log.w("SignInButton", "Sign in button not found, using placeholder instead");
            this.ko = c(context, this.mSize, this.kn);
        }
        addView(this.ko);
        this.ko.setEnabled(isEnabled());
        this.ko.setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (this.kp == null || view != this.ko) {
            return;
        }
        this.kp.onClick(this);
    }

    public void setColorScheme(int colorScheme) {
        setStyle(this.mSize, colorScheme);
    }

    @Override // android.view.View
    public void setEnabled(boolean enabled) {
        super.setEnabled(enabled);
        this.ko.setEnabled(enabled);
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener listener) {
        this.kp = listener;
        if (this.ko != null) {
            this.ko.setOnClickListener(this);
        }
    }

    public void setSize(int buttonSize) {
        setStyle(buttonSize, this.kn);
    }

    public void setStyle(int buttonSize, int colorScheme) {
        du.a(buttonSize >= 0 && buttonSize < 3, "Unknown button size " + buttonSize);
        du.a(colorScheme >= 0 && colorScheme < 2, "Unknown color scheme " + colorScheme);
        this.mSize = buttonSize;
        this.kn = colorScheme;
        p(getContext());
    }
}
