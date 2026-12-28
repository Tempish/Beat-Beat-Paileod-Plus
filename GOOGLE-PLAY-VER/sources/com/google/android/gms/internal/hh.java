package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class hh implements Parcelable.Creator<ha.d> {
    static void a(ha.d dVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        Set<Integer> setEF = dVar.eF();
        if (setEF.contains(1)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, dVar.getVersionCode());
        }
        if (setEF.contains(2)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, dVar.getFamilyName(), true);
        }
        if (setEF.contains(3)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, dVar.getFormatted(), true);
        }
        if (setEF.contains(4)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, dVar.getGivenName(), true);
        }
        if (setEF.contains(5)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, dVar.getHonorificPrefix(), true);
        }
        if (setEF.contains(6)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, dVar.getHonorificSuffix(), true);
        }
        if (setEF.contains(7)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, dVar.getMiddleName(), true);
        }
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aZ, reason: merged with bridge method [inline-methods] */
    public ha.d[] newArray(int i) {
        return new ha.d[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ar, reason: merged with bridge method [inline-methods] */
    public ha.d createFromParcel(Parcel parcel) {
        String strM = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        HashSet hashSet = new HashSet();
        int iG = 0;
        String strM2 = null;
        String strM3 = null;
        String strM4 = null;
        String strM5 = null;
        String strM6 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(1);
                    break;
                case 2:
                    strM6 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(2);
                    break;
                case 3:
                    strM5 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(3);
                    break;
                case 4:
                    strM4 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(4);
                    break;
                case 5:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(5);
                    break;
                case 6:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(6);
                    break;
                case 7:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(7);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new ha.d(hashSet, iG, strM6, strM5, strM4, strM3, strM2, strM);
    }
}
