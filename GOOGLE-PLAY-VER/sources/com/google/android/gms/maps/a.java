package com.google.android.gms.maps;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.b;

/* JADX INFO: loaded from: classes.dex */
public class a {
    static void a(GoogleMapOptions googleMapOptions, Parcel parcel, int i) {
        int iL = b.l(parcel);
        b.c(parcel, 1, googleMapOptions.getVersionCode());
        b.a(parcel, 2, googleMapOptions.dS());
        b.a(parcel, 3, googleMapOptions.dT());
        b.c(parcel, 4, googleMapOptions.getMapType());
        b.a(parcel, 5, (Parcelable) googleMapOptions.getCamera(), i, false);
        b.a(parcel, 6, googleMapOptions.dU());
        b.a(parcel, 7, googleMapOptions.dV());
        b.a(parcel, 8, googleMapOptions.dW());
        b.a(parcel, 9, googleMapOptions.dX());
        b.a(parcel, 10, googleMapOptions.dY());
        b.a(parcel, 11, googleMapOptions.dZ());
        b.D(parcel, iL);
    }
}
