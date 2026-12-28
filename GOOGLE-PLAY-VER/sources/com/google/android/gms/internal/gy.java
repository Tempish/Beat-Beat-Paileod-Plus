package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class gy implements Parcelable.Creator<gx> {
    static void a(gx gxVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        Set<Integer> setEF = gxVar.eF();
        if (setEF.contains(1)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, gxVar.getVersionCode());
        }
        if (setEF.contains(2)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, gxVar.getId(), true);
        }
        if (setEF.contains(4)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, (Parcelable) gxVar.eW(), i, true);
        }
        if (setEF.contains(5)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, gxVar.getStartDate(), true);
        }
        if (setEF.contains(6)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, (Parcelable) gxVar.eX(), i, true);
        }
        if (setEF.contains(7)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, gxVar.getType(), true);
        }
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aS, reason: merged with bridge method [inline-methods] */
    public gx[] newArray(int i) {
        return new gx[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ak, reason: merged with bridge method [inline-methods] */
    public gx createFromParcel(Parcel parcel) {
        String strM = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        HashSet hashSet = new HashSet();
        int iG = 0;
        gv gvVar = null;
        String strM2 = null;
        gv gvVar2 = null;
        String strM3 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(1);
                    break;
                case 2:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(2);
                    break;
                case 3:
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
                case 4:
                    gv gvVar3 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(4);
                    gvVar2 = gvVar3;
                    break;
                case 5:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(5);
                    break;
                case 6:
                    gv gvVar4 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(6);
                    gvVar = gvVar4;
                    break;
                case 7:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(7);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new gx(hashSet, iG, strM3, gvVar2, strM2, gvVar, strM);
    }
}
