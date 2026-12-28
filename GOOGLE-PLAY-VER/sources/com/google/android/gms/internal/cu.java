package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class cu implements Parcelable.Creator<ct> {
    static void a(ct ctVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, ctVar.versionCode);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, ctVar.iF, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 3, ctVar.iG);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 4, ctVar.iH);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, ctVar.iI);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
    public ct createFromParcel(Parcel parcel) {
        boolean zC = false;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        String strM = null;
        int iG = 0;
        int iG2 = 0;
        int iG3 = 0;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 3:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 4:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 5:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new ct(iG3, strM, iG2, iG, zC);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: o, reason: merged with bridge method [inline-methods] */
    public ct[] newArray(int i) {
        return new ct[i];
    }
}
