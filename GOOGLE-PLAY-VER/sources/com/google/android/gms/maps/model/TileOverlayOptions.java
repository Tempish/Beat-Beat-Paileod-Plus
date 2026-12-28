package com.google.android.gms.maps.model;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;
import com.google.android.gms.maps.internal.r;

/* JADX INFO: loaded from: classes.dex */
public final class TileOverlayOptions implements SafeParcelable {
    public static final TileOverlayOptionsCreator CREATOR = new TileOverlayOptionsCreator();
    private final int kZ;
    private com.google.android.gms.maps.model.internal.g yW;
    private TileProvider yX;
    private boolean yY;
    private float ys;
    private boolean yt;

    public TileOverlayOptions() {
        this.yt = true;
        this.yY = true;
        this.kZ = 1;
    }

    TileOverlayOptions(int versionCode, IBinder delegate, boolean visible, float zIndex, boolean fadeIn) {
        this.yt = true;
        this.yY = true;
        this.kZ = versionCode;
        this.yW = com.google.android.gms.maps.model.internal.g.a.an(delegate);
        this.yX = this.yW == null ? null : new TileProvider() { // from class: com.google.android.gms.maps.model.TileOverlayOptions.1
            private final com.google.android.gms.maps.model.internal.g yZ;

            {
                this.yZ = TileOverlayOptions.this.yW;
            }

            @Override // com.google.android.gms.maps.model.TileProvider
            public Tile getTile(int x, int y, int zoom) {
                try {
                    return this.yZ.getTile(x, y, zoom);
                } catch (RemoteException e) {
                    return null;
                }
            }
        };
        this.yt = visible;
        this.ys = zIndex;
        this.yY = fadeIn;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    IBinder em() {
        return this.yW.asBinder();
    }

    public TileOverlayOptions fadeIn(boolean fadeIn) {
        this.yY = fadeIn;
        return this;
    }

    public boolean getFadeIn() {
        return this.yY;
    }

    public TileProvider getTileProvider() {
        return this.yX;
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

    public TileOverlayOptions tileProvider(final TileProvider tileProvider) {
        this.yX = tileProvider;
        this.yW = this.yX == null ? null : new com.google.android.gms.maps.model.internal.g.a() { // from class: com.google.android.gms.maps.model.TileOverlayOptions.2
            @Override // com.google.android.gms.maps.model.internal.g
            public Tile getTile(int x, int y, int zoom) {
                return tileProvider.getTile(x, y, zoom);
            }
        };
        return this;
    }

    public TileOverlayOptions visible(boolean visible) {
        this.yt = visible;
        return this;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        if (r.eh()) {
            j.a(this, out, flags);
        } else {
            TileOverlayOptionsCreator.a(this, out, flags);
        }
    }

    public TileOverlayOptions zIndex(float zIndex) {
        this.ys = zIndex;
        return this;
    }
}
