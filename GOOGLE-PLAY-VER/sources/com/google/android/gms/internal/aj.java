package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Status;

/* JADX INFO: loaded from: classes.dex */
public class aj implements Parcelable.Creator<ai> {
    static void a(ai aiVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, aiVar.versionCode);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 2, aiVar.eZ);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 3, aiVar.backgroundColor);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 4, aiVar.fa);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 5, aiVar.fb);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 6, aiVar.fc);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 7, aiVar.fd);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 8, aiVar.fe);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 9, aiVar.ff);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 10, aiVar.fg, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 11, aiVar.fh);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 12, aiVar.fi, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 13, aiVar.fj);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 14, aiVar.fk);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 15, aiVar.fl, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public ai createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        int iG2 = 0;
        int iG3 = 0;
        int iG4 = 0;
        int iG5 = 0;
        int iG6 = 0;
        int iG7 = 0;
        int iG8 = 0;
        int iG9 = 0;
        String strM = null;
        int iG10 = 0;
        String strM2 = null;
        int iG11 = 0;
        int iG12 = 0;
        String strM3 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 3:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 4:
                    iG4 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 5:
                    iG5 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 6:
                    iG6 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 7:
                    iG7 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 8:
                    iG8 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 9:
                    iG9 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 10:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 11:
                    iG10 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 12:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 13:
                    iG11 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case Status.INTERRUPTED /* 14 */:
                    iG12 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 15:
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
        return new ai(iG, iG2, iG3, iG4, iG5, iG6, iG7, iG8, iG9, strM, iG10, strM2, iG11, iG12, strM3);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public ai[] newArray(int i) {
        return new ai[i];
    }
}
