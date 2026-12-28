package com.google.android.gms.wallet;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Status;

/* JADX INFO: loaded from: classes.dex */
public class i implements Parcelable.Creator<MaskedWalletRequest> {
    static void a(MaskedWalletRequest maskedWalletRequest, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, maskedWalletRequest.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, maskedWalletRequest.BO, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, maskedWalletRequest.Ck);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, maskedWalletRequest.Cl);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, maskedWalletRequest.Cm);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, maskedWalletRequest.Cn, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, maskedWalletRequest.BK, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, maskedWalletRequest.Co, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, (Parcelable) maskedWalletRequest.BU, i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 10, maskedWalletRequest.Cp);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 11, maskedWalletRequest.Cq);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 12, (Parcelable[]) maskedWalletRequest.Cr, i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 13, maskedWalletRequest.Cs);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 14, maskedWalletRequest.Ct);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aD, reason: merged with bridge method [inline-methods] */
    public MaskedWalletRequest createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        String strM = null;
        boolean zC = false;
        boolean zC2 = false;
        boolean zC3 = false;
        String strM2 = null;
        String strM3 = null;
        String strM4 = null;
        Cart cart = null;
        boolean zC4 = false;
        boolean zC5 = false;
        CountrySpecification[] countrySpecificationArr = null;
        boolean zC6 = true;
        boolean zC7 = true;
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
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 4:
                    zC2 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 5:
                    zC3 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 6:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 7:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 8:
                    strM4 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 9:
                    cart = (Cart) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, Cart.CREATOR);
                    break;
                case 10:
                    zC4 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 11:
                    zC5 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 12:
                    countrySpecificationArr = (CountrySpecification[]) com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ, CountrySpecification.CREATOR);
                    break;
                case 13:
                    zC6 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case Status.INTERRUPTED /* 14 */:
                    zC7 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new MaskedWalletRequest(iG, strM, zC, zC2, zC3, strM2, strM3, strM4, cart, zC4, zC5, countrySpecificationArr, zC6, zC7);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: bl, reason: merged with bridge method [inline-methods] */
    public MaskedWalletRequest[] newArray(int i) {
        return new MaskedWalletRequest[i];
    }
}
