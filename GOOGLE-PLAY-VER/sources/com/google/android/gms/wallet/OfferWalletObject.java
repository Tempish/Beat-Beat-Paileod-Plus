package com.google.android.gms.wallet;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;

/* JADX INFO: loaded from: classes.dex */
public final class OfferWalletObject implements SafeParcelable {
    public static final Parcelable.Creator<OfferWalletObject> CREATOR = new k();
    String Ca;
    String Cx;
    private final int kZ;

    OfferWalletObject() {
        this.kZ = 2;
    }

    OfferWalletObject(int versionCode, String id, String redemptionCode) {
        this.kZ = versionCode;
        this.Ca = id;
        this.Cx = redemptionCode;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getId() {
        return this.Ca;
    }

    public String getRedemptionCode() {
        return this.Cx;
    }

    public int getVersionCode() {
        return this.kZ;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel dest, int flags) {
        k.a(this, dest, flags);
    }
}
