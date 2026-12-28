package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class fo implements Parcelable.Creator<fn> {
    static void a(fn fnVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 1, fnVar.getRequestId(), false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1000, fnVar.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, fnVar.getExpirationTime());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, fnVar.ds());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, fnVar.getLatitude());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, fnVar.getLongitude());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, fnVar.dt());
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 7, fnVar.du());
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 8, fnVar.getNotificationResponsiveness());
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 9, fnVar.dv());
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aG, reason: merged with bridge method [inline-methods] */
    public fn[] newArray(int i) {
        return new fn[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aa, reason: merged with bridge method [inline-methods] */
    public fn createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        String strM = null;
        int iG2 = 0;
        short sF = 0;
        double dK = 0.0d;
        double dK2 = 0.0d;
        float fJ = 0.0f;
        long jH = 0;
        int iG3 = 0;
        int iG4 = -1;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 2:
                    jH = com.google.android.gms.common.internal.safeparcel.a.h(parcel, iJ);
                    break;
                case 3:
                    sF = com.google.android.gms.common.internal.safeparcel.a.f(parcel, iJ);
                    break;
                case 4:
                    dK = com.google.android.gms.common.internal.safeparcel.a.k(parcel, iJ);
                    break;
                case 5:
                    dK2 = com.google.android.gms.common.internal.safeparcel.a.k(parcel, iJ);
                    break;
                case 6:
                    fJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel, iJ);
                    break;
                case 7:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 8:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 9:
                    iG4 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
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
        return new fn(iG, strM, iG2, sF, dK, dK2, fJ, jH, iG3, iG4);
    }
}
