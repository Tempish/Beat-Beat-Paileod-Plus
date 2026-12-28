package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class gu implements Parcelable.Creator<gs> {
    static void a(gs gsVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 1, gsVar.getAccountName(), false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1000, gsVar.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, gsVar.ew(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, gsVar.ex(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, gsVar.ey(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, gsVar.ez(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, gsVar.eA(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, gsVar.eB(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, gsVar.eC(), false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aQ, reason: merged with bridge method [inline-methods] */
    public gs[] newArray(int i) {
        return new gs[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ai, reason: merged with bridge method [inline-methods] */
    public gs createFromParcel(Parcel parcel) {
        String strM = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        String strM2 = null;
        String strM3 = null;
        String strM4 = null;
        String[] strArrX = null;
        String[] strArrX2 = null;
        String[] strArrX3 = null;
        String strM5 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    strM5 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 2:
                    strArrX3 = com.google.android.gms.common.internal.safeparcel.a.x(parcel, iJ);
                    break;
                case 3:
                    strArrX2 = com.google.android.gms.common.internal.safeparcel.a.x(parcel, iJ);
                    break;
                case 4:
                    strArrX = com.google.android.gms.common.internal.safeparcel.a.x(parcel, iJ);
                    break;
                case 5:
                    strM4 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 6:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 7:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 8:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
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
        return new gs(iG, strM5, strArrX3, strArrX2, strArrX, strM4, strM3, strM2, strM);
    }
}
