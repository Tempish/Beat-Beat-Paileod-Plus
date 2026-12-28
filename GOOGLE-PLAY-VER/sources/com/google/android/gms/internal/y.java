package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class y implements Parcelable.Creator<x> {
    static void a(x xVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, xVar.versionCode);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, xVar.eF, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 3, xVar.height);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 4, xVar.heightPixels);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, xVar.eG);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 6, xVar.width);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 7, xVar.widthPixels);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, (Parcelable[]) xVar.eH, i, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public x createFromParcel(Parcel parcel) {
        x[] xVarArr = null;
        int iG = 0;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG2 = 0;
        boolean zC = false;
        int iG3 = 0;
        int iG4 = 0;
        String strM = null;
        int iG5 = 0;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG5 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 3:
                    iG4 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 4:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 5:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 6:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 7:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 8:
                    xVarArr = (x[]) com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ, x.CREATOR);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new x(iG5, strM, iG4, iG3, zC, iG2, iG, xVarArr);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public x[] newArray(int i) {
        return new x[i];
    }
}
