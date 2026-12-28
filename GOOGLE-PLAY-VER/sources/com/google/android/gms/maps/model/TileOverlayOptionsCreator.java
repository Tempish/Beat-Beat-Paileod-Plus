package com.google.android.gms.maps.model;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class TileOverlayOptionsCreator implements Parcelable.Creator<TileOverlayOptions> {
    public static final int CONTENT_DESCRIPTION = 0;

    static void a(TileOverlayOptions tileOverlayOptions, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, tileOverlayOptions.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, tileOverlayOptions.em(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, tileOverlayOptions.isVisible());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, tileOverlayOptions.getZIndex());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, tileOverlayOptions.getFadeIn());
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // android.os.Parcelable.Creator
    public TileOverlayOptions createFromParcel(Parcel parcel) {
        boolean zC = false;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        IBinder iBinderN = null;
        float fJ = 0.0f;
        boolean zC2 = true;
        int iG = 0;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    iBinderN = com.google.android.gms.common.internal.safeparcel.a.n(parcel, iJ);
                    break;
                case 3:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 4:
                    fJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel, iJ);
                    break;
                case 5:
                    zC2 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new TileOverlayOptions(iG, iBinderN, zC, fJ, zC2);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // android.os.Parcelable.Creator
    public TileOverlayOptions[] newArray(int size) {
        return new TileOverlayOptions[size];
    }
}
