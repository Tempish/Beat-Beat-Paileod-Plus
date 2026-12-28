package com.google.android.gms.wallet;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;

/* JADX INFO: loaded from: classes.dex */
public final class MaskedWallet implements SafeParcelable {
    public static final Parcelable.Creator<MaskedWallet> CREATOR = new h();
    String BN;
    String BO;
    String BQ;
    Address BR;
    Address BS;
    String[] BT;
    LoyaltyWalletObject[] Ci;
    OfferWalletObject[] Cj;
    private final int kZ;

    MaskedWallet() {
        this.kZ = 2;
    }

    MaskedWallet(int versionCode, String googleTransactionId, String merchantTransactionId, String[] paymentDescriptions, String email, Address billingAddress, Address shippingAddress, LoyaltyWalletObject[] loyaltyWalletObjects, OfferWalletObject[] offerWalletObjects) {
        this.kZ = versionCode;
        this.BN = googleTransactionId;
        this.BO = merchantTransactionId;
        this.BT = paymentDescriptions;
        this.BQ = email;
        this.BR = billingAddress;
        this.BS = shippingAddress;
        this.Ci = loyaltyWalletObjects;
        this.Cj = offerWalletObjects;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public Address getBillingAddress() {
        return this.BR;
    }

    public String getEmail() {
        return this.BQ;
    }

    public String getGoogleTransactionId() {
        return this.BN;
    }

    public LoyaltyWalletObject[] getLoyaltyWalletObjects() {
        return this.Ci;
    }

    public String getMerchantTransactionId() {
        return this.BO;
    }

    public OfferWalletObject[] getOfferWalletObjects() {
        return this.Cj;
    }

    public String[] getPaymentDescriptions() {
        return this.BT;
    }

    public Address getShippingAddress() {
        return this.BS;
    }

    public int getVersionCode() {
        return this.kZ;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel dest, int flags) {
        h.a(this, dest, flags);
    }
}
