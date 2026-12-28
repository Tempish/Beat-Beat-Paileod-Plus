package com.google.android.gms.maps.model;

import android.os.Parcel;
import android.support.v4.view.ViewCompat;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;
import com.google.android.gms.maps.internal.r;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class PolylineOptions implements SafeParcelable {
    public static final PolylineOptionsCreator CREATOR = new PolylineOptionsCreator();
    private final int kZ;
    private int kn;
    private final List<LatLng> yR;
    private boolean yT;
    private float ys;
    private boolean yt;
    private float yx;

    public PolylineOptions() {
        this.yx = 10.0f;
        this.kn = ViewCompat.MEASURED_STATE_MASK;
        this.ys = 0.0f;
        this.yt = true;
        this.yT = false;
        this.kZ = 1;
        this.yR = new ArrayList();
    }

    PolylineOptions(int versionCode, List points, float width, int color, float zIndex, boolean visible, boolean geodesic) {
        this.yx = 10.0f;
        this.kn = ViewCompat.MEASURED_STATE_MASK;
        this.ys = 0.0f;
        this.yt = true;
        this.yT = false;
        this.kZ = versionCode;
        this.yR = points;
        this.yx = width;
        this.kn = color;
        this.ys = zIndex;
        this.yt = visible;
        this.yT = geodesic;
    }

    public PolylineOptions add(LatLng point) {
        this.yR.add(point);
        return this;
    }

    public PolylineOptions add(LatLng... points) {
        this.yR.addAll(Arrays.asList(points));
        return this;
    }

    public PolylineOptions addAll(Iterable<LatLng> points) {
        Iterator<LatLng> it = points.iterator();
        while (it.hasNext()) {
            this.yR.add(it.next());
        }
        return this;
    }

    public PolylineOptions color(int color) {
        this.kn = color;
        return this;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public PolylineOptions geodesic(boolean geodesic) {
        this.yT = geodesic;
        return this;
    }

    public int getColor() {
        return this.kn;
    }

    public List<LatLng> getPoints() {
        return this.yR;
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

    public boolean isGeodesic() {
        return this.yT;
    }

    public boolean isVisible() {
        return this.yt;
    }

    public PolylineOptions visible(boolean visible) {
        this.yt = visible;
        return this;
    }

    public PolylineOptions width(float width) {
        this.yx = width;
        return this;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        if (r.eh()) {
            h.a(this, out, flags);
        } else {
            PolylineOptionsCreator.a(this, out, flags);
        }
    }

    public PolylineOptions zIndex(float zIndex) {
        this.ys = zIndex;
        return this;
    }
}
