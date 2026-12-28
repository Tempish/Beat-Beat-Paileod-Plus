package com.google.android.gms.location;

import android.os.Parcel;
import android.os.SystemClock;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;
import com.google.android.gms.internal.ds;

/* JADX INFO: loaded from: classes.dex */
public final class LocationRequest implements SafeParcelable {
    public static final LocationRequestCreator CREATOR = new LocationRequestCreator();
    public static final int PRIORITY_BALANCED_POWER_ACCURACY = 102;
    public static final int PRIORITY_HIGH_ACCURACY = 100;
    public static final int PRIORITY_LOW_POWER = 104;
    public static final int PRIORITY_NO_POWER = 105;
    private final int kZ;
    int mPriority;
    long tA;
    long tH;
    long tI;
    boolean tJ;
    int tK;
    float tL;

    public LocationRequest() {
        this.kZ = 1;
        this.mPriority = PRIORITY_BALANCED_POWER_ACCURACY;
        this.tH = 3600000L;
        this.tI = 600000L;
        this.tJ = false;
        this.tA = Long.MAX_VALUE;
        this.tK = Integer.MAX_VALUE;
        this.tL = 0.0f;
    }

    LocationRequest(int versionCode, int priority, long interval, long fastestInterval, boolean explicitFastestInterval, long expireAt, int numUpdates, float smallestDisplacement) {
        this.kZ = versionCode;
        this.mPriority = priority;
        this.tH = interval;
        this.tI = fastestInterval;
        this.tJ = explicitFastestInterval;
        this.tA = expireAt;
        this.tK = numUpdates;
        this.tL = smallestDisplacement;
    }

    private static void a(float f) {
        if (f < 0.0f) {
            throw new IllegalArgumentException("invalid displacement: " + f);
        }
    }

    private static void aB(int i) {
        switch (i) {
            case PRIORITY_HIGH_ACCURACY /* 100 */:
            case PRIORITY_BALANCED_POWER_ACCURACY /* 102 */:
            case PRIORITY_LOW_POWER /* 104 */:
            case PRIORITY_NO_POWER /* 105 */:
                return;
            case 101:
            case 103:
            default:
                throw new IllegalArgumentException("invalid quality: " + i);
        }
    }

    public static String aC(int i) {
        switch (i) {
            case PRIORITY_HIGH_ACCURACY /* 100 */:
                return "PRIORITY_HIGH_ACCURACY";
            case 101:
            case 103:
            default:
                return "???";
            case PRIORITY_BALANCED_POWER_ACCURACY /* 102 */:
                return "PRIORITY_BALANCED_POWER_ACCURACY";
            case PRIORITY_LOW_POWER /* 104 */:
                return "PRIORITY_LOW_POWER";
            case PRIORITY_NO_POWER /* 105 */:
                return "PRIORITY_NO_POWER";
        }
    }

    public static LocationRequest create() {
        return new LocationRequest();
    }

    private static void i(long j) {
        if (j < 0) {
            throw new IllegalArgumentException("invalid interval: " + j);
        }
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object object) {
        if (this == object) {
            return true;
        }
        if (!(object instanceof LocationRequest)) {
            return false;
        }
        LocationRequest locationRequest = (LocationRequest) object;
        return this.mPriority == locationRequest.mPriority && this.tH == locationRequest.tH && this.tI == locationRequest.tI && this.tJ == locationRequest.tJ && this.tA == locationRequest.tA && this.tK == locationRequest.tK && this.tL == locationRequest.tL;
    }

    public long getExpirationTime() {
        return this.tA;
    }

    public long getFastestInterval() {
        return this.tI;
    }

    public long getInterval() {
        return this.tH;
    }

    public int getNumUpdates() {
        return this.tK;
    }

    public int getPriority() {
        return this.mPriority;
    }

    public float getSmallestDisplacement() {
        return this.tL;
    }

    int getVersionCode() {
        return this.kZ;
    }

    public int hashCode() {
        return ds.hashCode(Integer.valueOf(this.mPriority), Long.valueOf(this.tH), Long.valueOf(this.tI), Boolean.valueOf(this.tJ), Long.valueOf(this.tA), Integer.valueOf(this.tK), Float.valueOf(this.tL));
    }

    public LocationRequest setExpirationDuration(long millis) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (millis > Long.MAX_VALUE - jElapsedRealtime) {
            this.tA = Long.MAX_VALUE;
        } else {
            this.tA = jElapsedRealtime + millis;
        }
        if (this.tA < 0) {
            this.tA = 0L;
        }
        return this;
    }

    public LocationRequest setExpirationTime(long millis) {
        this.tA = millis;
        if (this.tA < 0) {
            this.tA = 0L;
        }
        return this;
    }

    public LocationRequest setFastestInterval(long millis) {
        i(millis);
        this.tJ = true;
        this.tI = millis;
        return this;
    }

    public LocationRequest setInterval(long millis) {
        i(millis);
        this.tH = millis;
        if (!this.tJ) {
            this.tI = (long) (this.tH / 6.0d);
        }
        return this;
    }

    public LocationRequest setNumUpdates(int numUpdates) {
        if (numUpdates <= 0) {
            throw new IllegalArgumentException("invalid numUpdates: " + numUpdates);
        }
        this.tK = numUpdates;
        return this;
    }

    public LocationRequest setPriority(int priority) {
        aB(priority);
        this.mPriority = priority;
        return this;
    }

    public LocationRequest setSmallestDisplacement(float smallestDisplacementMeters) {
        a(smallestDisplacementMeters);
        this.tL = smallestDisplacementMeters;
        return this;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("Request[").append(aC(this.mPriority));
        if (this.mPriority != 105) {
            sb.append(" requested=");
            sb.append(this.tH + "ms");
        }
        sb.append(" fastest=");
        sb.append(this.tI + "ms");
        if (this.tA != Long.MAX_VALUE) {
            long jElapsedRealtime = this.tA - SystemClock.elapsedRealtime();
            sb.append(" expireIn=");
            sb.append(jElapsedRealtime + "ms");
        }
        if (this.tK != Integer.MAX_VALUE) {
            sb.append(" num=").append(this.tK);
        }
        sb.append(']');
        return sb.toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int flags) {
        LocationRequestCreator.a(this, parcel, flags);
    }
}
