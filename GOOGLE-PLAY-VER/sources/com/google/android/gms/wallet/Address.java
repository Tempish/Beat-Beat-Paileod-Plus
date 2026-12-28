package com.google.android.gms.wallet;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;

/* JADX INFO: loaded from: classes.dex */
public final class Address implements SafeParcelable {
    public static final Parcelable.Creator<Address> CREATOR = new a();
    String BA;
    String BB;
    String BC;
    String BD;
    String BE;
    String BF;
    String BG;
    boolean BH;
    String BI;
    String ia;
    private final int kZ;
    String name;

    Address() {
        this.kZ = 1;
    }

    Address(int versionCode, String name, String address1, String address2, String address3, String countryCode, String city, String state, String postalCode, String phoneNumber, boolean isPostBox, String companyName) {
        this.kZ = versionCode;
        this.name = name;
        this.BA = address1;
        this.BB = address2;
        this.BC = address3;
        this.ia = countryCode;
        this.BD = city;
        this.BE = state;
        this.BF = postalCode;
        this.BG = phoneNumber;
        this.BH = isPostBox;
        this.BI = companyName;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAddress1() {
        return this.BA;
    }

    public String getAddress2() {
        return this.BB;
    }

    public String getAddress3() {
        return this.BC;
    }

    public String getCity() {
        return this.BD;
    }

    public String getCompanyName() {
        return this.BI;
    }

    public String getCountryCode() {
        return this.ia;
    }

    public String getName() {
        return this.name;
    }

    public String getPhoneNumber() {
        return this.BG;
    }

    public String getPostalCode() {
        return this.BF;
    }

    public String getState() {
        return this.BE;
    }

    public int getVersionCode() {
        return this.kZ;
    }

    public boolean isPostBox() {
        return this.BH;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        a.a(this, out, flags);
    }
}
