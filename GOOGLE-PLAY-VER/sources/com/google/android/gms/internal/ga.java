package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class ga implements Parcelable.Creator<fz> {
    static void a(fz fzVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 1, (Parcelable[]) fzVar.dC(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1000, fzVar.kZ);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, fzVar.dD(), false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aK, reason: merged with bridge method [inline-methods] */
    public fz[] newArray(int i) {
        return new fz[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ae, reason: merged with bridge method [inline-methods] */
    public fz createFromParcel(Parcel parcel) {
        float[] fArrU;
        gb[] gbVarArr;
        int iG;
        float[] fArr = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int i = 0;
        gb[] gbVarArr2 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    gb[] gbVarArr3 = (gb[]) com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ, gb.CREATOR);
                    iG = i;
                    fArrU = fArr;
                    gbVarArr = gbVarArr3;
                    break;
                case 2:
                    fArrU = com.google.android.gms.common.internal.safeparcel.a.u(parcel, iJ);
                    gbVarArr = gbVarArr2;
                    iG = i;
                    break;
                case 1000:
                    float[] fArr2 = fArr;
                    gbVarArr = gbVarArr2;
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    fArrU = fArr2;
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    fArrU = fArr;
                    gbVarArr = gbVarArr2;
                    iG = i;
                    break;
            }
            i = iG;
            gbVarArr2 = gbVarArr;
            fArr = fArrU;
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new fz(i, gbVarArr2, fArr);
    }
}
