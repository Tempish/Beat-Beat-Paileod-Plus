package com.google.android.gms.plus;

import android.app.PendingIntent;
import android.content.Context;
import android.os.IBinder;
import android.os.RemoteException;
import android.support.v4.widget.ExploreByTouchHelper;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import com.google.android.gms.internal.du;
import com.google.android.gms.internal.go;
import com.google.android.gms.internal.gr;

/* JADX INFO: loaded from: classes.dex */
public final class PlusOneButtonWithPopup extends ViewGroup {
    private String iD;
    private String jD;
    private int mSize;
    private View zo;
    private int zp;
    private View.OnClickListener zu;

    public PlusOneButtonWithPopup(Context context) {
        this(context, null);
    }

    public PlusOneButtonWithPopup(Context context, AttributeSet attrs) {
        super(context, attrs);
        this.mSize = PlusOneButton.getSize(context, attrs);
        this.zp = PlusOneButton.getAnnotation(context, attrs);
        this.zo = new PlusOneDummyView(context, this.mSize);
        addView(this.zo);
    }

    private int c(int i, int i2) {
        int mode = View.MeasureSpec.getMode(i);
        switch (mode) {
            case ExploreByTouchHelper.INVALID_ID /* -2147483648 */:
            case 1073741824:
                return View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(i) - i2, mode);
            default:
                return i;
        }
    }

    private void eq() {
        if (this.zo != null) {
            removeView(this.zo);
        }
        this.zo = gr.a(getContext(), this.mSize, this.zp, this.iD, this.jD);
        if (this.zu != null) {
            setOnClickListener(this.zu);
        }
        addView(this.zo);
    }

    private go er() throws RemoteException {
        go goVarAt = go.a.at((IBinder) this.zo.getTag());
        if (goVarAt != null) {
            return goVarAt;
        }
        if (Log.isLoggable("PlusOneButtonWithPopup", 5)) {
            Log.w("PlusOneButtonWithPopup", "Failed to get PlusOneDelegate");
        }
        throw new RemoteException();
    }

    public void cancelClick() {
        if (this.zo != null) {
            try {
                er().cancelClick();
            } catch (RemoteException e) {
            }
        }
    }

    public PendingIntent getResolution() {
        if (this.zo != null) {
            try {
                return er().getResolution();
            } catch (RemoteException e) {
            }
        }
        return null;
    }

    public void initialize(String url, String accountName) {
        du.c(url, "Url must not be null");
        this.iD = url;
        this.jD = accountName;
        eq();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
        this.zo.layout(getPaddingLeft(), getPaddingTop(), (right - left) - getPaddingRight(), (bottom - top) - getPaddingBottom());
    }

    @Override // android.view.View
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int paddingLeft = getPaddingLeft() + getPaddingRight();
        int paddingTop = getPaddingTop() + getPaddingBottom();
        this.zo.measure(c(widthMeasureSpec, paddingLeft), c(heightMeasureSpec, paddingTop));
        setMeasuredDimension(paddingLeft + this.zo.getMeasuredWidth(), paddingTop + this.zo.getMeasuredHeight());
    }

    public void reinitialize() {
        if (this.zo != null) {
            try {
                er().reinitialize();
            } catch (RemoteException e) {
            }
        }
    }

    public void setAnnotation(int annotation) {
        this.zp = annotation;
        eq();
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener onClickListener) {
        this.zu = onClickListener;
        this.zo.setOnClickListener(onClickListener);
    }

    public void setSize(int size) {
        this.mSize = size;
        eq();
    }
}
