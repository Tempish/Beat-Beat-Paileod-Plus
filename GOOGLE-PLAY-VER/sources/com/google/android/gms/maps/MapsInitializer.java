package com.google.android.gms.maps;

import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.common.GooglePlayServicesNotAvailableException;
import com.google.android.gms.internal.du;
import com.google.android.gms.maps.internal.c;
import com.google.android.gms.maps.internal.q;
import com.google.android.gms.maps.model.BitmapDescriptorFactory;
import com.google.android.gms.maps.model.RuntimeRemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class MapsInitializer {
    private MapsInitializer() {
    }

    public static void initialize(Context context) throws GooglePlayServicesNotAvailableException {
        du.f(context);
        c cVarU = q.u(context);
        try {
            CameraUpdateFactory.a(cVarU.ed());
            BitmapDescriptorFactory.a(cVarU.ee());
        } catch (RemoteException e) {
            throw new RuntimeRemoteException(e);
        }
    }
}
