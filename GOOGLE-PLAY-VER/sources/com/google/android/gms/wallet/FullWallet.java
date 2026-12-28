package com.google.android.gms.wallet;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;

/* JADX INFO: loaded from: classes.dex */
public final class FullWallet implements SafeParcelable {
    public static final Parcelable.Creator<FullWallet> CREATOR = new d();
    String BN;
    String BO;
    ProxyCard BP;
    String BQ;
    Address BR;
    Address BS;
    String[] BT;
    private final int kZ;

    FullWallet() {
        this.kZ = 1;
    }

    FullWallet(int versionCode, String googleTransactionId, String merchantTransactionId, ProxyCard proxyCard, String email, Address billingAddress, Address shippingAddress, String[] paymentDescriptions) {
        this.kZ = versionCode;
        this.BN = googleTransactionId;
        this.BO = merchantTransactionId;
        this.BP = proxyCard;
        this.BQ = email;
        this.BR = billingAddress;
        this.BS = shippingAddress;
        this.BT = paymentDescriptions;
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

    public String getMerchantTransactionId() {
        return this.BO;
    }

    public String[] getPaymentDescriptions() {
        return this.BT;
    }

    public ProxyCard getProxyCard() {
        return this.BP;
    }

    public Address getShippingAddress() {
        return this.BS;
    }

    public int getVersionCode() {
        return this.kZ;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        d.a(this, out, flags);
    }
}
