package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class hd implements Parcelable.Creator<ha.b> {
    static void a(ha.b bVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        Set<Integer> setEF = bVar.eF();
        if (setEF.contains(1)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, bVar.getVersionCode());
        }
        if (setEF.contains(2)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, (Parcelable) bVar.fj(), i, true);
        }
        if (setEF.contains(3)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, (Parcelable) bVar.fk(), i, true);
        }
        if (setEF.contains(4)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 4, bVar.getLayout());
        }
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aV, reason: merged with bridge method [inline-methods] */
    public ha.b[] newArray(int i) {
        return new ha.b[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: an, reason: merged with bridge method [inline-methods] */
    public ha.b createFromParcel(Parcel parcel) {
        ha.b.C0042b c0042b = null;
        int iG = 0;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        HashSet hashSet = new HashSet();
        ha.b.a aVar = null;
        int iG2 = 0;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(1);
                    break;
                case 2:
                    ha.b.a aVar2 = (ha.b.a) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, ha.b.a.CREATOR);
                    hashSet.add(2);
                    aVar = aVar2;
                    break;
                case 3:
                    ha.b.C0042b c0042b2 = (ha.b.C0042b) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, ha.b.C0042b.CREATOR);
                    hashSet.add(3);
                    c0042b = c0042b2;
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
        return new ha.b(hashSet, iG2, aVar, c0042b, iG);
    }
}
