package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Status;

/* JADX INFO: loaded from: classes.dex */
public class bl implements Parcelable.Creator<bm> {
    static void a(bm bmVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, bmVar.versionCode);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, (Parcelable) bmVar.gF, i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, bmVar.aa(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, bmVar.ab(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, bmVar.ac(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, bmVar.ad(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, bmVar.gK, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, bmVar.gL);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, bmVar.gM, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 10, bmVar.ae(), false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 11, bmVar.orientation);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 12, bmVar.gO);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 13, bmVar.gn, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 14, (Parcelable) bmVar.ej, i, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public bm createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        bj bjVar = null;
        IBinder iBinderN = null;
        IBinder iBinderN2 = null;
        IBinder iBinderN3 = null;
        IBinder iBinderN4 = null;
        String strM = null;
        boolean zC = false;
        String strM2 = null;
        IBinder iBinderN5 = null;
        int iG2 = 0;
        int iG3 = 0;
        String strM3 = null;
        ct ctVar = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    bjVar = (bj) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, bj.CREATOR);
                    break;
                case 3:
                    iBinderN = com.google.android.gms.common.internal.safeparcel.a.n(parcel, iJ);
                    break;
                case 4:
                    iBinderN2 = com.google.android.gms.common.internal.safeparcel.a.n(parcel, iJ);
                    break;
                case 5:
                    iBinderN3 = com.google.android.gms.common.internal.safeparcel.a.n(parcel, iJ);
                    break;
                case 6:
                    iBinderN4 = com.google.android.gms.common.internal.safeparcel.a.n(parcel, iJ);
                    break;
                case 7:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 8:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 9:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 10:
                    iBinderN5 = com.google.android.gms.common.internal.safeparcel.a.n(parcel, iJ);
                    break;
                case 11:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 12:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 13:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case Status.INTERRUPTED /* 14 */:
                    ctVar = (ct) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, ct.CREATOR);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new bm(iG, bjVar, iBinderN, iBinderN2, iBinderN3, iBinderN4, strM, zC, strM2, iBinderN5, iG2, iG3, strM3, ctVar);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
    public bm[] newArray(int i) {
        return new bm[i];
    }
}
