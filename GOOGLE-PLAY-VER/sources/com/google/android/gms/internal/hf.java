package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class hf implements Parcelable.Creator<ha.b.C0042b> {
    static void a(ha.b.C0042b c0042b, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        Set<Integer> setEF = c0042b.eF();
        if (setEF.contains(1)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, c0042b.getVersionCode());
        }
        if (setEF.contains(2)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 2, c0042b.getHeight());
        }
        if (setEF.contains(3)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, c0042b.getUrl(), true);
        }
        if (setEF.contains(4)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 4, c0042b.getWidth());
        }
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aX, reason: merged with bridge method [inline-methods] */
    public ha.b.C0042b[] newArray(int i) {
        return new ha.b.C0042b[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ap, reason: merged with bridge method [inline-methods] */
    public ha.b.C0042b createFromParcel(Parcel parcel) {
        int iG = 0;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        HashSet hashSet = new HashSet();
        String strM = null;
        int iG2 = 0;
        int iG3 = 0;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(1);
                    break;
                case 2:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(2);
                    break;
                case 3:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(3);
                    break;
                case 4:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(4);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new ha.b.C0042b(hashSet, iG3, iG2, strM, iG);
    }
}
