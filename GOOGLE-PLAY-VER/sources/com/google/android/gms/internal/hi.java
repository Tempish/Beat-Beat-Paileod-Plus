package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class hi implements Parcelable.Creator<ha.f> {
    static void a(ha.f fVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        Set<Integer> setEF = fVar.eF();
        if (setEF.contains(1)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, fVar.getVersionCode());
        }
        if (setEF.contains(2)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, fVar.getDepartment(), true);
        }
        if (setEF.contains(3)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, fVar.getDescription(), true);
        }
        if (setEF.contains(4)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, fVar.getEndDate(), true);
        }
        if (setEF.contains(5)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, fVar.getLocation(), true);
        }
        if (setEF.contains(6)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, fVar.getName(), true);
        }
        if (setEF.contains(7)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, fVar.isPrimary());
        }
        if (setEF.contains(8)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, fVar.getStartDate(), true);
        }
        if (setEF.contains(9)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, fVar.getTitle(), true);
        }
        if (setEF.contains(10)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 10, fVar.getType());
        }
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: as, reason: merged with bridge method [inline-methods] */
    public ha.f createFromParcel(Parcel parcel) {
        int iG = 0;
        String strM = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        HashSet hashSet = new HashSet();
        String strM2 = null;
        boolean zC = false;
        String strM3 = null;
        String strM4 = null;
        String strM5 = null;
        String strM6 = null;
        String strM7 = null;
        int iG2 = 0;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(1);
                    break;
                case 2:
                    strM7 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(2);
                    break;
                case 3:
                    strM6 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(3);
                    break;
                case 4:
                    strM5 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(4);
                    break;
                case 5:
                    strM4 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(5);
                    break;
                case 6:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(6);
                    break;
                case 7:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    hashSet.add(7);
                    break;
                case 8:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(8);
                    break;
                case 9:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(9);
                    break;
                case 10:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(10);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new ha.f(hashSet, iG2, strM7, strM6, strM5, strM4, strM3, zC, strM2, strM, iG);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ba, reason: merged with bridge method [inline-methods] */
    public ha.f[] newArray(int i) {
        return new ha.f[i];
    }
}
