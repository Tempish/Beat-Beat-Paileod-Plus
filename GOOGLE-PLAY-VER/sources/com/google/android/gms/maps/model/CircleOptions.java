package com.google.android.gms.maps.model;

import android.os.Parcel;
import android.support.v4.view.ViewCompat;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;
import com.google.android.gms.maps.internal.r;

/* JADX INFO: loaded from: classes.dex */
public final class CircleOptions implements SafeParcelable {
    public static final CircleOptionsCreator CREATOR = new CircleOptionsCreator();
    private final int kZ;
    private LatLng yn;
    private double yo;
    private float yp;
    private int yq;
    private int yr;
    private float ys;
    private boolean yt;

    public CircleOptions() {
        this.yn = null;
        this.yo = 0.0d;
        this.yp = 10.0f;
        this.yq = ViewCompat.MEASURED_STATE_MASK;
        this.yr = 0;
        this.ys = 0.0f;
        this.yt = true;
        this.kZ = 1;
    }

    CircleOptions(int versionCode, LatLng center, double radius, float strokeWidth, int strokeColor, int fillColor, float zIndex, boolean visible) {
        this.yn = null;
        this.yo = 0.0d;
        this.yp = 10.0f;
        this.yq = ViewCompat.MEASURED_STATE_MASK;
        this.yr = 0;
        this.ys = 0.0f;
        this.yt = true;
        this.kZ = versionCode;
        this.yn = center;
        this.yo = radius;
        this.yp = strokeWidth;
        this.yq = strokeColor;
        this.yr = fillColor;
        this.ys = zIndex;
        this.yt = visible;
    }

    public CircleOptions center(LatLng center) {
        this.yn = center;
        return this;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public CircleOptions fillColor(int color) {
        this.yr = color;
        return this;
    }

    public LatLng getCenter() {
        return this.yn;
    }

    public int getFillColor() {
        return this.yr;
    }

    public double getRadius() {
        return this.yo;
    }

    public int getStrokeColor() {
        return this.yq;
    }

    public float getStrokeWidth() {
        return this.yp;
    }

    int getVersionCode() {
        return this.kZ;
    }

    public float getZIndex() {
        return this.ys;
    }

    public boolean isVisible() {
        return this.yt;
    }

    public CircleOptions radius(double radius) {
        this.yo = radius;
        return this;
    }

    public CircleOptions strokeColor(int color) {
        this.yq = color;
        return this;
    }

    public CircleOptions strokeWidth(float width) {
        this.yp = width;
        return this;
    }

    public CircleOptions visible(boolean visible) {
        this.yt = visible;
        return this;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        if (r.eh()) {
            b.a(this, out, flags);
        } else {
            CircleOptionsCreator.a(this, out, flags);
        }
    }

    public CircleOptions zIndex(float zIndex) {
        this.ys = zIndex;
        return this;
    }
}
