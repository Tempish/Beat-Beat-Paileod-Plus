package com.google.android.gms.wallet;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;

/* JADX INFO: loaded from: classes.dex */
public final class LoyaltyWalletObject implements SafeParcelable {
    public static final Parcelable.Creator<LoyaltyWalletObject> CREATOR = new g();
    String Ca;
    String Cb;
    String Cc;
    String Cd;
    String Ce;
    String Cf;
    String Cg;
    String Ch;
    private final int kZ;

    LoyaltyWalletObject() {
        this.kZ = 3;
    }

    LoyaltyWalletObject(int versionCode, String id, String accountId, String issuerName, String programName, String accountName, String barcodeAlternateText, String barcodeType, String barcodeValue) {
        this.kZ = versionCode;
        this.Ca = id;
        this.Cb = accountId;
        this.Cc = issuerName;
        this.Cd = programName;
        this.Ce = accountName;
        this.Cf = barcodeAlternateText;
        this.Cg = barcodeType;
        this.Ch = barcodeValue;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAccountId() {
        return this.Cb;
    }

    public String getAccountName() {
        return this.Ce;
    }

    public String getBarcodeAlternateText() {
        return this.Cf;
    }

    public String getBarcodeType() {
        return this.Cg;
    }

    public String getBarcodeValue() {
        return this.Ch;
    }

    public String getId() {
        return this.Ca;
    }

    public String getIssuerName() {
        return this.Cc;
    }

    public String getProgramName() {
        return this.Cd;
    }

    public int getVersionCode() {
        return this.kZ;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel dest, int flags) {
        g.a(this, dest, flags);
    }
}
