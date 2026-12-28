package com.google.android.gms.drive.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;

/* JADX INFO: loaded from: classes.dex */
public class OnDownloadProgressResponse implements SafeParcelable {
    public static final Parcelable.Creator<OnDownloadProgressResponse> CREATOR = new s();
    final int kZ;
    final long oL;
    final long oM;

    OnDownloadProgressResponse(int versionCode, long bytesLoaded, long bytesExpected) {
        this.kZ = versionCode;
        this.oL = bytesLoaded;
        this.oM = bytesExpected;
    }

    public long cy() {
        return this.oL;
    }

    public long cz() {
        return this.oM;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel dest, int flags) {
        s.a(this, dest, flags);
    }
}
