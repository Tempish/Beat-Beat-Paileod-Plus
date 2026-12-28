package com.google.android.gms.maps;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Parcel;
import android.util.AttributeSet;
import com.google.android.gms.R;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;
import com.google.android.gms.maps.internal.r;
import com.google.android.gms.maps.model.CameraPosition;

/* JADX INFO: loaded from: classes.dex */
public final class GoogleMapOptions implements SafeParcelable {
    public static final GoogleMapOptionsCreator CREATOR = new GoogleMapOptionsCreator();
    private final int kZ;
    private Boolean xF;
    private Boolean xG;
    private int xH;
    private CameraPosition xI;
    private Boolean xJ;
    private Boolean xK;
    private Boolean xL;
    private Boolean xM;
    private Boolean xN;
    private Boolean xO;

    public GoogleMapOptions() {
        this.xH = -1;
        this.kZ = 1;
    }

    GoogleMapOptions(int versionCode, byte zOrderOnTop, byte useViewLifecycleInFragment, int mapType, CameraPosition camera, byte zoomControlsEnabled, byte compassEnabled, byte scrollGesturesEnabled, byte zoomGesturesEnabled, byte tiltGesturesEnabled, byte rotateGesturesEnabled) {
        this.xH = -1;
        this.kZ = versionCode;
        this.xF = com.google.android.gms.maps.internal.a.a(zOrderOnTop);
        this.xG = com.google.android.gms.maps.internal.a.a(useViewLifecycleInFragment);
        this.xH = mapType;
        this.xI = camera;
        this.xJ = com.google.android.gms.maps.internal.a.a(zoomControlsEnabled);
        this.xK = com.google.android.gms.maps.internal.a.a(compassEnabled);
        this.xL = com.google.android.gms.maps.internal.a.a(scrollGesturesEnabled);
        this.xM = com.google.android.gms.maps.internal.a.a(zoomGesturesEnabled);
        this.xN = com.google.android.gms.maps.internal.a.a(tiltGesturesEnabled);
        this.xO = com.google.android.gms.maps.internal.a.a(rotateGesturesEnabled);
    }

    public static GoogleMapOptions createFromAttributes(Context context, AttributeSet attrs) {
        if (attrs == null) {
            return null;
        }
        TypedArray typedArrayObtainAttributes = context.getResources().obtainAttributes(attrs, R.styleable.MapAttrs);
        GoogleMapOptions googleMapOptions = new GoogleMapOptions();
        if (typedArrayObtainAttributes.hasValue(0)) {
            googleMapOptions.mapType(typedArrayObtainAttributes.getInt(0, -1));
        }
        if (typedArrayObtainAttributes.hasValue(13)) {
            googleMapOptions.zOrderOnTop(typedArrayObtainAttributes.getBoolean(13, false));
        }
        if (typedArrayObtainAttributes.hasValue(12)) {
            googleMapOptions.useViewLifecycleInFragment(typedArrayObtainAttributes.getBoolean(12, false));
        }
        if (typedArrayObtainAttributes.hasValue(6)) {
            googleMapOptions.compassEnabled(typedArrayObtainAttributes.getBoolean(6, true));
        }
        if (typedArrayObtainAttributes.hasValue(7)) {
            googleMapOptions.rotateGesturesEnabled(typedArrayObtainAttributes.getBoolean(7, true));
        }
        if (typedArrayObtainAttributes.hasValue(8)) {
            googleMapOptions.scrollGesturesEnabled(typedArrayObtainAttributes.getBoolean(8, true));
        }
        if (typedArrayObtainAttributes.hasValue(9)) {
            googleMapOptions.tiltGesturesEnabled(typedArrayObtainAttributes.getBoolean(9, true));
        }
        if (typedArrayObtainAttributes.hasValue(11)) {
            googleMapOptions.zoomGesturesEnabled(typedArrayObtainAttributes.getBoolean(11, true));
        }
        if (typedArrayObtainAttributes.hasValue(10)) {
            googleMapOptions.zoomControlsEnabled(typedArrayObtainAttributes.getBoolean(10, true));
        }
        googleMapOptions.camera(CameraPosition.createFromAttributes(context, attrs));
        typedArrayObtainAttributes.recycle();
        return googleMapOptions;
    }

    public GoogleMapOptions camera(CameraPosition camera) {
        this.xI = camera;
        return this;
    }

    public GoogleMapOptions compassEnabled(boolean enabled) {
        this.xK = Boolean.valueOf(enabled);
        return this;
    }

    byte dS() {
        return com.google.android.gms.maps.internal.a.c(this.xF);
    }

    byte dT() {
        return com.google.android.gms.maps.internal.a.c(this.xG);
    }

    byte dU() {
        return com.google.android.gms.maps.internal.a.c(this.xJ);
    }

    byte dV() {
        return com.google.android.gms.maps.internal.a.c(this.xK);
    }

    byte dW() {
        return com.google.android.gms.maps.internal.a.c(this.xL);
    }

    byte dX() {
        return com.google.android.gms.maps.internal.a.c(this.xM);
    }

    byte dY() {
        return com.google.android.gms.maps.internal.a.c(this.xN);
    }

    byte dZ() {
        return com.google.android.gms.maps.internal.a.c(this.xO);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public CameraPosition getCamera() {
        return this.xI;
    }

    public Boolean getCompassEnabled() {
        return this.xK;
    }

    public int getMapType() {
        return this.xH;
    }

    public Boolean getRotateGesturesEnabled() {
        return this.xO;
    }

    public Boolean getScrollGesturesEnabled() {
        return this.xL;
    }

    public Boolean getTiltGesturesEnabled() {
        return this.xN;
    }

    public Boolean getUseViewLifecycleInFragment() {
        return this.xG;
    }

    int getVersionCode() {
        return this.kZ;
    }

    public Boolean getZOrderOnTop() {
        return this.xF;
    }

    public Boolean getZoomControlsEnabled() {
        return this.xJ;
    }

    public Boolean getZoomGesturesEnabled() {
        return this.xM;
    }

    public GoogleMapOptions mapType(int mapType) {
        this.xH = mapType;
        return this;
    }

    public GoogleMapOptions rotateGesturesEnabled(boolean enabled) {
        this.xO = Boolean.valueOf(enabled);
        return this;
    }

    public GoogleMapOptions scrollGesturesEnabled(boolean enabled) {
        this.xL = Boolean.valueOf(enabled);
        return this;
    }

    public GoogleMapOptions tiltGesturesEnabled(boolean enabled) {
        this.xN = Boolean.valueOf(enabled);
        return this;
    }

    public GoogleMapOptions useViewLifecycleInFragment(boolean useViewLifecycleInFragment) {
        this.xG = Boolean.valueOf(useViewLifecycleInFragment);
        return this;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        if (r.eh()) {
            a.a(this, out, flags);
        } else {
            GoogleMapOptionsCreator.a(this, out, flags);
        }
    }

    public GoogleMapOptions zOrderOnTop(boolean zOrderOnTop) {
        this.xF = Boolean.valueOf(zOrderOnTop);
        return this;
    }

    public GoogleMapOptions zoomControlsEnabled(boolean enabled) {
        this.xJ = Boolean.valueOf(enabled);
        return this;
    }

    public GoogleMapOptions zoomGesturesEnabled(boolean enabled) {
        this.xM = Boolean.valueOf(enabled);
        return this;
    }
}
