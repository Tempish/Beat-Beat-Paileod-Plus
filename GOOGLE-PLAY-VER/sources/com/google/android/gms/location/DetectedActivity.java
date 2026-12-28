package com.google.android.gms.location;

import android.os.Parcel;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;

/* JADX INFO: loaded from: classes.dex */
public class DetectedActivity implements SafeParcelable {
    public static final DetectedActivityCreator CREATOR = new DetectedActivityCreator();
    public static final int IN_VEHICLE = 0;
    public static final int ON_BICYCLE = 1;
    public static final int ON_FOOT = 2;
    public static final int STILL = 3;
    public static final int TILTING = 5;
    public static final int UNKNOWN = 4;
    private final int kZ;
    int tw;
    int tx;

    public DetectedActivity(int activityType, int confidence) {
        this.kZ = 1;
        this.tw = activityType;
        this.tx = confidence;
    }

    public DetectedActivity(int versionCode, int activityType, int confidence) {
        this.kZ = versionCode;
        this.tw = activityType;
        this.tx = confidence;
    }

    private int aA(int i) {
        if (i > 6) {
            return 4;
        }
        return i;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int getConfidence() {
        return this.tx;
    }

    public int getType() {
        return aA(this.tw);
    }

    public int getVersionCode() {
        return this.kZ;
    }

    public String toString() {
        return "DetectedActivity [type=" + getType() + ", confidence=" + this.tx + "]";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        DetectedActivityCreator.a(this, out, flags);
    }
}
