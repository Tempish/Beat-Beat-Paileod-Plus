package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class gh implements Parcelable.Creator<gg> {
    static void a(gg ggVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 1, ggVar.xj, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1000, ggVar.versionCode);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, ggVar.xk, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aN, reason: merged with bridge method [inline-methods] */
    public gg[] newArray(int i) {
        return new gg[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ah, reason: merged with bridge method [inline-methods] */
    public gg createFromParcel(Parcel parcel) {
        String strM = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        String strM2 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 2:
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
        return new gg(iG, strM2, strM);
    }
}
