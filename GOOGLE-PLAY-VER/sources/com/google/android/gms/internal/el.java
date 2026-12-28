package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class el implements Parcelable.Creator<ek> {
    static void a(ek ekVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, ekVar.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, ekVar.ci(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, (Parcelable) ekVar.cj(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: I, reason: merged with bridge method [inline-methods] */
    public ek[] newArray(int i) {
        return new ek[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: t, reason: merged with bridge method [inline-methods] */
    public ek createFromParcel(Parcel parcel) {
        eh ehVar = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        Parcel parcelZ = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    parcelZ = com.google.android.gms.common.internal.safeparcel.a.z(parcel, iJ);
                    break;
                case 3:
                    ehVar = (eh) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, eh.CREATOR);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new ek(iG, parcelZ, ehVar);
    }
}
