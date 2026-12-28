package com.google.android.gms.maps.model;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class GroundOverlayOptionsCreator implements Parcelable.Creator<GroundOverlayOptions> {
    public static final int CONTENT_DESCRIPTION = 0;

    static void a(GroundOverlayOptions groundOverlayOptions, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, groundOverlayOptions.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, groundOverlayOptions.ej(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, (Parcelable) groundOverlayOptions.getLocation(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, groundOverlayOptions.getWidth());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, groundOverlayOptions.getHeight());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, (Parcelable) groundOverlayOptions.getBounds(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, groundOverlayOptions.getBearing());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, groundOverlayOptions.getZIndex());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, groundOverlayOptions.isVisible());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 10, groundOverlayOptions.getTransparency());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 11, groundOverlayOptions.getAnchorU());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 12, groundOverlayOptions.getAnchorV());
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // android.os.Parcelable.Creator
    public GroundOverlayOptions createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        IBinder iBinderN = null;
        LatLng latLng = null;
        float fJ = 0.0f;
        float fJ2 = 0.0f;
        LatLngBounds latLngBounds = null;
        float fJ3 = 0.0f;
        float fJ4 = 0.0f;
        boolean zC = false;
        float fJ5 = 0.0f;
        float fJ6 = 0.0f;
        float fJ7 = 0.0f;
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
                    latLng = (LatLng) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, LatLng.CREATOR);
                    break;
                case 4:
                    fJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel, iJ);
                    break;
                case 5:
                    fJ2 = com.google.android.gms.common.internal.safeparcel.a.j(parcel, iJ);
                    break;
                case 6:
                    latLngBounds = (LatLngBounds) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, LatLngBounds.CREATOR);
                    break;
                case 7:
                    fJ3 = com.google.android.gms.common.internal.safeparcel.a.j(parcel, iJ);
                    break;
                case 8:
                    fJ4 = com.google.android.gms.common.internal.safeparcel.a.j(parcel, iJ);
                    break;
                case 9:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 10:
                    fJ5 = com.google.android.gms.common.internal.safeparcel.a.j(parcel, iJ);
                    break;
                case 11:
                    fJ6 = com.google.android.gms.common.internal.safeparcel.a.j(parcel, iJ);
                    break;
                case 12:
                    fJ7 = com.google.android.gms.common.internal.safeparcel.a.j(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new GroundOverlayOptions(iG, iBinderN, latLng, fJ, fJ2, latLngBounds, fJ3, fJ4, zC, fJ5, fJ6, fJ7);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // android.os.Parcelable.Creator
    public GroundOverlayOptions[] newArray(int size) {
        return new GroundOverlayOptions[size];
    }
}
