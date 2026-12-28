package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class ef implements Parcelable.Creator<ee.a> {
    static void a(ee.a aVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, aVar.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 2, aVar.bO());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, aVar.bU());
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 4, aVar.bP());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, aVar.bV());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, aVar.bW(), false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 7, aVar.bX());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, aVar.bZ(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, (Parcelable) aVar.cb(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: E, reason: merged with bridge method [inline-methods] */
    public ee.a[] newArray(int i) {
        return new ee.a[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: p, reason: merged with bridge method [inline-methods] */
    public ee.a createFromParcel(Parcel parcel) {
        dz dzVar = null;
        int iG = 0;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        String strM = null;
        String strM2 = null;
        boolean zC = false;
        int iG2 = 0;
        boolean zC2 = false;
        int iG3 = 0;
        int iG4 = 0;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG4 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 3:
                    zC2 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 4:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 5:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 6:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 7:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 8:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 9:
                    dzVar = (dz) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, dz.CREATOR);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new ee.a(iG4, iG3, zC2, iG2, zC, strM2, iG, strM, dzVar);
    }
}
