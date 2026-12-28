package com.google.android.gms.internal;

import android.net.Uri;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.maps.model.LatLng;
import com.google.android.gms.maps.model.LatLngBounds;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class gc implements Parcelable.Creator<gb> {
    static void a(gb gbVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 1, gbVar.getId(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, gbVar.dM(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, (Parcelable) gbVar.dN(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, (Parcelable) gbVar.dF(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, gbVar.dG());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, (Parcelable) gbVar.dH(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, gbVar.dO(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, (Parcelable) gbVar.dI(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, gbVar.dJ());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 10, gbVar.getRating());
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 11, gbVar.dK());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 12, gbVar.dL());
        com.google.android.gms.common.internal.safeparcel.b.b(parcel, 13, gbVar.dE(), false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1000, gbVar.kZ);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aL, reason: merged with bridge method [inline-methods] */
    public gb[] newArray(int i) {
        return new gb[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: af, reason: merged with bridge method [inline-methods] */
    public gb createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        String strM = null;
        ArrayList arrayListC = null;
        Bundle bundleO = null;
        gd gdVar = null;
        LatLng latLng = null;
        float fJ = 0.0f;
        LatLngBounds latLngBounds = null;
        String strM2 = null;
        Uri uri = null;
        boolean zC = false;
        float fJ2 = 0.0f;
        int iG2 = 0;
        long jH = 0;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 2:
                    bundleO = com.google.android.gms.common.internal.safeparcel.a.o(parcel, iJ);
                    break;
                case 3:
                    gdVar = (gd) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gd.CREATOR);
                    break;
                case 4:
                    latLng = (LatLng) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, LatLng.CREATOR);
                    break;
                case 5:
                    fJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel, iJ);
                    break;
                case 6:
                    latLngBounds = (LatLngBounds) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, LatLngBounds.CREATOR);
                    break;
                case 7:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 8:
                    uri = (Uri) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, Uri.CREATOR);
                    break;
                case 9:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 10:
                    fJ2 = com.google.android.gms.common.internal.safeparcel.a.j(parcel, iJ);
                    break;
                case 11:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 12:
                    jH = com.google.android.gms.common.internal.safeparcel.a.h(parcel, iJ);
                    break;
                case 13:
                    arrayListC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ, fw.CREATOR);
                    break;
                case 1000:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new gb(iG, strM, arrayListC, bundleO, gdVar, latLng, fJ, latLngBounds, strM2, uri, zC, fJ2, iG2, jH);
    }
}
