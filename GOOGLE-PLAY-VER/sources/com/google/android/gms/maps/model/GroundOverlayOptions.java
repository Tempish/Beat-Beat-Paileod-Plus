package com.google.android.gms.maps.model;

import android.os.IBinder;
import android.os.Parcel;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;
import com.google.android.gms.internal.du;
import com.google.android.gms.maps.internal.r;

/* JADX INFO: loaded from: classes.dex */
public final class GroundOverlayOptions implements SafeParcelable {
    public static final GroundOverlayOptionsCreator CREATOR = new GroundOverlayOptionsCreator();
    public static final float NO_DIMENSION = -1.0f;
    private final int kZ;
    private float yA;
    private float yB;
    private float yC;
    private float yl;
    private float ys;
    private boolean yt;
    private BitmapDescriptor yv;
    private LatLng yw;
    private float yx;
    private float yy;
    private LatLngBounds yz;

    public GroundOverlayOptions() {
        this.yt = true;
        this.yA = 0.0f;
        this.yB = 0.5f;
        this.yC = 0.5f;
        this.kZ = 1;
    }

    GroundOverlayOptions(int versionCode, IBinder wrappedImage, LatLng location, float width, float height, LatLngBounds bounds, float bearing, float zIndex, boolean visible, float transparency, float anchorU, float anchorV) {
        this.yt = true;
        this.yA = 0.0f;
        this.yB = 0.5f;
        this.yC = 0.5f;
        this.kZ = versionCode;
        this.yv = new BitmapDescriptor(com.google.android.gms.dynamic.b.a.C(wrappedImage));
        this.yw = location;
        this.yx = width;
        this.yy = height;
        this.yz = bounds;
        this.yl = bearing;
        this.ys = zIndex;
        this.yt = visible;
        this.yA = transparency;
        this.yB = anchorU;
        this.yC = anchorV;
    }

    private GroundOverlayOptions a(LatLng latLng, float f, float f2) {
        this.yw = latLng;
        this.yx = f;
        this.yy = f2;
        return this;
    }

    public GroundOverlayOptions anchor(float u, float v) {
        this.yB = u;
        this.yC = v;
        return this;
    }

    public GroundOverlayOptions bearing(float bearing) {
        this.yl = ((bearing % 360.0f) + 360.0f) % 360.0f;
        return this;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    IBinder ej() {
        return this.yv.dP().asBinder();
    }

    public float getAnchorU() {
        return this.yB;
    }

    public float getAnchorV() {
        return this.yC;
    }

    public float getBearing() {
        return this.yl;
    }

    public LatLngBounds getBounds() {
        return this.yz;
    }

    public float getHeight() {
        return this.yy;
    }

    public BitmapDescriptor getImage() {
        return this.yv;
    }

    public LatLng getLocation() {
        return this.yw;
    }

    public float getTransparency() {
        return this.yA;
    }

    int getVersionCode() {
        return this.kZ;
    }

    public float getWidth() {
        return this.yx;
    }

    public float getZIndex() {
        return this.ys;
    }

    public GroundOverlayOptions image(BitmapDescriptor image) {
        this.yv = image;
        return this;
    }

    public boolean isVisible() {
        return this.yt;
    }

    public GroundOverlayOptions position(LatLng location, float width) {
        du.a(this.yz == null, "Position has already been set using positionFromBounds");
        du.b(location != null, "Location must be specified");
        du.b(width >= 0.0f, "Width must be non-negative");
        return a(location, width, -1.0f);
    }

    public GroundOverlayOptions position(LatLng location, float width, float height) {
        du.a(this.yz == null, "Position has already been set using positionFromBounds");
        du.b(location != null, "Location must be specified");
        du.b(width >= 0.0f, "Width must be non-negative");
        du.b(height >= 0.0f, "Height must be non-negative");
        return a(location, width, height);
    }

    public GroundOverlayOptions positionFromBounds(LatLngBounds bounds) {
        du.a(this.yw == null, "Position has already been set using position: " + this.yw);
        this.yz = bounds;
        return this;
    }

    public GroundOverlayOptions transparency(float transparency) {
        du.b(transparency >= 0.0f && transparency <= 1.0f, "Transparency must be in the range [0..1]");
        this.yA = transparency;
        return this;
    }

    public GroundOverlayOptions visible(boolean visible) {
        this.yt = visible;
        return this;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        if (r.eh()) {
            c.a(this, out, flags);
        } else {
            GroundOverlayOptionsCreator.a(this, out, flags);
        }
    }

    public GroundOverlayOptions zIndex(float zIndex) {
        this.ys = zIndex;
        return this;
    }
}
