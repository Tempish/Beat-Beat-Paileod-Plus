package com.google.android.gms.maps.internal;

import android.content.Context;
import android.os.IBinder;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.gms.common.GooglePlayServicesNotAvailableException;
import com.google.android.gms.common.GooglePlayServicesUtil;
import com.google.android.gms.internal.du;
import com.google.android.gms.maps.model.RuntimeRemoteException;

/* JADX INFO: loaded from: classes.dex */
public class q {
    private static Context ye;
    private static c yf;

    private static <T> T a(ClassLoader classLoader, String str) {
        try {
            return (T) c(((ClassLoader) du.f(classLoader)).loadClass(str));
        } catch (ClassNotFoundException e) {
            throw new IllegalStateException("Unable to find dynamic class " + str);
        }
    }

    private static <T> T c(Class<?> cls) {
        try {
            return (T) cls.newInstance();
        } catch (IllegalAccessException e) {
            throw new IllegalStateException("Unable to call the default constructor of " + cls.getName());
        } catch (InstantiationException e2) {
            throw new IllegalStateException("Unable to instantiate the dynamic class " + cls.getName());
        }
    }

    private static boolean ef() {
        return eg() != null;
    }

    private static Class<?> eg() {
        try {
            return Class.forName("com.google.android.gms.maps.internal.CreatorImpl");
        } catch (ClassNotFoundException e) {
            return null;
        }
    }

    private static Context getRemoteContext(Context context) {
        if (ye == null) {
            if (ef()) {
                ye = context;
            } else {
                ye = GooglePlayServicesUtil.getRemoteContext(context);
            }
        }
        return ye;
    }

    public static c u(Context context) throws GooglePlayServicesNotAvailableException {
        du.f(context);
        if (yf != null) {
            return yf;
        }
        v(context);
        yf = w(context);
        try {
            yf.a(com.google.android.gms.dynamic.c.h(getRemoteContext(context).getResources()), GooglePlayServicesUtil.GOOGLE_PLAY_SERVICES_VERSION_CODE);
            return yf;
        } catch (RemoteException e) {
            throw new RuntimeRemoteException(e);
        }
    }

    private static void v(Context context) throws GooglePlayServicesNotAvailableException {
        int iIsGooglePlayServicesAvailable = GooglePlayServicesUtil.isGooglePlayServicesAvailable(context);
        switch (iIsGooglePlayServicesAvailable) {
            case 0:
                return;
            default:
                throw new GooglePlayServicesNotAvailableException(iIsGooglePlayServicesAvailable);
        }
    }

    private static c w(Context context) {
        if (!ef()) {
            return c.a.N((IBinder) a(getRemoteContext(context).getClassLoader(), "com.google.android.gms.maps.internal.CreatorImpl"));
        }
        Log.i(q.class.getSimpleName(), "Making Creator statically");
        return (c) c(eg());
    }
}
