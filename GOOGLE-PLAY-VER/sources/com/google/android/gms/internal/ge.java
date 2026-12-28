package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class ge implements Parcelable.Creator<gd> {
    static void a(gd gdVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 1, gdVar.name, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1000, gdVar.versionCode);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, gdVar.xa, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, gdVar.xb, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, gdVar.xc, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, gdVar.xd, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aM, reason: merged with bridge method [inline-methods] */
    public gd[] newArray(int i) {
        return new gd[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ag, reason: merged with bridge method [inline-methods] */
    public gd createFromParcel(Parcel parcel) {
        ArrayList<String> arrayListY = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        String strM = null;
        String strM2 = null;
        String strM3 = null;
        String strM4 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    strM4 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 2:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 3:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 4:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 5:
                    arrayListY = com.google.android.gms.common.internal.safeparcel.a.y(parcel, iJ);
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
        return new gd(iG, strM4, strM3, strM2, strM, arrayListY);
    }
}
