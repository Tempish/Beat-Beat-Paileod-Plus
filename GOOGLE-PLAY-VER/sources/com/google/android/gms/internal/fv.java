package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.location.LocationRequest;

/* JADX INFO: loaded from: classes.dex */
public class fv implements Parcelable.Creator<fu> {
    static void a(fu fuVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 1, (Parcelable) fuVar.dA(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1000, fuVar.kZ);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, (Parcelable) fuVar.dB(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aI, reason: merged with bridge method [inline-methods] */
    public fu[] newArray(int i) {
        return new fu[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ac, reason: merged with bridge method [inline-methods] */
    public fu createFromParcel(Parcel parcel) {
        fs fsVar;
        LocationRequest locationRequest;
        int iG;
        fs fsVar2 = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int i = 0;
        LocationRequest locationRequest2 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    LocationRequest locationRequest3 = (LocationRequest) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, LocationRequest.CREATOR);
                    iG = i;
                    fsVar = fsVar2;
                    locationRequest = locationRequest3;
                    break;
                case 2:
                    fsVar = (fs) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, fs.CREATOR);
                    locationRequest = locationRequest2;
                    iG = i;
                    break;
                case 1000:
                    fs fsVar3 = fsVar2;
                    locationRequest = locationRequest2;
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    fsVar = fsVar3;
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    fsVar = fsVar2;
                    locationRequest = locationRequest2;
                    iG = i;
                    break;
            }
            i = iG;
            locationRequest2 = locationRequest;
            fsVar2 = fsVar;
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new fu(i, locationRequest2, fsVar2);
    }
}
