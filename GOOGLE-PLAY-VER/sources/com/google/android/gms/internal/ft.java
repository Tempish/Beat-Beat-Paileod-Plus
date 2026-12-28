package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class ft implements Parcelable.Creator<fs> {
    static void a(fs fsVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, fsVar.dw());
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1000, fsVar.kZ);
        com.google.android.gms.common.internal.safeparcel.b.b(parcel, 2, fsVar.ud, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, fsVar.dx(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, fsVar.dy(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, fsVar.dz());
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aH, reason: merged with bridge method [inline-methods] */
    public fs[] newArray(int i) {
        return new fs[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ab, reason: merged with bridge method [inline-methods] */
    public fs createFromParcel(Parcel parcel) {
        String strM = null;
        boolean zC = false;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        String strM2 = null;
        ArrayList arrayListC = null;
        int iG = 0;
        int iG2 = 0;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    arrayListC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ, fw.CREATOR);
                    break;
                case 3:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 4:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 5:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 1000:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new fs(iG2, iG, arrayListC, strM2, strM, zC);
    }
}
