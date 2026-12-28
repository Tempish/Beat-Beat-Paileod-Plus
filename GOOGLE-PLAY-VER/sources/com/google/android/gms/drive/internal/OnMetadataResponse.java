package com.google.android.gms.drive.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;
import com.google.android.gms.drive.metadata.internal.MetadataBundle;

/* JADX INFO: loaded from: classes.dex */
public class OnMetadataResponse implements SafeParcelable {
    public static final Parcelable.Creator<OnMetadataResponse> CREATOR = new v();
    final int kZ;
    final MetadataBundle oo;

    OnMetadataResponse(int versionCode, MetadataBundle metadata) {
        this.kZ = versionCode;
        this.oo = metadata;
    }

    public MetadataBundle cB() {
        return this.oo;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel dest, int flags) {
        v.a(this, dest, flags);
    }
}
