package com.google.android.gms.maps.model;

import android.os.IBinder;
import android.os.Parcel;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;
import com.google.android.gms.maps.internal.r;

/* JADX INFO: loaded from: classes.dex */
public final class MarkerOptions implements SafeParcelable {
    public static final MarkerOptionsCreator CREATOR = new MarkerOptionsCreator();
    private final int kZ;
    private float mAlpha;
    private String oa;
    private float yB;
    private float yC;
    private LatLng yI;
    private String yJ;
    private BitmapDescriptor yK;
    private boolean yL;
    private boolean yM;
    private float yN;
    private float yO;
    private float yP;
    private boolean yt;

    public MarkerOptions() {
        this.yB = 0.5f;
        this.yC = 1.0f;
        this.yt = true;
        this.yM = false;
        this.yN = 0.0f;
        this.yO = 0.5f;
        this.yP = 0.0f;
        this.mAlpha = 1.0f;
        this.kZ = 1;
    }

    MarkerOptions(int versionCode, LatLng position, String title, String snippet, IBinder wrappedIcon, float anchorU, float anchorV, boolean draggable, boolean visible, boolean flat, float rotation, float infoWindowAnchorU, float infoWindowAnchorV, float alpha) {
        this.yB = 0.5f;
        this.yC = 1.0f;
        this.yt = true;
        this.yM = false;
        this.yN = 0.0f;
        this.yO = 0.5f;
        this.yP = 0.0f;
        this.mAlpha = 1.0f;
        this.kZ = versionCode;
        this.yI = position;
        this.oa = title;
        this.yJ = snippet;
        this.yK = wrappedIcon == null ? null : new BitmapDescriptor(com.google.android.gms.dynamic.b.a.C(wrappedIcon));
        this.yB = anchorU;
        this.yC = anchorV;
        this.yL = draggable;
        this.yt = visible;
        this.yM = flat;
        this.yN = rotation;
        this.yO = infoWindowAnchorU;
        this.yP = infoWindowAnchorV;
        this.mAlpha = alpha;
    }

    public MarkerOptions alpha(float alpha) {
        this.mAlpha = alpha;
        return this;
    }

    public MarkerOptions anchor(float u, float v) {
        this.yB = u;
        this.yC = v;
        return this;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public MarkerOptions draggable(boolean draggable) {
        this.yL = draggable;
        return this;
    }

    IBinder ek() {
        if (this.yK == null) {
            return null;
        }
        return this.yK.dP().asBinder();
    }

    public MarkerOptions flat(boolean flat) {
        this.yM = flat;
        return this;
    }

    public float getAlpha() {
        return this.mAlpha;
    }

    public float getAnchorU() {
        return this.yB;
    }

    public float getAnchorV() {
        return this.yC;
    }

    public BitmapDescriptor getIcon() {
        return this.yK;
    }

    public float getInfoWindowAnchorU() {
        return this.yO;
    }

    public float getInfoWindowAnchorV() {
        return this.yP;
    }

    public LatLng getPosition() {
        return this.yI;
    }

    public float getRotation() {
        return this.yN;
    }

    public String getSnippet() {
        return this.yJ;
    }

    public String getTitle() {
        return this.oa;
    }

    int getVersionCode() {
        return this.kZ;
    }

    public MarkerOptions icon(BitmapDescriptor icon) {
        this.yK = icon;
        return this;
    }

    public MarkerOptions infoWindowAnchor(float u, float v) {
        this.yO = u;
        this.yP = v;
        return this;
    }

    public boolean isDraggable() {
        return this.yL;
    }

    public boolean isFlat() {
        return this.yM;
    }

    public boolean isVisible() {
        return this.yt;
    }

    public MarkerOptions position(LatLng position) {
        this.yI = position;
        return this;
    }

    public MarkerOptions rotation(float rotation) {
        this.yN = rotation;
        return this;
    }

    public MarkerOptions snippet(String snippet) {
        this.yJ = snippet;
        return this;
    }

    public MarkerOptions title(String title) {
        this.oa = title;
        return this;
    }

    public MarkerOptions visible(boolean visible) {
        this.yt = visible;
        return this;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        if (r.eh()) {
            f.a(this, out, flags);
        } else {
            MarkerOptionsCreator.a(this, out, flags);
        }
    }
}
