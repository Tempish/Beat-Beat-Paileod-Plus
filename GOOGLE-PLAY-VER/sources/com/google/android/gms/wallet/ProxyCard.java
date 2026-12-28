package com.google.android.gms.wallet;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;

/* JADX INFO: loaded from: classes.dex */
public final class ProxyCard implements SafeParcelable {
    public static final Parcelable.Creator<ProxyCard> CREATOR = new l();
    int CA;
    int CB;
    String Cy;
    String Cz;
    private final int kZ;

    ProxyCard(int versionCode, String pan, String cvn, int expirationMonth, int expirationYear) {
        this.kZ = versionCode;
        this.Cy = pan;
        this.Cz = cvn;
        this.CA = expirationMonth;
        this.CB = expirationYear;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getCvn() {
        return this.Cz;
    }

    public int getExpirationMonth() {
        return this.CA;
    }

    public int getExpirationYear() {
        return this.CB;
    }

    public String getPan() {
        return this.Cy;
    }

    public int getVersionCode() {
        return this.kZ;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        l.a(this, out, flags);
    }
}
