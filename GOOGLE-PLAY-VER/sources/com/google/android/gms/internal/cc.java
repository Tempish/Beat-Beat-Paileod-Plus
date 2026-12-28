package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class cc implements Parcelable.Creator<cb> {
    static void a(cb cbVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, cbVar.versionCode);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, cbVar.gK, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, cbVar.hu, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, cbVar.fK, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 5, cbVar.errorCode);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, cbVar.fL, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, cbVar.hv);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, cbVar.hw);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, cbVar.hx);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 10, cbVar.hy, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 11, cbVar.fO);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 12, cbVar.orientation);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 13, cbVar.hz, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
    public cb createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        String strM = null;
        String strM2 = null;
        ArrayList<String> arrayListY = null;
        int iG2 = 0;
        ArrayList<String> arrayListY2 = null;
        long jH = 0;
        boolean zC = false;
        long jH2 = 0;
        ArrayList<String> arrayListY3 = null;
        long jH3 = 0;
        int iG3 = 0;
        String strM3 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 3:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 4:
                    arrayListY = com.google.android.gms.common.internal.safeparcel.a.y(parcel, iJ);
                    break;
                case 5:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 6:
                    arrayListY2 = com.google.android.gms.common.internal.safeparcel.a.y(parcel, iJ);
                    break;
                case 7:
                    jH = com.google.android.gms.common.internal.safeparcel.a.h(parcel, iJ);
                    break;
                case 8:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 9:
                    jH2 = com.google.android.gms.common.internal.safeparcel.a.h(parcel, iJ);
                    break;
                case 10:
                    arrayListY3 = com.google.android.gms.common.internal.safeparcel.a.y(parcel, iJ);
                    break;
                case 11:
                    jH3 = com.google.android.gms.common.internal.safeparcel.a.h(parcel, iJ);
                    break;
                case 12:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 13:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new cb(iG, strM, strM2, arrayListY, iG2, arrayListY2, jH, zC, jH2, arrayListY3, jH3, iG3, strM3);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: l, reason: merged with bridge method [inline-methods] */
    public cb[] newArray(int i) {
        return new cb[i];
    }
}
