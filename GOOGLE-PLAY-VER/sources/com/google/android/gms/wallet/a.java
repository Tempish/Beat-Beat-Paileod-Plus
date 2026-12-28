package com.google.android.gms.wallet;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class a implements Parcelable.Creator<Address> {
    static void a(Address address, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, address.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, address.name, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, address.BA, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, address.BB, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, address.BC, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, address.ia, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, address.BD, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, address.BE, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, address.BF, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 10, address.BG, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 11, address.BH);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 12, address.BI, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: av, reason: merged with bridge method [inline-methods] */
    public Address createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        String strM = null;
        String strM2 = null;
        String strM3 = null;
        String strM4 = null;
        String strM5 = null;
        String strM6 = null;
        String strM7 = null;
        String strM8 = null;
        String strM9 = null;
        boolean zC = false;
        String strM10 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 3:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 4:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 5:
                    strM4 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 6:
                    strM5 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 7:
                    strM6 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 8:
                    strM7 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 9:
                    strM8 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 10:
                    strM9 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 11:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 12:
                    strM10 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new Address(iG, strM, strM2, strM3, strM4, strM5, strM6, strM7, strM8, strM9, zC, strM10);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: bd, reason: merged with bridge method [inline-methods] */
    public Address[] newArray(int i) {
        return new Address[i];
    }
}
