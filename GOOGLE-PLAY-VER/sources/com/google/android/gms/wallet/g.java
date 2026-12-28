package com.google.android.gms.wallet;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class g implements Parcelable.Creator<LoyaltyWalletObject> {
    static void a(LoyaltyWalletObject loyaltyWalletObject, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, loyaltyWalletObject.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, loyaltyWalletObject.Ca, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, loyaltyWalletObject.Cb, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, loyaltyWalletObject.Cc, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, loyaltyWalletObject.Cd, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, loyaltyWalletObject.Ce, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, loyaltyWalletObject.Cf, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, loyaltyWalletObject.Cg, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, loyaltyWalletObject.Ch, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aB, reason: merged with bridge method [inline-methods] */
    public LoyaltyWalletObject createFromParcel(Parcel parcel) {
        String strM = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        String strM2 = null;
        String strM3 = null;
        String strM4 = null;
        String strM5 = null;
        String strM6 = null;
        String strM7 = null;
        String strM8 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    strM8 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 3:
                    strM7 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 4:
                    strM6 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 5:
                    strM5 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 6:
                    strM4 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 7:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 8:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 9:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new LoyaltyWalletObject(iG, strM8, strM7, strM6, strM5, strM4, strM3, strM2, strM);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: bj, reason: merged with bridge method [inline-methods] */
    public LoyaltyWalletObject[] newArray(int i) {
        return new LoyaltyWalletObject[i];
    }
}
