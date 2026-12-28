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
public final class PolygonOptions implements SafeParcelable {
    public static final PolygonOptionsCreator CREATOR = new PolygonOptionsCreator();
    private final int kZ;
    private final List<LatLng> yR;
    private final List<List<LatLng>> yS;
    private boolean yT;
    private float yp;
    private int yq;
    private int yr;
    private float ys;
    private boolean yt;

    public PolygonOptions() {
        this.yp = 10.0f;
        this.yq = ViewCompat.MEASURED_STATE_MASK;
        this.yr = 0;
        this.ys = 0.0f;
        this.yt = true;
        this.yT = false;
        this.kZ = 1;
        this.yR = new ArrayList();
        this.yS = new ArrayList();
    }

    PolygonOptions(int versionCode, List<LatLng> points, List holes, float strokeWidth, int strokeColor, int fillColor, float zIndex, boolean visible, boolean geodesic) {
        this.yp = 10.0f;
        this.yq = ViewCompat.MEASURED_STATE_MASK;
        this.yr = 0;
        this.ys = 0.0f;
        this.yt = true;
        this.yT = false;
        this.kZ = versionCode;
        this.yR = points;
        this.yS = holes;
        this.yp = strokeWidth;
        this.yq = strokeColor;
        this.yr = fillColor;
        this.ys = zIndex;
        this.yt = visible;
        this.yT = geodesic;
    }

    public PolygonOptions add(LatLng point) {
        this.yR.add(point);
        return this;
    }

    public PolygonOptions add(LatLng... points) {
        this.yR.addAll(Arrays.asList(points));
        return this;
    }

    public PolygonOptions addAll(Iterable<LatLng> points) {
        Iterator<LatLng> it = points.iterator();
        while (it.hasNext()) {
            this.yR.add(it.next());
        }
        return this;
    }

    public PolygonOptions addHole(Iterable<LatLng> points) {
        ArrayList arrayList = new ArrayList();
        Iterator<LatLng> it = points.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next());
        }
        this.yS.add(arrayList);
        return this;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    List el() {
        return this.yS;
    }

    public PolygonOptions fillColor(int color) {
        this.yr = color;
        return this;
    }

    public PolygonOptions geodesic(boolean geodesic) {
        this.yT = geodesic;
        return this;
    }

    public int getFillColor() {
        return this.yr;
    }

    public List<List<LatLng>> getHoles() {
        return this.yS;
    }

    public List<LatLng> getPoints() {
        return this.yR;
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

    public boolean isGeodesic() {
        return this.yT;
    }

    public boolean isVisible() {
        return this.yt;
    }

    public PolygonOptions strokeColor(int color) {
        this.yq = color;
        return this;
    }

    public PolygonOptions strokeWidth(float width) {
        this.yp = width;
        return this;
    }

    public PolygonOptions visible(boolean visible) {
        this.yt = visible;
        return this;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        if (r.eh()) {
            g.a(this, out, flags);
        } else {
            PolygonOptionsCreator.a(this, out, flags);
        }
    }

    public PolygonOptions zIndex(float zIndex) {
        this.ys = zIndex;
        return this;
    }
}
